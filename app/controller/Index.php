<?php

namespace app\controller;

use app\BaseController;
use app\common\ArticleHtml;
use think\Response;

class Index extends BaseController
{
    /** 常见搜索引擎 UA 关键字；只做识别，不做严格身份校验 */
    private const SEARCH_ENGINE_UA = [
        'baiduspider',
        'googlebot',
        'bingbot',
        'msnbot',
        'slurp',
        'sogou web spider',
        'sogou spider',
        'sogou inst spider',
        '360spider',
        'haosouspider',
        'yisouspider',
        'bytespider',
        'yandexbot',
        'duckduckbot',
        'applebot',
        'exabot',
        'petalbot',
        'aspider',
    ];

    /**
     * 站点入口：输出前端构建产物。
     *
     * SPA 的 index.html 是空壳，搜索引擎不执行 JS 就看不到正文。
     * 这里用站点配置刷新静态 meta；命中搜索引擎 UA 时，再由服务端填入
     * title / description / canonical / JSON-LD / 正文 HTML。
     * 普通用户仍走 SPA 空壳，由 Vue 加载页接管，避免先闪静态 SEO 内容。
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

            if (!$this->isSearchEngineBot()) {
                return $this->htmlResponse($html);
            }

            $path = (string) parse_url((string) ($_SERVER['REQUEST_URI'] ?? ''), PHP_URL_PATH);
            if ($path === '' || $path === '/') {
                $home = ArticleHtml::homePage($html);
                if ($home !== null) {
                    return $this->htmlResponse($home);
                }
            } elseif (preg_match('#/article/([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})/?$#i', $path, $match)) {
                $page = ArticleHtml::page($match[1], $html);
                if ($page !== null) {
                    return $this->htmlResponse($page);
                }
            }
        } catch (\Throwable $e) {
            // 数据库不可用等异常时仍返回 SPA 壳，避免首页整体 500
        }

        return $this->htmlResponse($html);
    }

    /** 命中常见搜索引擎 UA 才输出预渲染内容 */
    private function isSearchEngineBot(): bool
    {
        $ua = strtolower((string) ($_SERVER['HTTP_USER_AGENT'] ?? ''));
        if ($ua === '') {
            return false;
        }

        foreach (self::SEARCH_ENGINE_UA as $needle) {
            if (strpos($ua, $needle) !== false) {
                return true;
            }
        }

        return false;
    }

    /** 输出可按 UA 缓存的 HTML，避免 CDN 把蜘蛛版缓存给普通用户 */
    private function htmlResponse(string $html): Response
    {
        return Response::create($html, 'html')->header(['Vary' => 'User-Agent']);
    }

    public function hello($name = 'ThinkPHP8')
    {
        return 'hello,' . $name;
    }
}
