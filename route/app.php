<?php
use think\facade\Route;

// 动态 sitemap：每次访问实时构建；Nginx/Apache 需把 sitemap*.xml 转给 PHP（见 README）
Route::get('sitemap.xml', 'api/sitemapXml')->completeMatch();
Route::get('sitemap-<type>-<page>.xml', 'api/sitemapPart')
    ->pattern(['type' => 'tag|cate|article', 'page' => '\d+'])
    ->completeMatch();

Route::post('api/login', 'api/login');
Route::get('api/captcha', 'api/captcha');
Route::get('api/me', 'api/me');
Route::put('api/config/profile', 'api/saveProfile');
Route::put('api/config/brand', 'api/saveBrand');
Route::put('api/config/site', 'api/saveSite');
Route::put('api/config/settings', 'api/saveSettings');
Route::put('api/config/ai', 'api/saveAiSettings');
Route::put('api/admin/baidu/token', 'api/saveBaiduToken');
Route::put('api/admin/baidu/sitemap', 'api/saveBaiduSitemap');
Route::post('api/admin/baidu/sitemap/generate', 'api/generateBaiduSitemap');
Route::post('api/admin/baidu/push', 'api/pushBaidu');
Route::get('api/article/:id/like', 'api/articleLikeState');
Route::post('api/article/:id/like', 'api/toggleArticleLike');
Route::put('api/article/:id/seo', 'api/saveArticleSeo');
Route::put('api/article/:id/top', 'api/setArticleTop');
Route::post('api/article', 'api/createArticle');
Route::put('api/article/:id', 'api/updateArticle');
Route::delete('api/article/:id', 'api/deleteArticle');
// AI 编写只保留流式接口；完全匹配避免全局前缀匹配误伤其他 /api/ai/write/* 路径
Route::post('api/ai/write/stream', 'api/aiWriteStream')->completeMatch();
Route::post('api/upload/avatar', 'api/uploadAvatar');
Route::post('api/upload/:type', 'api/uploadBrand');
// 访客头像库：公开读取；后台批量上传/删除须先注册，避免被通配路由截获
Route::get('api/guest-avatars', 'api/guestAvatars')->completeMatch();
Route::post('api/admin/guest-avatars/upload', 'api/uploadGuestAvatars');
Route::delete('api/admin/guest-avatars/:id', 'api/deleteGuestAvatar');
Route::post('api/cate', 'api/createCate');
Route::put('api/cate/:id', 'api/updateCate');
Route::delete('api/cate/:id', 'api/deleteCate');
Route::get('api/bootstrap', 'api/bootstrap');
Route::get('api/site/:section', 'api/siteSection');
// 图片访问：原图私有存储，链接访问时由服务端动态叠加水印
Route::get('image/:path', 'api/serveImage')->pattern(['path' => '[\w\-\.\/]+']);
Route::get('uploads/:path', 'api/serveImage')->pattern(['path' => '[\w\-\.\/]+']);
Route::put('api/admin/about', 'api/saveAbout');
Route::put('api/admin/resume', 'api/saveResume');
Route::put('api/admin/slides', 'api/saveSlides');
// 访客身份：独立 bs_visitor 表 + scope=visitor token，与后台鉴权隔离
Route::post('api/visitor/register', 'api/registerVisitor')->completeMatch();
Route::get('api/visitor/me', 'api/visitorMe')->completeMatch();
// 访客公开提交：按后台互动设置决定先审后发与垃圾过滤，不在 JWT 保护范围内
Route::post('api/comment', 'api/submitComment');
Route::post('api/wall', 'api/submitWall');
Route::post('api/link', 'api/submitLink');
// 通用资源整表同步：相册/友链/标签/评论/留言/回声/装备/鱼塘/足迹/里程碑/闪念/赞助
Route::put('api/admin/sync/:resource', 'api/syncResource');
// 账号管理：须放在通配 admin/:section 之前，避免被当作普通 section
Route::get('api/admin/accounts', 'api/accounts');
Route::post('api/admin/account', 'api/createAccount');
Route::put('api/admin/account/:id', 'api/updateAccount');
Route::delete('api/admin/account/:id', 'api/deleteAccount');
Route::get('api/admin/:section', 'api/adminSection');
// 通配路由非完全匹配：两段式须排在单段式之前，否则 /api/cate/<id> 会命中列表方法
Route::get('api/:name/:id', 'api/item');
Route::get('api/:name', 'api/resource');

Route::get('think', function () {
    return 'hello,ThinkPHP8!';
});

Route::get('hello/:name', 'index/hello');

// SPA 路由回退：未匹配的 GET 请求仍返回前端入口，保证文章等内页刷新可用
Route::miss('index/index');
