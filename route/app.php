<?php
use think\facade\Route;
use app\middleware\JwtAuth;

/*
 * 路由分两组：
 * - 公开组：前台读取、访客身份与提交、图片访问，无需登录。
 * - 鉴权组：后台写接口与后台取数，统一走 JwtAuth 中间件，token 无效返回 401。
 * 通配路由留在各自组末尾，避免抢先命中具体接口。
 */

/* ---------------- 公开接口 ---------------- */
Route::group(function () {
    // 动态 sitemap：每次访问实时构建；Nginx/Apache 需把 sitemap*.xml 转给 PHP（见 README）
    Route::get('sitemap.xml', 'api/sitemapXml')->completeMatch();
    Route::get('sitemap-<type>-<page>.xml', 'api/sitemapPart')
        ->pattern(['type' => 'home|tag|cate|article', 'page' => '\d+'])
        ->completeMatch();

    Route::post('api/login', 'api/login');
    Route::get('api/captcha', 'api/captcha');

    // 文章点赞：公开，靠 visitorId 去重
    Route::get('api/article/:id/like', 'api/articleLikeState');
    Route::post('api/article/:id/like', 'api/toggleArticleLike');

    // 文章阅读数：公开，靠 visitorId 去重
    Route::post('api/article/:id/view', 'api/recordArticleView');

    // 文章资源下载：公开入口，付费资源在方法内凭访客 token 校验已购订单
    Route::get('api/article/resource/:key', 'api/downloadArticleResource');

    // 付费资源下单与查单：凭访客 token 识别购买者（方法内校验 scope=visitor）
    Route::post('api/payment/order', 'api/createPaymentOrder');
    Route::get('api/payment/order/:orderNo', 'api/paymentOrderStatus');

    // 支付异步回调：由支付平台服务器调用，靠各自签名验签，不走 JWT
    Route::post('api/payment/notify/wechat', 'api/wechatPayNotify')->completeMatch();
    Route::post('api/payment/notify/alipay', 'api/alipayNotify')->completeMatch();

    // 访客头像库公开读取
    Route::get('api/guest-avatars', 'api/guestAvatars')->completeMatch();

    // 前台数据：首屏全量与版块按需取数
    Route::get('api/bootstrap', 'api/bootstrap');
    Route::get('api/site/:section', 'api/siteSection');

    // 图片访问：原图私有存储，链接访问时由服务端动态叠加水印
    Route::get('image/:path', 'api/serveImage')->pattern(['path' => '[\w\-\.\/]+']);
    Route::get('uploads/:path', 'api/serveImage')->pattern(['path' => '[\w\-\.\/]+']);

    // 访客身份：独立 bs_visitor 表 + scope=visitor token，与后台鉴权隔离
    Route::post('api/visitor/register', 'api/registerVisitor')->completeMatch();
    Route::get('api/visitor/me', 'api/visitorMe')->completeMatch();
    // 访客公开提交：按后台互动设置决定先审后发与垃圾过滤
    Route::post('api/comment', 'api/submitComment');
    Route::post('api/wall', 'api/submitWall');
    Route::post('api/link', 'api/submitLink');
    // 赞助：确认赞助信息后创建支付订单，支付成功回调再写入赞助名单（旧库无 url 列）
    Route::post('api/sponsor', 'api/createSponsorOrder');
});

/* ---------------- 后台接口：统一 JWT 鉴权 ---------------- */
Route::group(function () {
    Route::put('api/config/profile', 'api/saveProfile');
    Route::put('api/config/brand', 'api/saveBrand');
    Route::put('api/config/site', 'api/saveSite');
    Route::put('api/config/settings', 'api/saveSettings');
    Route::put('api/config/ai', 'api/saveAiSettings');
    Route::put('api/config/amap', 'api/saveAmapKey');
    Route::put('api/config/payment', 'api/savePaymentSettings');

    Route::put('api/admin/baidu/token', 'api/saveBaiduToken');
    Route::put('api/admin/baidu/sitemap', 'api/saveBaiduSitemap');
    Route::post('api/admin/baidu/sitemap/generate', 'api/generateBaiduSitemap');
    Route::post('api/admin/baidu/push', 'api/pushBaidu');

    Route::put('api/admin/indexnow/key', 'api/saveIndexNowKey');
    Route::post('api/admin/indexnow/push', 'api/pushIndexNow');

    Route::put('api/article/:id/seo', 'api/saveArticleSeo');
    Route::put('api/article/:id/top', 'api/setArticleTop');
    // 必须完整匹配：否则 /api/article/resource 会被这条前缀规则当成新建文章接口
    Route::post('api/article', 'api/createArticle')->completeMatch();
    Route::put('api/article/:id', 'api/updateArticle');
    Route::delete('api/article/:id', 'api/deleteArticle');
    // AI 编写只保留流式接口；完全匹配避免全局前缀匹配误伤其他 /api/ai/write/* 路径
    Route::post('api/ai/write/stream', 'api/aiWriteStream')->completeMatch();

    Route::post('api/upload/avatar', 'api/uploadAvatar');
    Route::post('api/upload/:type', 'api/uploadBrand');
    Route::post('api/article/resource', 'api/uploadArticleResource')->completeMatch();
    Route::post('api/admin/guest-avatars/upload', 'api/uploadGuestAvatars');
    Route::delete('api/admin/guest-avatars/:id', 'api/deleteGuestAvatar');

    Route::post('api/cate', 'api/createCate');
    Route::put('api/cate/:id', 'api/updateCate');
    Route::delete('api/cate/:id', 'api/deleteCate');

    Route::put('api/admin/about', 'api/saveAbout');
    Route::put('api/admin/resume', 'api/saveResume');
    Route::put('api/admin/slides', 'api/saveSlides');

    // 通用资源整表同步：相册/友链/标签/评论/留言/回声/装备/鱼塘/足迹/里程碑/闪念/赞助
    Route::put('api/admin/sync/:resource', 'api/syncResource');

    // 账号管理：须放在通配 admin/:section 之前，避免被当作普通 section
    Route::get('api/admin/accounts', 'api/accounts');
    Route::post('api/admin/account', 'api/createAccount');
    Route::put('api/admin/account/:id', 'api/updateAccount');
    Route::delete('api/admin/account/:id', 'api/deleteAccount');

    // 后台列表分页：文章管理、百度/IndexNow 推送清单；须放在通配 section 之前
    Route::get('api/admin/article-page', 'api/adminArticlePage')->completeMatch();
    Route::get('api/admin/push-page', 'api/adminPushPage')->completeMatch();

    // 后台数据按页面取数 + 当前登录账号
    Route::get('api/admin/:section', 'api/adminSection');
    Route::get('api/me', 'api/me');

    // 通用资源读取：通配放最后，两段式须排在单段式之前
    Route::get('api/:name/:id', 'api/item');
    Route::get('api/:name', 'api/resource');
})->middleware(JwtAuth::class);

// SPA 路由回退：未匹配的 GET 请求仍返回前端入口，保证文章等内页刷新可用
Route::miss('index/index');
