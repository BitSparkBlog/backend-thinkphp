<?php

namespace app\controller;

use app\BaseController;
use think\Response;

class Index extends BaseController
{
    /**
     * 站点首页：直接输出前端构建产物，后端不再返回 ThinkPHP 欢迎页。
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

        return Response::create(file_get_contents($file), 'html');
    }

    public function hello($name = 'ThinkPHP8')
    {
        return 'hello,' . $name;
    }
}
