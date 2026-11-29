<?php

namespace app\controller;

use app\BaseController;
use app\common\ArticleHtml;
use think\Response;

class Index extends BaseController
{
    /**
     * 站点入口：输出前端构建产物。
     *
     * SPA 的 index.html 是空壳，搜索引擎不执行 JS 就看不到正文。
     * 这里用站点配置刷新静态 meta，并对文章地址在服务端填入真实的
     * title / description / canonical / JSON-LD / 正文 HTML。
     * 浏览器加载后 Vue 会正常接管 #app，用户与爬虫看到的内容一致。
     */
    public function index()
    {
        $file = root_path() . 'public' . DIRECTORY_SEPARATOR . 'dist' . DIRECTORY_SEPARATOR . 'index.html';

        if (!is_file($file)) {
            return Response::create(
                '前端构建产物不存在，请先在 frontend-vue 执行 pnpm build，并将 dist 部署到 public/dist。',
                'html',
                503
            );
        }

        $html = (string) file_get_contents($file);

        try {
            $html = ArticleHtml::applySiteMeta($html);

            $path = (string) parse_url((string) ($_SERVER['REQUEST_URI'] ?? ''), PHP_URL_PATH);
            if ($path === '' || $path === '/') {
                $home = ArticleHtml::homePage($html);
                if ($home !== null) {
                    return Response::create($home, 'html');
                }
            } elseif (preg_match('#/article/([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})/?$#i', $path, $match)) {
                $page = ArticleHtml::page($match[1], $html);
                if ($page !== null) {
                    return Response::create($page, 'html');
                }
            }
        } catch (\Throwable $e) {
            // 数据库不可用等异常时仍返回 SPA 壳，避免首页整体 500
        }

        return Response::create($html, 'html');
    }

    public function hello($name = 'ThinkPHP8')
    {
        return 'hello,' . $name;
    }
}
