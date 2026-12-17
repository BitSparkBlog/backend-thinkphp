<?php
declare (strict_types = 1);

namespace app\controller;

use app\BaseController;
use app\common\JwtGuard;
use app\common\WatermarkRenderer;
use think\facade\Cache;
use think\facade\Db;
use think\facade\Log;

class Api extends BaseController
{
    private const JWT_TTL = 604800;
    private const SECRET_DOMAIN_AI = 'bitspark:ai:api-key:v1';
    private const SECRET_DOMAIN_BAIDU = 'bitspark:baidu:token:v1';
    private const SECRET_DOMAIN_INDEXNOW = 'bitspark:indexnow:key:v1';
    private const SECRET_DOMAIN_AMAP = 'bitspark:amap:key:v1';
    private const SECRET_DOMAIN_PAYMENT = 'bitspark:payment:secret:v1';
    /** Sitemap 默认收录的静态页面（首页始终单独收录） */
    private const SITEMAP_PAGES = [
        '/data', '/album', '/wall', '/record', '/friend', '/sponsors',
        '/footprint', '/milestone', '/fishpond', '/echoes', '/resume',
        '/equipment', '/my',
    ];

    /** 图片上传类型 => 私有原图存储子目录 */
    /** 文章附件白名单与大小上限（60MB） */
    private const ARTICLE_RESOURCE_EXTS = [
        'zip', 'rar', '7z', 'tar', 'gz', 'pdf', 'doc', 'docx', 'xls', 'xlsx',
        'ppt', 'pptx', 'txt', 'md', 'json', 'csv', 'epub', 'mobi', 'apk', 'ipa', 'dmg',
    ];
    private const ARTICLE_RESOURCE_MAX_SIZE = 60 * 1024 * 1024;

    private const UPLOAD_TYPES = [
        'avatar' => 'avatar',
        'guest-avatar' => 'guest-avatar',
        'logo' => 'logo',
        'logo-dark' => 'logo-dark',
        'favicon' => 'favicon',
        'slide' => 'slide',
        'slide-mobile' => 'slide-mobile',
        'social' => 'social',
        'home-bg' => 'home-bg',
        'cate-bg' => 'cate-bg',
        'watermark' => 'watermark',
        'article' => 'article',
        'album' => 'album',
        'photo' => 'photo',
        'wall' => 'wall',
        'echo' => 'echo',
        'record' => 'record',
        'footprint' => 'footprint',
        'milestone' => 'milestone',
        'equipment' => 'equipment',
        'sponsor' => 'sponsor',
    ];

    private const PROFILE_KEYS = [
        'name', 'avatar', 'age', 'title', 'role', 'location', 'email', 'github',
        'phone', 'signature', 'bio', 'tags',
        'homeLongitude', 'homeLatitude',
    ];

    private const RESOURCES = [
        'admin_user', 'article', 'cate', 'tag', 'comment', 'wall', 'echo', 'record',
        'record_comment', 'album', 'photo', 'link', 'sponsor_tier', 'sponsor_record',
        'brand_partner', 'footprint', 'milestone', 'equipment', 'rss', 'config',
        'about_section', 'resume', 'admin_log', 'traffic_stat',
    ];

    /** 通用资源接口不开放原始配置、账号与操作日志表 */
    private const SENSITIVE_RESOURCES = ['config', 'admin_user', 'admin_log'];

    private const JSON_FIELDS = [
        'article' => ['config'],
        'record' => ['images'],
        'footprint' => ['images'],
        'milestone' => ['images'],
        'sponsor_tier' => ['rights'],
        'config' => ['value'],
        'about_section' => ['value'],
        'resume' => ['value'],
    ];

    private const NO_SOFT_DELETE = [
        'article_cate', 'article_tag', 'config', 'about_section', 'resume', 'payment_order',
    ];

    private const ORDERS = [
        'article' => 'create_time desc',
        'cate' => 'sort asc',
        'tag' => 'article_count desc',
        'comment' => 'create_time desc',
        'wall' => 'create_time desc',
        'echo' => 'create_time desc',
        'record' => 'create_time desc',
        'record_comment' => 'create_time asc',
        'album' => 'sort asc',
        'photo' => 'sort asc',
        'link' => 'sort asc',
        'sponsor_tier' => 'sort asc',
        'sponsor_record' => 'time desc',
        'brand_partner' => 'sort asc',
        'footprint' => 'create_time desc',
        'milestone' => 'date desc',
        'equipment' => 'sort asc',
        'rss' => 'create_time desc',
    ];

    public function bootstrap()
    {
        $configs = $this->configs();
        $cateRows = $this->rows('cate');
        $tagRows = $this->rows('tag');
        $cateMap = array_column($cateRows, null, 'id');
        $tagMap = array_column($tagRows, null, 'id');
        $articleList = $this->articles($cateMap, $tagMap);
        $commentList = $this->comments(true);
        $recordList = $this->records();
        $albumList = $this->albums();

        // 统一个人资料：profile 是唯一数据源，同步覆盖各展示位
        $profileData = $this->profileData($configs);
        $profile = $profileData['profile'];
        $webConfig = $profileData['webConfig'];
        $about = $profileData['about'];
        $resumeData = $profileData['resumeData'];

        $data = [
            'profile' => $profile,
            'webConfig' => $webConfig,
            'statis' => $this->statis($configs),
            'siteStartDate' => $configs['site_start_date'] ?? '',
            'typedWords' => $configs['typed_words'] ?? [],
            'emojiBag' => $configs['emoji_bag'] ?? [],
            'swiper' => $configs['swiper'] ?? [],
            'theme' => $configs['theme'] ?? [],
            'cateList' => $this->cateTree($cateRows),
            'tagList' => array_values(array_map(fn($t) => $this->mapTag($t), $tagRows)),
            'articleList' => $articleList,
            'commentList' => $commentList,
            'wallList' => $this->publicRows('wall'),
            'echoList' => $this->echoes(),
            'recordList' => $recordList,
            'friendList' => $this->publicRows('link'),
            'sponsorTiers' => $this->simple('sponsor_tier'),
            'sponsorRecords' => $this->simple('sponsor_record'),
            'brandPartners' => $this->simple('brand_partner'),
            'paymentChannels' => $this->publicPaymentChannels($configs),
            'footprintList' => $this->simple('footprint'),
            'milestoneList' => $this->simple('milestone'),
            'equipmentList' => $this->simple('equipment'),
            'rssList' => $this->simple('rss'),
            'albumList' => $albumList,
            'resumeData' => $resumeData,
            'about' => $about,
            'admin' => $this->adminData(),
        ];

        return $this->ok($data);
    }

    /** 前台数据：按数据域单独请求，文章列表支持分页与筛选参数 */
    public function siteSection(string $section)
    {
        $params = request()->param();
        $data = $this->buildSiteSection($section, is_array($params) ? $params : []);
        return $data === null ? $this->fail('未知的数据版块', 404) : $this->ok($data);
    }

    /** 后台数据：按管理页面单独取数 */
    public function adminSection(string $section)
    {
        $data = $this->buildAdminSection($section);
        return $data === null ? $this->fail('未知的数据版块', 404) : $this->ok(['admin' => $data]);
    }

    /** 后台文章列表分页：筛选与页码都在数据库层完成，避免一次拉全量文章 */
    public function adminArticlePage()
    {
        $params = request()->param();
        $page = max(1, min(100000, (int) ($params['page'] ?? 1)));
        $pageSize = max(1, min(100, (int) ($params['pageSize'] ?? 10)));
        $query = $this->articleQuery($params);
        if (trim((string) ($params['status'] ?? '')) !== '') {
            $query->where('status', (string) $params['status']);
        }
        $total = (clone $query)->count();
        $totalPages = $total > 0 ? (int) ceil($total / $pageSize) : 0;
        if ($page > $totalPages && $totalPages > 0) {
            $page = $totalPages;
        }
        $rows = (clone $query)
            ->order('is_top desc, create_time desc')
            ->page($page, $pageSize)
            ->select()
            ->toArray();
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');
        $list = array_map(
            fn(array $article) => $this->adminArticle($article),
            $this->decorateArticles($rows, $cateMap, $tagMap)
        );
        return $this->ok([
            'list' => $list,
            'pagination' => [
                'page' => $page,
                'pageSize' => $pageSize,
                'total' => (int) $total,
                'totalPages' => $totalPages,
            ],
        ]);
    }

    /** 后台推送清单分页：百度按 id、IndexNow 按链接记状态，先换成 id 集合再做数据库筛选 */
    public function adminPushPage()
    {
        $params = request()->param();
        $channel = (string) ($params['channel'] ?? 'baidu');
        $byId = $channel !== 'indexnow';
        $pushKey = $byId ? 'baidu_push' : 'indexnow_push';
        $configs = $this->configs();
        $webConfig = is_array($configs['web_config'] ?? null) ? $configs['web_config'] : [];
        $siteUrl = rtrim(trim((string) ($webConfig['siteUrl'] ?? '')), '/');
        $pushed = is_array($configs[$pushKey] ?? null) ? $configs[$pushKey] : [];

        // 推送记录 key 统一换算成文章 id：百度按 id，IndexNow 按链接且允许非文章链接
        $pushedIds = [];
        foreach (array_keys($pushed) as $key) {
            $key = (string) $key;
            if ($byId) {
                $pushedIds[] = $key;
            } elseif (preg_match('#/article/(.+)$#', $key, $match)) {
                $pushedIds[] = rawurldecode($match[1]);
            }
        }
        $pushedIds = array_values(array_unique(array_filter($pushedIds)));
        $pushedTotal = $pushedIds
            ? (int) Db::name('article')->whereNull('delete_time')->whereIn('id', $pushedIds)->count()
            : 0;

        $page = max(1, min(100000, (int) ($params['page'] ?? 1)));
        $pageSize = max(1, min(100, (int) ($params['pageSize'] ?? 10)));
        $query = $this->articleQuery($params);
        $filter = (string) ($params['pushed'] ?? 'all');
        if ($filter === 'pushed') {
            $query->whereIn('id', $pushedIds ?: ['__none__']);
        } elseif ($filter === 'pending') {
            $query->whereNotIn('id', $pushedIds ?: ['__none__']);
        }
        $total = (clone $query)->count();
        $totalPages = $total > 0 ? (int) ceil($total / $pageSize) : 0;
        if ($page > $totalPages && $totalPages > 0) {
            $page = $totalPages;
        }
        $rows = (clone $query)
            ->order('is_top desc, create_time desc')
            ->page($page, $pageSize)
            ->select()
            ->toArray();
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');
        $decorated = $this->decorateArticles($rows, $cateMap, $tagMap);
        $list = array_map(
            fn(array $article) => $this->pushArticleItem($article, $siteUrl, $pushed, $byId),
            $decorated
        );
        return $this->ok([
            'list' => $list,
            'pushedTotal' => $pushedTotal,
            'pagination' => [
                'page' => $page,
                'pageSize' => $pageSize,
                'total' => (int) $total,
                'totalPages' => $totalPages,
            ],
        ]);
    }

    /** 后台账号列表：脱敏输出，绝不返回密码哈希 */
    public function accounts()
    {
        if ($error = $this->superAdminError()) {
            return $error;
        }
        return $this->ok(['accounts' => $this->accountRows()]);
    }

    /** 新建后台账号：口令使用 password_hash 落库 */
    public function createAccount()
    {
        if ($error = $this->superAdminError()) {
            return $error;
        }
        $payload = $this->accountPayload(true);
        if ($payload === null) {
            return $this->fail('请求数据格式错误或口令少于 6 位');
        }
        if ($this->accountByUsername($payload['username'])) {
            return $this->fail('登录账号已存在', 409);
        }

        $id = $this->uuid();
        $now = date('Y-m-d H:i:s');
        Db::name('admin_user')->insert([
            'id' => $id,
            'username' => $payload['username'],
            'password' => password_hash($payload['password'], PASSWORD_DEFAULT),
            'nickname' => $payload['nickname'],
            'avatar' => '',
            'role' => $payload['role'],
            'status' => $payload['status'],
            'last_login' => null,
            'create_time' => $now,
            'update_time' => $now,
            'delete_time' => null,
        ]);

        return $this->ok(['account' => $this->accountView($this->findAccountRow($id))]);
    }

    /** 编辑后台账号：口令留空表示保持原口令 */
    public function updateAccount(string $id)
    {
        if ($error = $this->superAdminError()) {
            return $error;
        }
        if ($this->findAccountRow($id) === []) {
            // 用 400 而非 404：nginx 的 error_page 404 会返回前端入口，前端拿不到 JSON 错误
            return $this->fail('账号不存在');
        }
        $payload = $this->accountPayload(false);
        if ($payload === null) {
            return $this->fail('请求数据格式错误或口令少于 6 位');
        }

        // 自我保护：不允许禁用或降级当前登录账号，避免把自己锁在后台之外
        if ($id === $this->currentAdminId()
            && ($payload['status'] !== 1 || $payload['role'] !== 'superadmin')) {
            return $this->fail('不能禁用或降级当前登录账号');
        }

        $existing = $this->accountByUsername($payload['username']);
        if ($existing && (string) $existing['id'] !== $id) {
            return $this->fail('登录账号已存在', 409);
        }

        $data = [
            'username' => $payload['username'],
            'nickname' => $payload['nickname'],
            'role' => $payload['role'],
            'status' => $payload['status'],
            'update_time' => date('Y-m-d H:i:s'),
        ];
        if ($payload['password'] !== '') {
            $data['password'] = password_hash($payload['password'], PASSWORD_DEFAULT);
        }
        Db::name('admin_user')->where('id', $id)->update($data);

        return $this->ok(['account' => $this->accountView($this->findAccountRow($id))]);
    }

    /** 删除后台账号：软删除，禁止删除当前登录账号 */
    public function deleteAccount(string $id)
    {
        if ($error = $this->superAdminError()) {
            return $error;
        }
        if ($id === $this->currentAdminId()) {
            return $this->fail('不能删除当前登录账号');
        }
        if ($this->findAccountRow($id) === []) {
            // 用 400 而非 404：nginx 的 error_page 404 会返回前端入口，前端拿不到 JSON 错误
            return $this->fail('账号不存在');
        }

        Db::name('admin_user')->where('id', $id)->update(['delete_time' => date('Y-m-d H:i:s')]);

        return $this->ok(['id' => $id]);
    }

    /**
     * 访客地图坐标：按经纬度聚合（高德 IP 定位为城市级中心点，同城会重合），
     * 只下发坐标与人数，不含昵称/头像/IP；缓存 10 分钟，避免每次首页请求都聚合几万行。
     */
    private function visitorGeoPoints(): array
    {
        $cacheKey = 'visitor:geo:points';
        $cached = Cache::get($cacheKey);
        if (is_array($cached)) {
            return $cached;
        }
        $rows = Db::name('visitor')
            ->whereNotNull('longitude')
            ->whereNotNull('latitude')
            ->whereNull('delete_time')
            ->field('longitude, latitude, COUNT(*) AS visitors')
            ->group('longitude, latitude')
            ->order('visitors', 'desc')
            ->limit(200)
            ->select();
        $points = [];
        foreach ($rows as $row) {
            $item = is_array($row) ? $row : $row->toArray();
            $lng = (float) ($item['longitude'] ?? 0);
            $lat = (float) ($item['latitude'] ?? 0);
            if ($lng < -180 || $lng > 180 || $lat < -90 || $lat > 90) {
                continue;
            }
            $points[] = [
                'longitude' => round($lng, 6),
                'latitude' => round($lat, 6),
                'visitors' => (int) ($item['visitors'] ?? 0),
            ];
        }
        Cache::set($cacheKey, $points, 600);
        return $points;
    }

    private function buildSiteSection(string $section, array $params = []): ?array
    {
        $configs = $this->configs();
        switch ($section) {
            // 细粒度前台数据：每个 section 只返回单个数据域，由页面/组件按需请求
            case 'webConfig':
                // 前台首屏必调此分节：在此记录当日访问；管理端请求不计数
                $auth = (string) $this->request->header('Authorization', '');
                if (!str_starts_with($auth, 'Bearer ') || $this->verifyToken(substr($auth, 7)) === null) {
                    $this->recordDailyTraffic();
                }
                return ['webConfig' => $this->profileData($configs)['webConfig']];
            case 'profile':
                return ['profile' => $this->profileData($configs)['profile']];
            case 'statis':
                return ['statis' => $this->statis($configs)];
            case 'siteStartDate':
                return ['siteStartDate' => $configs['site_start_date'] ?? ''];
            case 'typedWords':
                return ['typedWords' => $configs['typed_words'] ?? []];
            case 'emojiBag':
                return ['emojiBag' => $configs['emoji_bag'] ?? []];
            case 'swiper':
                return ['swiper' => $configs['swiper'] ?? []];
            case 'theme':
                return ['theme' => $configs['theme'] ?? []];
            case 'cateList':
                return ['cateList' => $this->cateTree($this->rows('cate'))];
            case 'tagList':
                return ['tagList' => $this->tagList()];
            case 'articleList':
                return $this->articleListSection($params);
            case 'articleDetail':
                return $this->articleDetailSection($params);
            case 'articleRandom':
                return $this->articleRandomSection($params);
            case 'articleHot':
                return $this->articleHotSection($params);
            case 'articleArchive':
                return ['articleArchive' => $this->articleArchive()];
            case 'articleCalendar':
                return ['articleCalendar' => $this->articleCalendar()];
            case 'commentList':
                return ['commentList' => $this->comments(true)];
            case 'recordList':
                return ['recordList' => $this->records()];
            case 'about':
                return ['about' => $this->profileData($configs)['about']];
            case 'visitorGeoList':
                return ['visitorGeoList' => $this->visitorGeoPoints()];
            case 'sponsorTiers':
                return ['sponsorTiers' => $this->simple('sponsor_tier')];
            case 'sponsorRecords':
                return ['sponsorRecords' => $this->simple('sponsor_record')];
            case 'paymentChannels':
                return ['paymentChannels' => $this->publicPaymentChannels($configs)];
            case 'brandPartners':
                return ['brandPartners' => $this->simple('brand_partner')];

            // 以下聚合 section 仅兼容旧版 dist；新前端源码不再调用
            case 'base':
                $profileData = $this->profileData($configs);
                return [
                    'profile' => $profileData['profile'],
                    'webConfig' => $profileData['webConfig'],
                    'statis' => $this->statis($configs),
                    'siteStartDate' => $configs['site_start_date'] ?? '',
                    'typedWords' => $configs['typed_words'] ?? [],
                    'emojiBag' => $configs['emoji_bag'] ?? [],
                    'swiper' => $configs['swiper'] ?? [],
                    'theme' => $configs['theme'] ?? [],
                ];
            case 'shell':
                return [
                    'cateList' => $this->cateTree($this->rows('cate')),
                    'tagList' => $this->tagList(),
                    'articleList' => $this->articleRows(),
                    'commentList' => $this->comments(true),
                    'recordList' => $this->records(),
                    'about' => $this->profileData($configs)['about'],
                ];
            case 'home':
                return [
                    'wallList' => $this->publicRows('wall'),
                    'articleList' => $this->articleRows(),
                    'cateList' => $this->cateTree($this->rows('cate')),
                    'tagList' => $this->tagList(),
                    'friendList' => $this->publicRows('link'),
                    'visitorGeoList' => $this->visitorGeoPoints(),
                ];
            case 'article':
                return ['articleList' => $this->articleRows(), 'commentList' => $this->comments(true)];
            case 'cate':
                return ['cateList' => $this->cateTree($this->rows('cate')), 'articleList' => $this->articleRows()];
            case 'tags':
            case 'tag':
                return ['tagList' => $this->tagList(), 'articleList' => $this->articleRows()];
            case 'data':
                return [
                    'statis' => $this->statis($configs),
                    'siteStartDate' => $configs['site_start_date'] ?? '',
                    'cateList' => $this->cateTree($this->rows('cate')),
                    'tagList' => $this->tagList(),
                    'articleList' => $this->articleRows(),
                ];
            case 'album':
                return ['albumList' => $this->albums()];
            case 'wall':
                return ['wallList' => $this->publicRows('wall')];
            case 'record':
                return ['recordList' => $this->records()];
            case 'friend':
                return ['friendList' => $this->publicRows('link')];
            case 'sponsor':
                return [
                    'sponsorTiers' => $this->simple('sponsor_tier'),
                    'sponsorRecords' => $this->simple('sponsor_record'),
                    'brandPartners' => $this->simple('brand_partner'),
                ];
            case 'footprint':
                return ['footprintList' => $this->simple('footprint')];
            case 'milestone':
                return ['milestoneList' => $this->simple('milestone')];
            case 'fishpond':
                return ['rssList' => $this->simple('rss')];
            case 'echoes':
                return ['echoList' => $this->echoes()];
            case 'equipment':
                return ['equipmentList' => $this->simple('equipment')];
            case 'resume':
                return ['resumeData' => $this->profileData($configs)['resumeData']];
            case 'my':
                return ['about' => $this->profileData($configs)['about']];
        }
        return null;
    }

    private function buildAdminSection(string $section): ?array
    {
        $configs = $this->configs();
        switch ($section) {
            case 'dashboard':
                return [
                    'adminStats' => $this->adminStats(),
                    'trafficTrend' => $this->trafficTrend(),
                    'trafficDaily' => $this->trafficDaily(),
                    'categoryDistribution' => $this->categoryDistribution(),
                    'adminActivities' => $this->adminActivities(),
                ];
            case 'articles':
                return ['adminArticles' => $this->adminArticles(), 'adminCategories' => $this->adminCategories()];
            case 'categories':
                return ['adminCategories' => $this->adminCategories()];
            case 'tags':
                return ['adminTags' => $this->adminTags()];
            case 'comments':
                return ['adminComments' => $this->adminComments()];
            case 'messages':
                return ['adminMessages' => $this->adminMessages()];
            case 'albums':
                return ['adminAlbums' => $this->adminAlbums()];
            case 'links':
                return ['adminLinks' => $this->adminLinks()];
            case 'visitors':
                return ['adminVisitors' => $this->adminVisitors()];
            case 'payments':
                return ['adminPaymentOrders' => $this->adminPaymentOrders()];
            case 'settings':
                return [
                    'adminSettings' => $this->adminSettings($configs),
                    'adminAiSettings' => $this->aiSettingsView($configs),
                    'amapSettings' => $this->amapSettingsView($configs),
                    'paymentSettings' => $this->paymentSettingsView($configs),
                ];
            case 'baidu':
                return ['baiduSettings' => $this->baiduSettingsView($configs)];
            case 'indexnow':
                return ['indexnowSettings' => $this->indexnowSettingsView($configs)];
            case 'slides':
                return ['swiper' => $configs['swiper'] ?? []];
            case 'resume':
                return ['resumeData' => $this->profileData($configs)['resumeData']];
            case 'profile':
                return ['about' => $this->profileData($configs)['about']];
            case 'records':
                return ['recordList' => $this->records()];
            case 'wall':
                return ['wallList' => $this->simple('wall')];
            case 'fishpond':
                return ['rssList' => $this->simple('rss')];
            case 'echoes':
                return ['echoList' => $this->echoes()];
            case 'footprints':
                return ['footprintList' => $this->simple('footprint')];
            case 'milestones':
                return ['milestoneList' => $this->simple('milestone')];
            case 'equipments':
                return ['equipmentList' => $this->simple('equipment')];
            case 'sponsors':
                return [
                    'sponsorTiers' => $this->simple('sponsor_tier'),
                    'sponsorRecords' => $this->simple('sponsor_record'),
                    'brandPartners' => $this->simple('brand_partner'),
                ];
        }
        return null;
    }

    public function captcha()
    {
        $chars = '23456789ABCDEFGHJKLMNPQRSTUVWXYZ';
        $code = '';
        for ($i = 0; $i < 4; $i++) {
            $code .= $chars[random_int(0, strlen($chars) - 1)];
        }

        $id = bin2hex(random_bytes(16));
        Cache::set('captcha:' . $id, $code, 300);

        $svg = [
            '<svg xmlns="http://www.w3.org/2000/svg" width="132" height="42" viewBox="0 0 132 42">',
            '<rect x="0.5" y="0.5" width="131" height="41" fill="#f4f4f4" stroke="#c62a38"/>',
            '<path d="M0 14H132M0 28H132M33 0V42M66 0V42M99 0V42" stroke="#d8d8d8" stroke-width="0.5"/>',
        ];
        for ($i = 0; $i < 4; $i++) {
            $x = 16 + $i * 29;
            $rotate = random_int(-12, 12);
            $fill = $i % 2 === 0 ? '#1a1a1a' : '#c62a38';
            $svg[] = '<text x="' . $x . '" y="30" fill="' . $fill . '" font-family="monospace" font-size="23" font-weight="700" transform="rotate(' . $rotate . ' ' . $x . ' 25)">' . $code[$i] . '</text>';
        }
        for ($i = 0; $i < 5; $i++) {
            $x1 = random_int(2, 100);
            $y1 = random_int(4, 38);
            $svg[] = '<path d="M' . $x1 . ' ' . $y1 . 'l' . random_int(16, 34) . ' ' . random_int(-12, 12) . '" stroke="' . ($i % 2 === 0 ? '#c62a38' : '#9a9a9a') . '" stroke-width="0.8" opacity="0.7"/>';
        }
        $svg[] = '</svg>';

        return $this->ok([
            'id' => $id,
            'image' => 'data:image/svg+xml;base64,' . base64_encode(implode('', $svg)),
        ]);
    }

    /** 一次性校验图片验证码：先取后删，避免重放 */
    private function checkCaptcha(string $captchaId, string $captcha): bool
    {
        $cacheKey = 'captcha:' . $captchaId;
        $expected = Cache::get($cacheKey);
        Cache::delete($cacheKey);
        return $expected !== null && $expected !== ''
            && hash_equals(strtoupper((string) $expected), strtoupper(trim($captcha)));
    }

    public function login()
    {
        $params = $this->request->param();
        $username = trim((string) ($params['username'] ?? ''));
        $password = (string) ($params['password'] ?? '');
        $captchaId = (string) ($params['captchaId'] ?? '');
        $captcha = strtoupper(trim((string) ($params['captcha'] ?? '')));

        if (!$this->checkCaptcha($captchaId, $captcha)) {
            return $this->fail('验证码错误或已过期', 401);
        }

        $user = Db::name('admin_user')
            ->where('username', $username)
            ->where('status', 1)
            ->find();

        if (!$user || !password_verify($password, $user['password'])) {
            return $this->fail('账号或口令错误', 401);
        }

        Db::name('admin_user')->where('id', $user['id'])->update(['last_login' => date('Y-m-d H:i:s')]);

        return $this->ok([
            'username' => $user['username'],
            'nickname' => $user['nickname'],
            'role' => $user['role'],
            // 后台身份头像统一取个人资料设置里的头像，不读 admin_user.avatar
            'avatar' => $this->profileAvatar(),
            'token' => $this->issueToken($user),
        ]);
    }

    public function me()
    {
        $auth = (string) $this->request->header('Authorization', '');
        if (!str_starts_with($auth, 'Bearer ')) {
            return $this->fail('缺少访问令牌', 401);
        }

        $claims = $this->verifyToken(substr($auth, 7));
        if (!$claims) {
            return $this->fail('令牌无效或已过期', 401);
        }

        return $this->ok([
            'id' => $claims['sub'] ?? '',
            'username' => $claims['username'] ?? '',
            'role' => $claims['role'] ?? '',
            'avatar' => $this->profileAvatar(),
            'exp' => $claims['exp'] ?? 0,
        ]);
    }

    /**
     * AI 编写（流式）：复用 resolveAiContext 校验与配置，走 Responses API（/responses），
     * 代理上游 stream=true 的语义化 SSE 事件，把每个 output_text.delta 转成
     * 前端 delta 事件推送给编辑器。DeepSeek 仅 Responses API 模式支持流式。
     */
    public function aiWriteStream()
    {
        // 流式生成可能持续数分钟，解除 PHP 脚本时限，避免 max_execution_time 杀进程导致 502
        @set_time_limit(0);
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $context = $this->resolveAiContext($payload);
        if (isset($context['error'])) {
            return $this->fail((string) $context['error'], (int) ($context['status'] ?? 400));
        }

        [$endpoint, $body] = $this->buildAiRequest($context);

        // 接口地址完全按用户填写使用，代码不做 /v1 等自动改写，仅按协议拼接对应端点
        $this->streamProxy(
            $context['baseUrl'] . $endpoint,
            (string) $body,
            $context['apiKey'],
            $context['protocol']
        );
    }

    /** 解析 AI 编写请求：校验参数、读取配置，返回上游请求所需的上下文 */
    private function resolveAiContext(array $payload): array
    {
        $prompt = trim((string) ($payload['prompt'] ?? ''));
        $mode = (string) ($payload['mode'] ?? 'article');
        $title = trim((string) ($payload['title'] ?? ''));
        $content = trim((string) ($payload['content'] ?? ''));
        // 目标字数：非法值回退默认 5000，限制在 200~20000 避免模型输出失控
        $wordCount = filter_var($payload['wordCount'] ?? 5000, FILTER_VALIDATE_INT);
        $wordCount = $wordCount !== false && $wordCount >= 200 && $wordCount <= 20000 ? (int) $wordCount : 5000;
        if ($prompt === '') {
            return ['error' => '请输入写作要求', 'status' => 400];
        }
        if (mb_strlen($prompt) > 2000) {
            return ['error' => '写作要求不能超过 2000 字', 'status' => 400];
        }
        if (!in_array($mode, ['outline', 'article', 'continue', 'polish', 'meta'], true)) {
            return ['error' => '不支持的写作模式', 'status' => 400];
        }

        $ai = $this->aiConfig();
        $apiKey = $ai['apiKey'];
        if ($apiKey === '') {
            // 迁移兜底：旧版把密钥写在 .env；占位符不算有效配置
            $envKey = trim((string) env('AI_API_KEY', ''));
            if ($envKey !== '' && $envKey !== 'your-api-key') {
                $apiKey = $envKey;
            }
        }
        if ($apiKey === '') {
            return ['error' => '未配置 API 密钥，请在后台「系统设置 → AI 编写」中填写', 'status' => 503];
        }
        $baseUrl = $ai['baseUrl'] !== ''
            ? $ai['baseUrl']
            : rtrim(trim((string) env('AI_BASE_URL', 'https://api.deepseek.com')), '/');
        $model = $ai['model'] !== '' ? $ai['model'] : trim((string) env('AI_MODEL', 'deepseek-chat'));

        // 统一输出约束：只返回可直接落库的 Markdown 原文，开头不写引言、结尾不写结语
        $outputRule = '只输出可直接使用的 Markdown 原文，不要用代码块把整篇内容包裹起来（正文内部必要的代码块除外）。结构要求：开头不要写"引言/前言/导语/概述"之类的开场段落，直接用 ## 二级标题进入正文分节；结尾不要写"结语/总结/小结/后记"之类的收尾段落，也不要添加任何修饰词或解释性文字，正文写完即停止。';
        $system = match ($mode) {
            'outline' => '你是技术博客编辑。根据标题和写作要求输出 Markdown 格式的文章大纲，使用 ## / ### 标题和 - 列表，不要写完整段落。' . $outputRule,
            'continue' => '你是资深技术博客作者。根据已有正文和写作要求续写后续内容，保持文风与 Markdown 结构一致，只输出续写部分，不要重复已有内容。' . $outputRule,
            'polish' => '你是资深技术编辑。润色改写给定正文，修正语病、提升表达与结构，保留原有 Markdown 结构和代码块，只输出润色后的完整正文。' . $outputRule,
            'meta' => '你是技术博客编辑。根据给定正文，生成文章的标题、标签、引言和关键词，优化标题使其准确、简洁、有吸引力。只输出一个 JSON 对象，不要输出代码块标记或任何其他文字，格式为：{"title":"优化后的标题","tags":"标签1、标签2、标签3","abstract":"80到160字的中文引言摘要","keywords":"关键词1, 关键词2, 关键词3"}。tags 用顿号分隔、3到5个；keywords 用英文逗号分隔、3到5个；abstract 概括正文核心内容、不出现 Markdown 标记。',
            default => '你是资深技术博客作者。根据标题和写作要求写一篇完整中文 Markdown 文章，直接进入正文分节展开。' . $outputRule,
        };
        // 元数据模式只输出 JSON，篇幅约束不适用
        if ($mode !== 'meta') {
            $system .= "篇幅目标：全文约 {$wordCount} 字（中文字符），请据此充分展开，避免明显少于目标字数。";
        }
        $userText = "文章标题：{$title}\n写作要求：{$prompt}";
        if ($content !== '') {
            $limit = $mode === 'meta' ? 20000 : 8000;
            $label = $mode === 'meta' ? '文章正文' : '现有正文';
            $userText .= "\n{$label}：\n" . mb_substr($content, 0, $limit);
        }

        $protocol = in_array((string) ($ai['protocol'] ?? ''), ['openai', 'openai-response', 'anthropic'], true)
            ? (string) $ai['protocol']
            : 'openai-response';

        return [
            'system' => $system,
            'userText' => $userText,
            'baseUrl' => rtrim($baseUrl, '/'),
            'model' => $model,
            'apiKey' => $apiKey,
            'protocol' => $protocol,
            'maxTokens' => $mode === 'meta' ? 2048 : (int) min(32000, max(4096, $wordCount * 1.5)),
        ];
    }

    /** 按协议构造上游端点与请求体；baseUrl 由调用方填到含版本号为止 */
    private function buildAiRequest(array $context): array
    {
        $model = $context['model'];
        $system = $context['system'];
        $userText = $context['userText'];
        $flags = JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES;

        return match ($context['protocol']) {
            // Anthropic Messages API：system 独立字段，max_tokens 必填
            'anthropic' => [
                '/messages',
                json_encode([
                    'model' => $model,
                    'system' => $system,
                    'messages' => [['role' => 'user', 'content' => $userText]],
                    'max_tokens' => $context['maxTokens'],
                    'stream' => true,
                ], $flags),
            ],
            // OpenAI Chat Completions：system / user 走 messages 数组
            'openai' => [
                '/chat/completions',
                json_encode([
                    'model' => $model,
                    'messages' => [
                        ['role' => 'system', 'content' => $system],
                        ['role' => 'user', 'content' => $userText],
                    ],
                    'stream' => true,
                ], $flags),
            ],
            // OpenAI Responses API（默认）：system 走 instructions，关思考
            default => [
                '/responses',
                json_encode([
                    'model' => $model,
                    'instructions' => $system,
                    'input' => $userText,
                    'reasoning' => ['effort' => 'none'],
                    'stream' => true,
                ], $flags),
            ],
        };
    }

    /**
     * 上游 SSE → 前端 SSE 透传：cURL 逐块接收，仅转发 choices[].delta.content。
     * 写回调里直接 echo + flush 并结束响应，绕过框架响应层，避免攒包；
     * 上游不可用时回退到一次性请求（仍按 SSE 事件输出）。
     */
    private function streamProxy(string $url, string $body, string $apiKey, string $protocol = 'openai-response')
    {
        // 强制流式：无 cURL 无法逐块透传上游 SSE，不做一次性输出降级，直接报错
        if (!function_exists('curl_init')) {
            $this->streamError('服务端缺少 cURL 扩展，无法进行流式输出');
            return;
        }

        $buffer = '';
        $status = 0;
        $upstreamError = '';
        $emitted = false;
        $nonStream = false;
        $eventName = '';
        $clientGone = false;
        $lastBeat = microtime(true);

        $headers = [
            'Content-Type: application/json',
            'Accept: text/event-stream',
        ];
        if ($protocol === 'anthropic') {
            $headers[] = 'x-api-key: ' . $apiKey;
            $headers[] = 'anthropic-version: 2023-06-01';
        } else {
            $headers[] = 'Authorization: Bearer ' . $apiKey;
        }

        $ch = curl_init($url);
        curl_setopt_array($ch, [
            CURLOPT_POST => true,
            CURLOPT_POSTFIELDS => $body,
            CURLOPT_HTTPHEADER => $headers,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_TIMEOUT => 180,
            // 等待上游首字期间定期发 SSE 注释心跳，避免 nginx fastcgi_read_timeout（默认 60s）误判为超时返回 502
            CURLOPT_NOPROGRESS => false,
            CURLOPT_PROGRESSFUNCTION => function ($ch, $downloadSize, $downloaded, $uploadSize, $uploaded) use (&$lastBeat, &$clientGone) {
                $now = microtime(true);
                if ($now - $lastBeat < 10) {
                    return 0;
                }
                $lastBeat = $now;
                if (!$this->streamHeartbeat()) {
                    $clientGone = true;
                    return 1; // 非 0 中止传输，客户端已断开
                }
                return 0;
            },
            CURLOPT_WRITEFUNCTION => function ($ch, $chunk) use (&$buffer, &$status, &$upstreamError, &$emitted, &$nonStream, &$eventName, &$clientGone) {
                $length = strlen($chunk);
                if ($status >= 400) {
                    $upstreamError .= $chunk;
                    return $length;
                }
                // SSE 事件以空行分隔；单行可能跨 chunk，先攒缓冲再逐行解析
                $buffer .= $chunk;
                while (($pos = strpos($buffer, "\n")) !== false) {
                    $line = trim(substr($buffer, 0, $pos));
                    $buffer = substr($buffer, $pos + 1);
                    if ($line === '') {
                        continue;
                    }
                    // Responses API 用 event: 行标识事件类型，记下来供 data 无 type 字段时使用
                    if (strpos($line, 'event:') === 0) {
                        $eventName = trim(substr($line, 6));
                        continue;
                    }
                    if (strpos($line, 'data:') !== 0) {
                        continue;
                    }
                    $data = trim(substr($line, 5));
                    if ($data === '[DONE]') {
                        continue;
                    }
                    $decoded = json_decode($data, true);
                    if (!is_array($decoded)) {
                        continue;
                    }
                    // 上游错误对象：{"error":{"message":"..."}} 或 Responses 的 response.failed
                    if (isset($decoded['error'])) {
                        $message = $decoded['error']['message'] ?? '';
                        $upstreamError .= is_string($message) ? $message : '';
                        continue;
                    }
                    $type = (string) ($decoded['type'] ?? $eventName);
                    if ($type === 'response.failed') {
                        $message = (string) ($decoded['response']['error']['message'] ?? '');
                        $upstreamError .= $message !== '' ? $message : 'AI 流式生成失败';
                        continue;
                    }
                    // 上游忽略 stream=true 时返回一次性 JSON：仅标记，不做内容降级
                    if (!$emitted && (isset($decoded['choices'][0]['message']['content']) || isset($decoded['data']['content']))) {
                        $nonStream = true;
                    }
                    // 兼容三种流式协议：
                    // - Chat Completions: choices[0].delta.content
                    // - Responses API: type=response.output_text.delta 时的 delta 字段
                    // - Anthropic Messages: type=content_block_delta 时的 delta.text
                    $delta = '';
                    if (isset($decoded['choices'][0]['delta']['content'])) {
                        $delta = $decoded['choices'][0]['delta']['content'];
                    } elseif ($type === 'response.output_text.delta' && isset($decoded['delta'])) {
                        $delta = $decoded['delta'];
                    } elseif ($type === 'content_block_delta' && isset($decoded['delta']['text'])) {
                        $delta = $decoded['delta']['text'];
                    }
                    if (!is_string($delta) || $delta === '') {
                        continue;
                    }
                    $emitted = true;
                    if (!$this->emitSse('delta', ['content' => $delta])) {
                        // 客户端已断开：返回 0 让 cURL 中止，避免继续消耗上游额度
                        $clientGone = true;
                        return 0;
                    }
                }
                return $length;
            },
            CURLOPT_HEADERFUNCTION => function ($ch, $header) use (&$status) {
                $length = strlen($header);
                if (preg_match('/^HTTP\/\S+\s+(\d{3})/', $header, $matches) === 1) {
                    $status = (int) $matches[1];
                }
                return $length;
            },
        ]);

        // 先发一条心跳建立响应，消除首字节前的静默窗口，避免 nginx 读超时
        if (!$this->streamHeartbeat()) {
            curl_close($ch);
            return;
        }

        $ok = curl_exec($ch);
        $error = curl_error($ch);
        curl_close($ch);

        if ($clientGone) {
            return;
        }
        if ($upstreamError !== '') {
            $this->streamError($this->aiErrorMessage($upstreamError, $status));
            return;
        }
        if ($error !== '' && !$emitted) {
            $this->streamError('AI 服务连接失败：' . mb_substr($error, 0, 160));
            return;
        }
        if ($ok === false && !$emitted) {
            $this->streamError('AI 服务请求失败');
            return;
        }
        if (!$emitted) {
            $this->streamError($nonStream
                ? '上游接口返回了一次性内容，未开启流式输出，请更换支持 stream=true 的接口或模型'
                : 'AI 未返回流式内容，请确认上游接口支持 stream=true');
            return;
        }

        $this->streamDone();
    }

    /** 解析上游错误响应体，提取 message 字段 */
    private function aiErrorMessage(string $raw, int $status): string
    {
        $decoded = json_decode($raw, true);
        if (is_array($decoded)) {
            $message = (string) ($decoded['error']['message'] ?? $decoded['message'] ?? '');
            if ($message !== '') {
                return mb_substr($message, 0, 200);
            }
        }
        return $status > 0 ? 'AI 服务返回 HTTP ' . $status : mb_substr($raw, 0, 200);
    }

    /** SSE 响应头：禁用各级缓冲，避免 Nginx / PHP-FPM 攒包导致流式变一次性 */
    private function streamHeaders(): void
    {
        if (!headers_sent()) {
            header('Content-Type: text/event-stream; charset=utf-8');
            header('Cache-Control: no-cache, no-transform');
            header('X-Accel-Buffering: no');
            header('Connection: keep-alive');
        }
        while (ob_get_level() > 0) {
            @ob_end_flush();
        }
        if (function_exists('ob_implicit_flush')) {
            ob_implicit_flush(true);
        }
    }

    /** 发送一个 SSE 事件并立即冲刷；返回 false 表示客户端已断开 */
    private function emitSse(string $event, array $data): bool
    {
        $this->streamHeaders();
        echo 'event: ' . $event . "\n";
        echo 'data: ' . json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) . "\n\n";
        if (function_exists('flush')) {
            @flush();
        }
        return !connection_aborted();
    }

    /** SSE 注释心跳：`:` 开头不是事件，前端解析器会忽略，仅用于重置 nginx 读超时计时 */
    private function streamHeartbeat(): bool
    {
        $this->streamHeaders();
        echo ": ping\n\n";
        if (function_exists('flush')) {
            @flush();
        }
        return !connection_aborted();
    }

    /** 输出 error 事件并终止响应 */
    private function streamError(string $message): void
    {
        $this->emitSse('error', ['message' => $message]);
        $this->streamEnd();
    }

    /** 输出 done 事件并终止响应 */
    private function streamDone(): void
    {
        $this->emitSse('done', []);
        $this->streamEnd();
    }

    /** 冲刷剩余缓冲并终止：避免框架在 SSE 后追加模板或 JSON */
    private function streamEnd(): void
    {
        if (function_exists('flush')) {
            @flush();
        }
        if (function_exists('fastcgi_finish_request')) {
            fastcgi_finish_request();
        }
        exit;
    }

    /** 保存 AI 编写配置：密钥加密写入 bs_config.ai，接口地址与模型明文存储 */
    public function saveAiSettings()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $baseUrl = rtrim(trim((string) ($payload['baseUrl'] ?? '')), '/');
        if ($baseUrl !== '') {
            $parts = parse_url($baseUrl);
            if (!is_array($parts) || !in_array(strtolower((string) ($parts['scheme'] ?? '')), ['http', 'https'], true)
                || filter_var($baseUrl, FILTER_VALIDATE_URL) === false) {
                return $this->fail('接口地址必须是合法的 http / https URL');
            }
        }
        if ($baseUrl === '') {
            $baseUrl = rtrim(trim((string) env('AI_BASE_URL', 'https://api.deepseek.com')), '/');
        }
        $model = trim((string) ($payload['model'] ?? ''));
        if ($model === '') {
            $model = trim((string) env('AI_MODEL', 'deepseek-chat'));
        }
        if (mb_strlen($model) > 100) {
            return $this->fail('模型名称不能超过 100 字');
        }
        $protocol = (string) ($payload['protocol'] ?? 'openai-response');
        if (!in_array($protocol, ['openai', 'openai-response', 'anthropic'], true)) {
            return $this->fail('不支持的接口协议');
        }

        $configs = $this->configs();
        $stored = is_array($configs['ai'] ?? null) ? $configs['ai'] : [];
        $cipher = (string) ($stored['apiKey'] ?? '');
        // 留空 = 保持原有密钥；勾选清除 = 删除；填入新值 = 覆盖（均不回传明文）
        if (($payload['clearApiKey'] ?? false) === true) {
            $cipher = '';
        } elseif (trim((string) ($payload['apiKey'] ?? '')) !== '') {
            try {
                $cipher = $this->encryptSecret(trim((string) $payload['apiKey']), self::SECRET_DOMAIN_AI);
            } catch (\Throwable $e) {
                return $this->fail($e->getMessage(), 500);
            }
        }

        $value = json_encode([
            'apiKey' => $cipher,
            'baseUrl' => $baseUrl,
            'model' => $model,
            'protocol' => $protocol,
        ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        if (Db::name('config')->where('name', 'ai')->find()) {
            Db::name('config')->where('name', 'ai')->update(['value' => $value]);
        } else {
            Db::name('config')->insert([
                'id' => $this->uuid(),
                'name' => 'ai',
                'value' => $value,
                'update_time' => date('Y-m-d H:i:s'),
            ]);
        }

        return $this->ok(['aiSettings' => $this->aiSettingsView(['ai' => [
            'apiKey' => $cipher,
            'baseUrl' => $baseUrl,
            'model' => $model,
            'protocol' => $protocol,
        ]])]);
    }

    /** 保存百度站长 Token：加密写入 bs_config.baidu，明文不回传 */
    public function saveBaiduToken()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $stored = is_array($configs['baidu'] ?? null) ? $configs['baidu'] : [];
        $cipher = (string) ($stored['token'] ?? '');
        if (($payload['clearToken'] ?? false) === true) {
            $cipher = '';
        } elseif (trim((string) ($payload['token'] ?? '')) !== '') {
            try {
                $cipher = $this->encryptSecret(trim((string) $payload['token']), self::SECRET_DOMAIN_BAIDU);
            } catch (\Throwable $e) {
                return $this->fail($e->getMessage(), 500);
            }
        }

        $this->setConfigValue('baidu', [
            'token' => $cipher,
            'updatedAt' => $cipher !== '' ? date('Y-m-d H:i:s') : '',
        ]);
        return $this->ok(['baiduSettings' => $this->baiduSettingsView($this->configs())]);
    }

    /** 保存 IndexNow 密钥：加密写入 bs_config.indexnow，并生成站点根目录验证文件 {key}.txt */
    public function saveIndexNowKey()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $stored = is_array($configs['indexnow'] ?? null) ? $configs['indexnow'] : [];
        $oldFile = (string) ($stored['keyFile'] ?? '');
        $key = '';
        if (($payload['clearKey'] ?? false) !== true && trim((string) ($payload['key'] ?? '')) !== '') {
            $key = trim((string) $payload['key']);
            if (preg_match('/^[A-Za-z0-9-]{8,128}$/', $key) !== 1) {
                return $this->fail('密钥格式错误：仅允许 8~128 位字母、数字与连字符');
            }
        }

        $dir = root_path() . 'public';
        if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
            return $this->fail('public 目录不存在且无法创建', 500);
        }
        if (!is_writable($dir)) {
            return $this->fail('public 目录不可写，无法写入 IndexNow 验证文件', 500);
        }

        $keyFile = $key !== '' ? $key . '.txt' : '';
        // 先写新文件、再删旧文件：换密钥过程中验证文件始终可用
        if ($keyFile !== '') {
            $newPath = $dir . DIRECTORY_SEPARATOR . $keyFile;
            if (file_exists($newPath) && !is_writable($newPath)) {
                return $this->fail($keyFile . ' 不可写，请检查文件权限', 500);
            }
            if (file_put_contents($newPath, $key, LOCK_EX) === false) {
                return $this->fail('IndexNow 验证文件写入失败', 500);
            }
        }
        if ($oldFile !== '' && $oldFile !== $keyFile) {
            $oldPath = $dir . DIRECTORY_SEPARATOR . basename($oldFile);
            if (is_file($oldPath)) {
                @unlink($oldPath);
            }
        }

        $cipher = '';
        if ($key !== '') {
            try {
                $cipher = $this->encryptSecret($key, self::SECRET_DOMAIN_INDEXNOW);
            } catch (\Throwable $e) {
                return $this->fail($e->getMessage(), 500);
            }
        }
        $this->setConfigValue('indexnow', [
            'key' => $cipher,
            'keyFile' => $keyFile,
            'updatedAt' => $cipher !== '' ? date('Y-m-d H:i:s') : '',
        ]);
        return $this->ok(['indexnowSettings' => $this->indexnowSettingsView($this->configs())]);
    }

    /** IndexNow 手动推送：服务端持密钥向全球端点提交 URL，成功即被所有参与引擎共享 */
    public function pushIndexNow()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload) || !isset($payload['urls']) || !is_array($payload['urls'])) {
            return $this->fail('请求数据格式错误');
        }

        $urls = [];
        foreach ($payload['urls'] as $url) {
            $url = trim((string) $url);
            if ($url === '' || in_array($url, $urls, true)) {
                continue;
            }
            if (filter_var($url, FILTER_VALIDATE_URL) === false
                || !in_array(strtolower((string) parse_url($url, PHP_URL_SCHEME)), ['http', 'https'], true)) {
                return $this->fail('存在非法链接：' . mb_substr($url, 0, 120));
            }
            $urls[] = $url;
        }
        if ($urls === []) {
            return $this->fail('请填写要推送的链接');
        }
        if (count($urls) > 10000) {
            return $this->fail('单次最多推送 10000 条链接');
        }

        $configs = $this->configs();
        $settings = $this->indexnowSettingsView($configs);
        if (!$settings['configured']) {
            return $this->fail('请先保存 IndexNow 密钥', 503);
        }
        if ($settings['siteUrl'] === '') {
            return $this->fail('请先在系统设置中填写站点地址', 503);
        }
        $host = strtolower((string) parse_url($settings['siteUrl'], PHP_URL_HOST));
        if ($host === '') {
            return $this->fail('系统设置中的站点地址无法解析出域名', 503);
        }
        // IndexNow 只接受与密钥所在主机同域的链接，提前拦截避免整批被拒
        foreach ($urls as $url) {
            if (strtolower((string) parse_url($url, PHP_URL_HOST)) !== $host) {
                return $this->fail('链接必须与站点同域：' . mb_substr($url, 0, 120), 422);
            }
        }

        $key = $this->decryptSecret((string) ($configs['indexnow']['key'] ?? ''), self::SECRET_DOMAIN_INDEXNOW);
        $body = json_encode([
            'host' => $host,
            'key' => $key,
            'urlList' => $urls,
        ], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
        if ($body === false) {
            return $this->fail('推送请求编码失败', 500);
        }

        [$status, $raw, $error] = $this->httpPostJson($settings['endpoint'], $body);
        if ($error !== '') {
            return $this->fail($error, 502);
        }
        // 200=已处理；202=首次提交，已收到待验证密钥
        if ($status !== 200 && $status !== 202) {
            $decoded = json_decode($raw, true);
            $message = is_array($decoded) ? trim((string) ($decoded['message'] ?? '')) : '';
            if ($message === '' && is_array($decoded) && is_array($decoded['error'] ?? null)) {
                $message = trim((string) ($decoded['error']['message'] ?? ''));
            }
            return $this->fail(
                'IndexNow 推送失败（HTTP ' . $status . '）' . ($message !== '' ? '：' . mb_substr($message, 0, 160) : ''),
                502
            );
        }

        $pushRecords = is_array($configs['indexnow_push'] ?? null) ? $configs['indexnow_push'] : [];
        $pushedAt = date('Y-m-d H:i:s');
        $results = [];
        foreach ($urls as $url) {
            $pushRecords[$url] = ['time' => $pushedAt];
            $results[] = [
                'url' => $url,
                'status' => 'success',
                'message' => $status === 202 ? '已接收，等待密钥验证' : '推送成功',
            ];
        }
        $this->setConfigValue('indexnow_push', $pushRecords);
        return $this->ok([
            'total' => count($urls),
            'success' => count($urls),
            'failed' => 0,
            'status' => $status,
            'results' => $results,
        ]);
    }

    /** 保存高德 Web 服务 Key：加密写入 bs_config.amap，明文不回传 */
    public function saveAmapKey()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $stored = is_array($configs['amap'] ?? null) ? $configs['amap'] : [];
        $cipher = (string) ($stored['key'] ?? '');
        // 留空 = 保持原密钥；勾选清除 = 删除；填入新值 = 覆盖（均不回传明文）
        if (($payload['clearKey'] ?? false) === true) {
            $cipher = '';
        } elseif (trim((string) ($payload['key'] ?? '')) !== '') {
            try {
                $cipher = $this->encryptSecret(trim((string) $payload['key']), self::SECRET_DOMAIN_AMAP);
            } catch (\Throwable $e) {
                return $this->fail($e->getMessage(), 500);
            }
        }

        // JSAPI Key / 安全密钥由浏览器明文加载，留空表示保持原值；仅传空串且不清除时不会误删。
        $jsapiKey = array_key_exists('jsapiKey', $payload)
            ? trim((string) $payload['jsapiKey'])
            : trim((string) ($stored['jsapiKey'] ?? ''));
        $securityJsCode = array_key_exists('securityJsCode', $payload)
            ? trim((string) $payload['securityJsCode'])
            : trim((string) ($stored['securityJsCode'] ?? ''));

        $this->setConfigValue('amap', [
            'key' => $cipher,
            'updatedAt' => $cipher !== '' ? date('Y-m-d H:i:s') : '',
            'jsapiKey' => $jsapiKey,
            'securityJsCode' => $securityJsCode,
        ]);
        return $this->ok(['amapSettings' => $this->amapSettingsView($this->configs())]);
    }

    /**
     * 保存支付配置：微信商户私钥/APIv3密钥与支付宝应用私钥加密入库，公钥与商户号明文。
     * 密钥字段留空 = 保持原值，clearXxx = true 表示清除；明文一律不回传。
     */
    public function savePaymentSettings()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $configs = $this->configs();
        $stored = is_array($configs['payment'] ?? null) ? $configs['payment'] : [];
        $wechatOld = is_array($stored['wechat'] ?? null) ? $stored['wechat'] : [];
        $alipayOld = is_array($stored['alipay'] ?? null) ? $stored['alipay'] : [];
        $wx = is_array($payload['wechat'] ?? null) ? $payload['wechat'] : [];
        $ali = is_array($payload['alipay'] ?? null) ? $payload['alipay'] : [];

        $plainToCipher = function (string $field, string $oldCipher, bool $clear) {
            if ($clear) {
                return '';
            }
            $plain = trim($field);
            if ($plain === '') {
                return $oldCipher;
            }
            try {
                return $this->encryptSecret($plain, self::SECRET_DOMAIN_PAYMENT);
            } catch (\Throwable $e) {
                throw new \RuntimeException($e->getMessage());
            }
        };

        try {
            $wxPrivate = $plainToCipher(
                trim((string) ($wx['privateKey'] ?? '')),
                (string) ($wechatOld['privateKey'] ?? ''),
                ($wx['clearPrivateKey'] ?? false) === true
            );
            $wxApiV3 = $plainToCipher(
                trim((string) ($wx['apiV3Key'] ?? '')),
                (string) ($wechatOld['apiV3Key'] ?? ''),
                ($wx['clearApiV3Key'] ?? false) === true
            );
            $aliPrivate = $plainToCipher(
                trim((string) ($ali['privateKey'] ?? '')),
                (string) ($alipayOld['privateKey'] ?? ''),
                ($ali['clearPrivateKey'] ?? false) === true
            );
        } catch (\Throwable $e) {
            return $this->fail($e->getMessage(), 500);
        }

        $now = date('Y-m-d H:i:s');
        $this->setConfigValue('payment', [
            'wechat' => [
                'enabled' => !empty($wx['enabled']),
                'mchid' => mb_substr(trim((string) ($wx['mchid'] ?? '')), 0, 64),
                'appid' => mb_substr(trim((string) ($wx['appid'] ?? '')), 0, 64),
                'serialNo' => mb_substr(trim((string) ($wx['serialNo'] ?? '')), 0, 128),
                'publicKeyId' => mb_substr(trim((string) ($wx['publicKeyId'] ?? '')), 0, 128),
                'publicKey' => trim((string) ($wx['publicKey'] ?? '')),
                'notifyUrl' => mb_substr(trim((string) ($wx['notifyUrl'] ?? '')), 0, 512),
                'privateKey' => $wxPrivate,
                'apiV3Key' => $wxApiV3,
                'updatedAt' => $now,
            ],
            'alipay' => [
                'enabled' => !empty($ali['enabled']),
                'appId' => mb_substr(trim((string) ($ali['appId'] ?? '')), 0, 64),
                'publicKey' => trim((string) ($ali['publicKey'] ?? '')),
                'notifyUrl' => mb_substr(trim((string) ($ali['notifyUrl'] ?? '')), 0, 512),
                'returnUrl' => mb_substr(trim((string) ($ali['returnUrl'] ?? '')), 0, 512),
                'privateKey' => $aliPrivate,
                'updatedAt' => $now,
            ],
        ]);
        return $this->ok(['paymentSettings' => $this->paymentSettingsView($this->configs())]);
    }

    /** 保存 sitemap 生成设置：写入 bs_config.baidu_sitemap，不新增数据表 */
    public function saveBaiduSitemap()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $stored = is_array($configs['baidu_sitemap'] ?? null) ? $configs['baidu_sitemap'] : [];
        $next = array_merge($stored, $this->normalizeSitemapConfig($payload, $stored));
        $this->setConfigValue('baidu_sitemap', $next);

        return $this->ok(['baiduSettings' => $this->baiduSettingsView($this->configs())]);
    }

    /** 动态 sitemap.xml：每次访问实时构建索引，无需 JWT */
    public function sitemapXml()
    {
        [$siteUrl, $config] = $this->sitemapRuntime();
        if ($siteUrl === '') {
            return response('Sitemap 不可用：请先在系统设置中填写站点地址', 503)
                ->contentType('text/plain');
        }
        $docs = $this->buildSitemapDocs($config, $siteUrl);

        return response($docs['sitemap.xml'], 200)->contentType('application/xml');
    }

    /** 动态子 sitemap：按类型与页码实时构建，无需 JWT */
    public function sitemapPart(string $type, string $page)
    {
        [$siteUrl, $config] = $this->sitemapRuntime();
        if ($siteUrl === '') {
            return response('Sitemap 不可用：请先在系统设置中填写站点地址', 503)
                ->contentType('text/plain');
        }
        $name = sprintf('sitemap-%s-%d.xml', $type, (int) $page);
        $docs = $this->buildSitemapDocs($config, $siteUrl);
        if (!isset($docs[$name])) {
            return response('Sitemap 分页不存在', 404)->contentType('text/plain');
        }

        return response($docs[$name], 200)->contentType('application/xml');
    }

    /** 读取站点地址与 sitemap 配置，供动态入口与静态生成共用 */
    private function sitemapRuntime(): array
    {
        $configs = $this->configs();
        $webConfig = is_array($configs['web_config'] ?? null) ? $configs['web_config'] : [];
        $siteUrl = rtrim(trim((string) ($webConfig['siteUrl'] ?? '')), '/');
        $stored = is_array($configs['baidu_sitemap'] ?? null) ? $configs['baidu_sitemap'] : [];

        return [$siteUrl, $this->normalizeSitemapConfig([], $stored)];
    }

    /** 生成全部 sitemap 文件到 public/，并回写生成结果 */
    public function generateBaiduSitemap()
    {
        if ($error = $this->authError()) {
            return $error;
        }

        [$siteUrl, $config] = $this->sitemapRuntime();
        if ($siteUrl === '') {
            return $this->fail('请先在系统设置中填写站点地址', 503);
        }

        $dir = root_path() . 'public';
        if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
            return $this->fail('public 目录不存在且无法创建', 500);
        }
        if (!is_writable($dir)) {
            return $this->fail('public 目录不可写，无法生成 sitemap', 500);
        }

        $docs = $this->buildSitemapDocs($config, $siteUrl);
        $count = 0;
        $size = 0;
        foreach ($docs as $name => $xml) {
            $path = $dir . DIRECTORY_SEPARATOR . $name;
            if (file_exists($path) && !is_writable($path)) {
                return $this->fail($name . ' 不可写，请检查文件权限', 500);
            }
            $bytes = file_put_contents($path, $xml, LOCK_EX);
            if ($bytes === false) {
                return $this->fail($name . ' 写入失败', 500);
            }
            $count += substr_count($xml, '<url>');
            $size += (int) $bytes;
        }
        // perPage 或内容变化后清理残留的旧分页文件
        foreach (glob($dir . DIRECTORY_SEPARATOR . 'sitemap-*.xml') ?: [] as $old) {
            if (!isset($docs[basename($old)])) {
                @unlink($old);
            }
        }

        $configs = $this->configs();
        $stored = is_array($configs['baidu_sitemap'] ?? null) ? $configs['baidu_sitemap'] : [];
        $this->setConfigValue('baidu_sitemap', array_merge($stored, $config, [
            'generatedAt' => date('Y-m-d H:i:s'),
            'count' => $count,
            'size' => $size,
        ]));

        return $this->ok([
            'baiduSettings' => $this->baiduSettingsView($this->configs()),
            'generated' => [
                'count' => $count,
                'size' => $size,
                'url' => $siteUrl . '/sitemap.xml',
            ],
        ]);
    }

    /** 构建 sitemap 文档集：索引（仅引用）+ 按类型分页的子 sitemap */
    private function buildSitemapDocs(array $config, string $siteUrl): array
    {
        $today = date('Y-m-d');
        $groups = ['tag' => [], 'cate' => [], 'article' => []];

        if ($config['includeTag']) {
            $groups['tag'][] = ['loc' => $siteUrl . '/tags', 'lastmod' => $today];
            foreach ($this->rows('tag') as $tag) {
                $groups['tag'][] = [
                    'loc' => $siteUrl . '/tag/' . rawurlencode((string) $tag['id']),
                    'lastmod' => $today,
                ];
            }
        }
        if ($config['includeCate']) {
            foreach ($this->rows('cate') as $cate) {
                $groups['cate'][] = [
                    'loc' => $siteUrl . '/cate/' . rawurlencode((string) $cate['id']),
                    'lastmod' => $today,
                ];
            }
        }
        // sitemap 文章：置顶优先，其余按发布时间正序（从旧到新）；不影响前台展示顺序
        $articles = $this->articleRows();
        usort($articles, static function (array $a, array $b): int {
            $topA = (int) ($a['isTop'] ?? 0);
            $topB = (int) ($b['isTop'] ?? 0);
            if ($topA !== $topB) {
                return $topB <=> $topA;
            }
            return strcmp((string) ($a['createTime'] ?? ''), (string) ($b['createTime'] ?? ''));
        });
        foreach ($articles as $article) {
            if (($article['status'] ?? '') !== 'published') {
                continue;
            }
            // lastmod 与排序依据（发布时间）保持一致
            $lastmod = (string) ($article['createTime'] ?? '');
            if ($lastmod === '') {
                $lastmod = (string) ($article['updateTime'] ?? '');
            }
            $groups['article'][] = [
                'loc' => $siteUrl . '/article/' . rawurlencode((string) $article['id']),
                'lastmod' => substr($lastmod, 0, 10),
            ];
        }

        $docs = [];
        $refs = [];
        foreach ($groups as $type => $entries) {
            foreach (array_chunk($entries, (int) $config['perPage']) as $i => $chunk) {
                $name = sprintf('sitemap-%s-%d.xml', $type, $i + 1);
                $docs[$name] = $this->buildSitemapUrlset($chunk);
                $refs[] = $siteUrl . '/' . $name;
            }
        }

        $home = [['loc' => $siteUrl . '/', 'lastmod' => $today]];
        if ($config['includePages']) {
            foreach (self::SITEMAP_PAGES as $page) {
                $home[] = ['loc' => $siteUrl . $page, 'lastmod' => $today];
            }
        }
        $docs['sitemap-home-1.xml'] = $this->buildSitemapUrlset($home);
        $refs[] = $siteUrl . '/sitemap-home-1.xml';
        $docs['sitemap.xml'] = $this->buildSitemapIndex($refs);

        return $docs;
    }

    /** 索引文件：只输出 <sitemap> 引用，符合 sitemaps.org 协议 */
    private function buildSitemapIndex(array $refs): string
    {
        $xml = '<?xml version="1.0" encoding="UTF-8"?>' . PHP_EOL;
        $xml .= '<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . PHP_EOL;
        foreach ($refs as $ref) {
            $xml .= '  <sitemap>' . PHP_EOL;
            $xml .= '    <loc>' . htmlspecialchars($ref, ENT_XML1 | ENT_QUOTES, 'UTF-8') . '</loc>' . PHP_EOL;
            $xml .= '  </sitemap>' . PHP_EOL;
        }
        $xml .= '</sitemapindex>' . PHP_EOL;

        return $xml;
    }

    /** 子 sitemap：urlset 只输出 loc 与 lastmod */
    private function buildSitemapUrlset(array $entries): string
    {
        $xml = '<?xml version="1.0" encoding="UTF-8"?>' . PHP_EOL;
        $xml .= '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">' . PHP_EOL;
        foreach ($entries as $entry) {
            $xml .= '  <url>' . PHP_EOL;
            $xml .= '    <loc>' . htmlspecialchars((string) $entry['loc'], ENT_XML1 | ENT_QUOTES, 'UTF-8') . '</loc>' . PHP_EOL;
            if ((string) ($entry['lastmod'] ?? '') !== '') {
                $xml .= '    <lastmod>' . htmlspecialchars((string) $entry['lastmod'], ENT_XML1, 'UTF-8') . '</lastmod>' . PHP_EOL;
            }
            $xml .= '  </url>' . PHP_EOL;
        }
        $xml .= '</urlset>' . PHP_EOL;

        return $xml;
    }

    /** 百度普通收录推送：逐篇请求官方接口，才能精确回写每篇文章的推送状态 */
    public function pushBaidu()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload) || !isset($payload['ids']) || !is_array($payload['ids'])) {
            return $this->fail('请求数据格式错误');
        }

        $ids = [];
        foreach ($payload['ids'] as $id) {
            $id = trim((string) $id);
            if ($id !== '' && !in_array($id, $ids, true)) {
                $ids[] = $id;
            }
        }
        if ($ids === []) {
            return $this->fail('请选择要推送的文章');
        }
        if (count($ids) > 50) {
            return $this->fail('单次最多推送 50 篇文章');
        }

        $configs = $this->configs();
        $settings = $this->baiduSettingsView($configs);
        $baidu = is_array($configs['baidu'] ?? null) ? $configs['baidu'] : [];
        if (!$settings['configured']) {
            return $this->fail('请先保存百度站长 Token', 503);
        }
        if ($settings['siteUrl'] === '') {
            return $this->fail('请先在系统设置中填写站点地址', 503);
        }
        $token = $this->decryptSecret((string) ($baidu['token'] ?? ''), self::SECRET_DOMAIN_BAIDU);

        $articleMap = array_column($this->baiduArticles($configs), null, 'id');
        $pushRecords = is_array($configs['baidu_push'] ?? null) ? $configs['baidu_push'] : [];
        $force = ($payload['force'] ?? false) === true;
        $site = $this->baiduPushSite($settings['siteUrl']);
        if ($site === '') {
            return $this->fail('系统设置中的站点地址无法解析出域名', 503);
        }
        // site 必须按百度平台展示值原样提交；urlencode 会把 https:// 编码成 https%3A%2F%2F，导致 site init fail
        $endpoint = 'http://data.zz.baidu.com/urls?site='
            . $site . '&token=' . rawurlencode($token);
        $results = [];
        $success = 0;
        $failed = 0;
        $skipped = 0;
        $remain = null;

        foreach ($ids as $id) {
            $article = $articleMap[$id] ?? null;
            if (!$article) {
                $skipped++;
                $results[] = ['id' => $id, 'status' => 'skipped', 'message' => '文章不存在或已删除'];
                continue;
            }
            if ($article['status'] !== 'published') {
                $skipped++;
                $results[] = ['id' => $id, 'title' => $article['title'], 'status' => 'skipped', 'message' => '仅已发布文章可推送'];
                continue;
            }
            if ($article['pushed'] && !$force) {
                $skipped++;
                $results[] = ['id' => $id, 'title' => $article['title'], 'status' => 'skipped', 'message' => '该文章已推送'];
                continue;
            }

            [$raw, $error] = $this->httpPostText($endpoint, (string) $article['url']);
            if ($error !== '') {
                $failed++;
                $results[] = ['id' => $id, 'title' => $article['title'], 'status' => 'failed', 'message' => $error];
                continue;
            }
            $decoded = json_decode($raw, true);
            if ((int) (is_array($decoded) ? ($decoded['success'] ?? 0) : 0) < 1) {
                $message = '';
                if (is_array($decoded)) {
                    $message = trim((string) ($decoded['message'] ?? ''));
                    if ($message === '' && is_array($decoded['error'] ?? null)) {
                        $message = trim((string) ($decoded['error']['message'] ?? ''));
                    }
                    if ($message === '' && is_string($decoded['error'] ?? null)) {
                        $message = trim((string) $decoded['error']);
                    }
                }
                $failed++;
                $results[] = [
                    'id' => $id,
                    'title' => $article['title'],
                    'status' => 'failed',
                    'message' => $message !== '' ? mb_substr($message, 0, 160) : '百度未接收该链接',
                ];
                continue;
            }

            $now = date('Y-m-d H:i:s');
            $pushRecords[$id] = ['url' => $article['url'], 'time' => $now];
            if (is_array($decoded) && isset($decoded['remain'])) {
                $remain = (int) $decoded['remain'];
            }
            $success++;
            $results[] = [
                'id' => $id,
                'title' => $article['title'],
                'status' => 'success',
                'message' => '推送成功',
                'pushedAt' => $now,
            ];
        }

        if ($success > 0) {
            $this->setConfigValue('baidu_push', $pushRecords);
        }

        return $this->ok([
            'total' => count($ids),
            'success' => $success,
            'failed' => $failed,
            'skipped' => $skipped,
            'remain' => $remain,
            'results' => $results,
            'articles' => $this->baiduArticles($this->configs()),
        ]);
    }

    /** 公开：查询当前访客对文章的点赞状态与最新计数 */
    public function articleLikeState(string $id)
    {
        $visitorId = trim((string) $this->request->get('visitorId', ''));
        if (!$this->validVisitorId($visitorId)) {
            return $this->fail('访客标识无效');
        }
        $row = $this->findArticleRow($id);
        if ($row === []) {
            return $this->fail('文章不存在', 404);
        }
        return $this->ok($this->articleLikeResult($id, $visitorId, $row));
    }

    /** 公开：点赞 / 取消点赞，同一访客幂等；状态写 bs_config，不新增表 */
    public function toggleArticleLike(string $id)
    {
        $row = $this->findArticleRow($id);
        if ($row === []) {
            return $this->fail('文章不存在', 404);
        }
        if (($row['status'] ?? '') !== 'published') {
            return $this->fail('仅已发布文章可点赞', 403);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $visitorId = trim((string) ($payload['visitorId'] ?? ''));
        $action = (string) ($payload['action'] ?? 'like');
        if (!$this->validVisitorId($visitorId)) {
            return $this->fail('访客标识无效');
        }
        if (!in_array($action, ['like', 'unlike'], true)) {
            return $this->fail('点赞操作无效');
        }

        $configs = $this->configs();
        $likes = is_array($configs['article_like'] ?? null) ? $configs['article_like'] : [];
        $visitors = is_array($likes[$id] ?? null) ? array_values($likes[$id]) : [];
        $liked = in_array($visitorId, $visitors, true);
        $likeCount = max(0, (int) ($row['like_count'] ?? 0));

        if ($action === 'like' && !$liked) {
            $visitors[] = $visitorId;
            $liked = true;
            $likeCount += 1;
        } elseif ($action === 'unlike' && $liked) {
            $visitors = array_values(array_filter($visitors, fn($item) => $item !== $visitorId));
            $liked = false;
            $likeCount = max(0, $likeCount - 1);
        }

        $likes[$id] = $visitors;
        $this->setConfigValue('article_like', $likes);
        Db::name('article')->where('id', $id)->update(['like_count' => $likeCount]);

        return $this->ok([
            'articleId' => $id,
            'liked' => $liked,
            'likeCount' => $likeCount,
        ]);
    }

    private function articleLikeResult(string $id, string $visitorId, ?array $row = null): array
    {
        $row = $row ?? $this->findArticleRow($id);
        $configs = $this->configs();
        $likes = is_array($configs['article_like'] ?? null) ? $configs['article_like'] : [];
        $visitors = is_array($likes[$id] ?? null) ? array_values($likes[$id]) : [];
        return [
            'articleId' => $id,
            'liked' => in_array($visitorId, $visitors, true),
            'likeCount' => max(0, (int) ($row['like_count'] ?? 0)),
        ];
    }

    /** 公开：记录访问并累加阅读数，同一访客对同一篇文章只计一次 */
    public function recordArticleView(string $id)
    {
        $row = $this->findArticleRow($id);
        if ($row === []) {
            return $this->fail('文章不存在', 404);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        $visitorId = trim((string) (is_array($payload) ? ($payload['visitorId'] ?? '') : ''));
        if (!$this->validVisitorId($visitorId)) {
            return $this->fail('访客标识无效');
        }

        $configs = $this->configs();
        $views = is_array($configs['article_view'] ?? null) ? $configs['article_view'] : [];
        $visitors = is_array($views[$id] ?? null) ? array_values($views[$id]) : [];
        $readCount = max(0, (int) ($row['read_count'] ?? 0));

        // 同一访客去重：首次访问才递增，刷新不重复计数
        if (!in_array($visitorId, $visitors, true)) {
            $visitors[] = $visitorId;
            $views[$id] = $visitors;
            $this->setConfigValue('article_view', $views);
            Db::name('article')->where('id', $id)->inc('read_count')->update();
            $readCount += 1;
        }

        return $this->ok([
            'articleId' => $id,
            'readCount' => $readCount,
        ]);
    }

    private function validVisitorId(string $visitorId): bool
    {
        return preg_match('/^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i', $visitorId) === 1;
    }

    /**
     * 保存文章 SEO：写入 bs_article.config，不新增列。
     * 前台 description 留空时回退 abstract，因此这里允许两个字段都为空。
     */
    public function saveArticleSeo(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $article = Db::name('article')->where('id', $id)->whereNull('delete_time')->find();
        if (!$article) {
            return $this->fail('文章不存在', 404);
        }

        $description = trim((string) ($payload['seoDescription'] ?? ''));
        $keywords = trim((string) ($payload['keywords'] ?? ''));
        if (mb_strlen($description) > 500) {
            return $this->fail('SEO 描述不能超过 500 字');
        }
        if (mb_strlen($keywords) > 255) {
            return $this->fail('关键词不能超过 255 字');
        }

        $decoded = json_decode((string) ($article['config'] ?? ''), true);
        $config = is_array($decoded) ? $decoded : [];
        $config['seoDescription'] = $description;
        $config['keywords'] = $keywords;

        Db::name('article')->where('id', $id)->update([
            'config' => json_encode($config, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ]);

        return $this->ok(['seoDescription' => $description, 'keywords' => $keywords]);
    }

    /** 新建文章：真实写入 bs_article 及分类 / 标签关联 */
    public function createArticle()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = $this->articlePayload();
        if ($payload === null) {
            return $this->fail('请求数据格式错误');
        }
        if ($payload['title'] === '') {
            return $this->fail('标题不能为空');
        }
        $cateId = $this->resolveCateId($payload['category']);
        if ($cateId === '') {
            return $this->fail('分类不存在或已隐藏');
        }
        $tagIds = $this->resolveTagIds($payload['tags']);
        $id = $this->uuid();
        $now = date('Y-m-d H:i:s');

        Db::transaction(function () use ($id, $payload, $cateId, $tagIds, $now) {
            Db::name('article')->insert([
                'id' => $id,
                'title' => $payload['title'],
                'abstract' => $payload['abstract'] !== '' ? $payload['abstract'] : $this->abstractFromContent($payload['content']),
                'content' => $payload['content'],
                'cover' => $payload['cover'],
                'author' => $payload['author'] !== '' ? $payload['author'] : 'Sam',
                'status' => $payload['status'],
                'type' => 'default',
                'is_top' => $payload['top'] ? 1 : 0,
                'is_encrypt' => 0,
                'password' => '',
                'read_count' => 0,
                'like_count' => 0,
                'share_count' => 0,
                'comment_count' => 0,
                'config' => $this->articleConfig($payload),
                'create_time' => $now,
                'update_time' => $now,
            ]);
            $this->syncArticleLinks($id, $cateId, $tagIds);
        });

        return $this->ok(['article' => $this->findAdminArticle($id)]);
    }

    /** 编辑文章：正文 / 状态 / 分类 / 标签 / SEO 全部落库 */
    public function updateArticle(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $row = $this->findArticleRow($id);
        if ($row === []) {
            return $this->fail('文章不存在', 404);
        }
        $payload = $this->articlePayload();
        if ($payload === null) {
            return $this->fail('请求数据格式错误');
        }
        if ($payload['title'] === '') {
            return $this->fail('标题不能为空');
        }
        $cateId = $this->resolveCateId($payload['category']);
        if ($cateId === '') {
            return $this->fail('分类不存在或已隐藏');
        }
        $tagIds = $this->resolveTagIds($payload['tags']);
        $oldCateId = (string) Db::name('article_cate')->where('article_id', $id)->value('cate_id');
        $oldTagIds = Db::name('article_tag')->where('article_id', $id)->column('tag_id');

        Db::transaction(function () use ($id, $row, $payload, $cateId, $tagIds, $oldCateId, $oldTagIds) {
            $decoded = json_decode((string) ($row['config'] ?? ''), true);
            Db::name('article')->where('id', $id)->update([
                'title' => $payload['title'],
                'abstract' => $payload['abstract'] !== '' ? $payload['abstract'] : $this->abstractFromContent($payload['content']),
                'content' => $payload['content'],
                'cover' => $payload['cover'],
                'status' => $payload['status'],
                'is_top' => $payload['top'] ? 1 : 0,
                'config' => $this->articleConfig($payload, is_array($decoded) ? $decoded : []),
                'update_time' => date('Y-m-d H:i:s'),
            ]);
            $this->syncArticleLinks($id, $cateId, $tagIds, $oldCateId, $oldTagIds);
        });

        return $this->ok(['article' => $this->findAdminArticle($id)]);
    }

    /** 删除文章：软删文章行并回收分类 / 标签计数 */
    public function deleteArticle(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if ($this->findArticleRow($id) === []) {
            return $this->fail('文章不存在', 404);
        }

        Db::transaction(function () use ($id) {
            Db::name('article')->where('id', $id)->update([
                'delete_time' => date('Y-m-d H:i:s'),
                'is_top' => 0,
            ]);
            $this->removeArticleLinks($id);
        });

        return $this->ok(['id' => $id]);
    }

    /** 列表页快速置顶 */
    public function setArticleTop(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if ($this->findArticleRow($id) === []) {
            return $this->fail('文章不存在', 404);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        $top = !empty($payload['top']);
        Db::name('article')->where('id', $id)->update(['is_top' => $top ? 1 : 0]);
        return $this->ok(['id' => $id, 'top' => $top]);
    }

    /** 后台展示用：只给是否配置与接口地址 / 模型，密钥永不下发 */
    private function aiSettingsView(array $configs): array
    {
        $ai = is_array($configs['ai'] ?? null) ? $configs['ai'] : [];
        return [
            // 密文存在但无法解密（例如更换 JWT_SECRET）时按未配置处理，避免界面误报 READY
            'configured' => $this->decryptSecret(trim((string) ($ai['apiKey'] ?? '')), self::SECRET_DOMAIN_AI) !== '',
            'baseUrl' => (string) ($ai['baseUrl'] ?? ''),
            'model' => (string) ($ai['model'] ?? ''),
            'protocol' => in_array((string) ($ai['protocol'] ?? ''), ['openai', 'openai-response', 'anthropic'], true)
                ? (string) $ai['protocol']
                : 'openai-response',
        ];
    }

    /** 读取并解密 AI 配置；解密失败按未配置处理 */
    private function aiConfig(): array
    {
        $configs = $this->configs();
        $ai = is_array($configs['ai'] ?? null) ? $configs['ai'] : [];
        return [
            'apiKey' => $this->decryptSecret((string) ($ai['apiKey'] ?? ''), self::SECRET_DOMAIN_AI),
            'baseUrl' => trim((string) ($ai['baseUrl'] ?? '')),
            'model' => trim((string) ($ai['model'] ?? '')),
            'protocol' => trim((string) ($ai['protocol'] ?? '')),
        ];
    }

    /** 百度站长配置：只返回是否配置与站点地址，Token 始终留在服务端 */
    private function baiduSettingsView(array $configs): array
    {
        $baidu = is_array($configs['baidu'] ?? null) ? $configs['baidu'] : [];
        $webConfig = is_array($configs['web_config'] ?? null) ? $configs['web_config'] : [];
        $siteUrl = rtrim(trim((string) ($webConfig['siteUrl'] ?? '')), '/');
        return [
            'configured' => $this->decryptSecret(trim((string) ($baidu['token'] ?? '')), self::SECRET_DOMAIN_BAIDU) !== '',
            'siteUrl' => $siteUrl,
            'updatedAt' => (string) ($baidu['updatedAt'] ?? ''),
            'sitemap' => $this->baiduSitemapView($configs, $siteUrl),
        ];
    }

    /** IndexNow 配置视图：密钥不回传明文，只给验证文件公钥地址 */
    private function indexnowSettingsView(array $configs): array
    {
        $indexnow = is_array($configs['indexnow'] ?? null) ? $configs['indexnow'] : [];
        $webConfig = is_array($configs['web_config'] ?? null) ? $configs['web_config'] : [];
        $siteUrl = rtrim(trim((string) ($webConfig['siteUrl'] ?? '')), '/');
        $keyFile = (string) ($indexnow['keyFile'] ?? '');
        return [
            'configured' => $this->decryptSecret(trim((string) ($indexnow['key'] ?? '')), self::SECRET_DOMAIN_INDEXNOW) !== '',
            'siteUrl' => $siteUrl,
            'keyFileUrl' => ($keyFile !== '' && $siteUrl !== '') ? $siteUrl . '/' . $keyFile : '',
            'endpoint' => 'https://api.indexnow.org/indexnow',
            'updatedAt' => (string) ($indexnow['updatedAt'] ?? ''),
        ];
    }

    /**
     * 高德配置：Web 服务密钥只回传是否已配置（服务端 IP 定位用，不回明文）。
     * JSAPI Key / 安全密钥必须明文交给浏览器加载地图，按管理端要求回显。
     */
    private function amapSettingsView(array $configs): array
    {
        $amap = is_array($configs['amap'] ?? null) ? $configs['amap'] : [];
        $configured = $this->decryptSecret((string) ($amap['key'] ?? ''), self::SECRET_DOMAIN_AMAP) !== ''
            || trim((string) env('AMAP_IP_KEY', '')) !== '';
        return [
            'configured' => $configured,
            'updatedAt' => (string) ($amap['updatedAt'] ?? ''),
            'jsapiKey' => trim((string) ($amap['jsapiKey'] ?? '')),
            'securityJsCode' => trim((string) ($amap['securityJsCode'] ?? '')),
        ];
    }

    /** 支付配置视图：只回传非敏感字段与是否已配置，密钥/私钥一律不回显 */
    private function paymentSettingsView(array $configs): array
    {
        $payment = is_array($configs['payment'] ?? null) ? $configs['payment'] : [];
        $wechat = is_array($payment['wechat'] ?? null) ? $payment['wechat'] : [];
        $alipay = is_array($payment['alipay'] ?? null) ? $payment['alipay'] : [];
        $hasWechatSecret = $this->decryptSecret((string) ($wechat['privateKey'] ?? ''), self::SECRET_DOMAIN_PAYMENT) !== ''
            && $this->decryptSecret((string) ($wechat['apiV3Key'] ?? ''), self::SECRET_DOMAIN_PAYMENT) !== '';
        $hasAlipaySecret = $this->decryptSecret((string) ($alipay['privateKey'] ?? ''), self::SECRET_DOMAIN_PAYMENT) !== '';
        // 与运行时 WechatPay::configured() 保持一致：serialNo、publicKey 也纳入状态判断，
        // 避免后台显示「已配置」但下单时判空失败
        $wechatFullyConfigured = $hasWechatSecret
            && trim((string) ($wechat['mchid'] ?? '')) !== ''
            && trim((string) ($wechat['appid'] ?? '')) !== ''
            && trim((string) ($wechat['serialNo'] ?? '')) !== ''
            && trim((string) ($wechat['publicKey'] ?? '')) !== '';
        return [
            'wechat' => [
                'enabled' => !empty($wechat['enabled']),
                'configured' => $wechatFullyConfigured,
                'mchid' => (string) ($wechat['mchid'] ?? ''),
                'appid' => (string) ($wechat['appid'] ?? ''),
                'serialNo' => (string) ($wechat['serialNo'] ?? ''),
                'publicKeyId' => (string) ($wechat['publicKeyId'] ?? ''),
                'publicKey' => (string) ($wechat['publicKey'] ?? ''),
                'privateKey' => $this->decryptSecret((string) ($wechat['privateKey'] ?? ''), self::SECRET_DOMAIN_PAYMENT),
                'apiV3Key' => $this->decryptSecret((string) ($wechat['apiV3Key'] ?? ''), self::SECRET_DOMAIN_PAYMENT),
                'notifyUrl' => (string) ($wechat['notifyUrl'] ?? ''),
                'updatedAt' => (string) ($wechat['updatedAt'] ?? ''),
            ],
            'alipay' => [
                'enabled' => !empty($alipay['enabled']),
                'configured' => $hasAlipaySecret && trim((string) ($alipay['appId'] ?? '')) !== '',
                'appId' => (string) ($alipay['appId'] ?? ''),
                'publicKey' => (string) ($alipay['publicKey'] ?? ''),
                'privateKey' => $this->decryptSecret((string) ($alipay['privateKey'] ?? ''), self::SECRET_DOMAIN_PAYMENT),
                'notifyUrl' => (string) ($alipay['notifyUrl'] ?? ''),
                'returnUrl' => (string) ($alipay['returnUrl'] ?? ''),
                'updatedAt' => (string) ($alipay['updatedAt'] ?? ''),
            ],
        ];
    }

    /**
     * 公开的支付通道状态：只暴露是否已启用且配置完整，绝不返回商户号、密钥等敏感信息。
     * 前台收银台据此只展示真正可用的通道，避免让用户选了不可用的方式。
     */
    private function publicPaymentChannels(array $configs): array
    {
        $view = $this->paymentSettingsView($configs);
        return [
            'wechat' => !empty($view['wechat']['enabled']) && !empty($view['wechat']['configured']),
            'alipay' => !empty($view['alipay']['enabled']) && !empty($view['alipay']['configured']),
        ];
    }

    /** 运行时读取支付配置并解密密钥；未配置的字段为空字符串 */
    private function paymentConfig(): array
    {
        $configs = $this->configs();
        $payment = is_array($configs['payment'] ?? null) ? $configs['payment'] : [];
        $wechat = is_array($payment['wechat'] ?? null) ? $payment['wechat'] : [];
        $alipay = is_array($payment['alipay'] ?? null) ? $payment['alipay'] : [];
        $decrypt = fn(string $field): string => $this->decryptSecret((string) ($field), self::SECRET_DOMAIN_PAYMENT);
        return [
            'wechat' => [
                'enabled' => !empty($wechat['enabled']),
                'mchid' => trim((string) ($wechat['mchid'] ?? '')),
                'appid' => trim((string) ($wechat['appid'] ?? '')),
                'serialNo' => trim((string) ($wechat['serialNo'] ?? '')),
                'privateKey' => $decrypt((string) ($wechat['privateKey'] ?? '')),
                'apiV3Key' => $decrypt((string) ($wechat['apiV3Key'] ?? '')),
                'publicKey' => trim((string) ($wechat['publicKey'] ?? '')),
                'publicKeyId' => trim((string) ($wechat['publicKeyId'] ?? '')),
                'notifyUrl' => trim((string) ($wechat['notifyUrl'] ?? '')),
            ],
            'alipay' => [
                'enabled' => !empty($alipay['enabled']),
                'appId' => trim((string) ($alipay['appId'] ?? '')),
                'privateKey' => $decrypt((string) ($alipay['privateKey'] ?? '')),
                'publicKey' => trim((string) ($alipay['publicKey'] ?? '')),
                'notifyUrl' => trim((string) ($alipay['notifyUrl'] ?? '')),
                'returnUrl' => trim((string) ($alipay['returnUrl'] ?? '')),
            ],
        ];
    }

    /** sitemap 配置与生成结果：动态入口由路由提供，站点地址配置后即可访问 */
    private function baiduSitemapView(array $configs, string $siteUrl): array
    {
        $stored = is_array($configs['baidu_sitemap'] ?? null) ? $configs['baidu_sitemap'] : [];
        $config = $this->normalizeSitemapConfig([], $stored);
        return array_merge($config, [
            'generatedAt' => (string) ($stored['generatedAt'] ?? ''),
            'url' => $siteUrl !== '' ? $siteUrl . '/sitemap.xml' : '',
            'count' => (int) ($stored['count'] ?? 0),
            'size' => (int) ($stored['size'] ?? 0),
        ]);
    }

    /** sitemap 表单归一化：缺省值只在首次保存时写入，后续沿用已存配置 */
    private function normalizeSitemapConfig(array $payload, array $stored = []): array
    {
        $rawPerPage = $payload['perPage'] ?? ($stored['perPage'] ?? 1000);
        $perPage = (int) $rawPerPage;
        if ($perPage < 1) {
            $perPage = 1000;
        }
        $perPage = min(50000, $perPage);

        return [
            'perPage' => $perPage,
            'includeCate' => ($payload['includeCate'] ?? ($stored['includeCate'] ?? true)) === true,
            'includeTag' => ($payload['includeTag'] ?? ($stored['includeTag'] ?? false)) === true,
            'includePages' => ($payload['includePages'] ?? ($stored['includePages'] ?? true)) === true,
        ];
    }

    /** 百度推送清单：已推送状态来自 bs_config.baidu_push */
    private function baiduArticles(array $configs): array
    {
        return $this->pushArticles($configs, 'baidu_push', true);
    }

    /**
     * 推送清单：站点地址来自系统设置。
     * 百度按文章 ID 记状态，IndexNow 按实际推送链接记状态（允许推送非文章链接）。
     */
    private function pushArticles(array $configs, string $pushKey, bool $byId = false): array
    {
        $webConfig = is_array($configs['web_config'] ?? null) ? $configs['web_config'] : [];
        $siteUrl = rtrim(trim((string) ($webConfig['siteUrl'] ?? '')), '/');
        $pushed = is_array($configs[$pushKey] ?? null) ? $configs[$pushKey] : [];
        return array_map(
            fn(array $article) => $this->pushArticleItem($article, $siteUrl, $pushed, $byId),
            $this->articleRows()
        );
    }

    /** 装饰后的文章行 → 推送清单单项，全量与分页共用 */
    private function pushArticleItem(array $article, string $siteUrl, array $pushed, bool $byId): array
    {
        $id = (string) $article['id'];
        $url = $siteUrl !== '' ? $siteUrl . '/article/' . rawurlencode($id) : '';
        $recordKey = $byId ? $id : $url;
        $record = is_array($pushed[$recordKey] ?? null) ? $pushed[$recordKey] : [];
        return [
            'id' => $id,
            'title' => (string) ($article['title'] ?? ''),
            'url' => $url,
            'date' => substr((string) ($article['createTime'] ?? ''), 0, 10),
            'status' => (string) ($article['status'] ?? ''),
            'pushed' => $recordKey !== '' && isset($pushed[$recordKey]),
            'pushedAt' => (string) ($record['time'] ?? ''),
        ];
    }

    /** 加密密钥从服务端 JWT_SECRET 派生（域分离），不落库、不下发 */
    private function secretEncryptionKey(string $domain): string
    {
        $secret = trim((string) env('JWT_SECRET', ''));
        return $secret === '' ? '' : hash_hmac('sha256', $domain, $secret, true);
    }

    /** AES-256-GCM：base64(12 字节 IV + 16 字节 TAG + 密文) */
    private function encryptSecret(string $plain, string $domain): string
    {
        $key = $this->secretEncryptionKey($domain);
        if ($key === '' || !function_exists('openssl_encrypt')) {
            throw new \RuntimeException('服务端缺少加密环境（JWT_SECRET / openssl），无法保存密钥');
        }
        $iv = random_bytes(12);
        $tag = '';
        $cipher = openssl_encrypt($plain, 'aes-256-gcm', $key, OPENSSL_RAW_DATA, $iv, $tag);
        if ($cipher === false || strlen($tag) !== 16) {
            throw new \RuntimeException('密钥加密失败');
        }
        return base64_encode($iv . $tag . $cipher);
    }

    private function decryptSecret(string $payload, string $domain): string
    {
        $key = $this->secretEncryptionKey($domain);
        if ($key === '' || $payload === '' || !function_exists('openssl_decrypt')) {
            return '';
        }
        $binary = base64_decode($payload, true);
        if ($binary === false || strlen($binary) < 29) {
            return '';
        }
        $plain = openssl_decrypt(
            substr($binary, 28),
            'aes-256-gcm',
            $key,
            OPENSSL_RAW_DATA,
            substr($binary, 0, 12),
            substr($binary, 12, 16)
        );
        return $plain === false ? '' : $plain;
    }

    /** 按百度平台展示值保留协议 + 域名，去掉路径；site 参数不能 urlencode */
    private function baiduPushSite(string $siteUrl): string
    {
        $value = trim($siteUrl);
        if ($value === '') {
            return '';
        }
        $parts = parse_url($value);
        if (is_array($parts) && isset($parts['host'])) {
            $scheme = isset($parts['scheme']) ? strtolower((string) $parts['scheme']) . '://' : '';
            return $scheme . strtolower((string) $parts['host']);
        }
        // 兼容后台只填 www.example.com 这类不带协议的写法
        $value = (string) preg_replace('#^[a-z][a-z0-9+.-]*://#i', '', $value);
        $value = preg_split('/[?#\/]/', $value, 2)[0] ?? '';
        return strtolower(trim($value));
    }

    /** 通用 HTTP GET，返回响应体；失败返回空串（超时 8s，不影响主流程） */
    private function httpGet(string $url): string
    {
        if (function_exists('curl_init')) {
            $ch = curl_init($url);
            curl_setopt_array($ch, [
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_CONNECTTIMEOUT => 3,
                CURLOPT_TIMEOUT => 8,
            ]);
            $raw = curl_exec($ch);
            $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
            curl_close($ch);
            if ($raw === false || $status >= 400) {
                return '';
            }
            return (string) $raw;
        }
        $context = stream_context_create([
            'http' => ['method' => 'GET', 'timeout' => 8, 'ignore_errors' => true],
        ]);
        $raw = @file_get_contents($url, false, $context);
        return $raw === false ? '' : (string) $raw;
    }

    /**
     * 高德 IP 定位：/v3/ip 不返回坐标点，只给城市矩形 rectangle（左下经度,左下纬度;右上经度,右上纬度），
     * 取矩形中心作为城市级经纬度（GCJ-02）。未配置 key / 解析失败返回空数组，由调用方跳过写库。
     * 按 IP 缓存 30 天，避免同一 IP 每次注册都打高德接口。
     */
    private function locateIp(string $ip): array
    {
        $tag = '[GEO] ip=' . $ip;
        Log::info($tag . ' | 收到定位请求');
        $key = $this->amapKey();
        if ($key === '') {
            Log::warning($tag . ' | 终止：高德 Key 未配置（bs_config.amap 与 .env 均为空）');
            return [];
        }
        if (filter_var($ip, FILTER_VALIDATE_IP) === false) {
            Log::warning($tag . ' | 终止：非法 IP（内网/回环地址无法通过高德定位）');
            return [];
        }
        $cacheKey = 'visitor:geo:' . md5($ip);
        $cached = Cache::get($cacheKey);
        if (is_array($cached)) {
            Log::info($tag . ' | 命中缓存：' . ($cached === [] ? '空结果（上次解析失败，30 天内不再请求）' : 'lng=' . ($cached['longitude'] ?? '?') . ',lat=' . ($cached['latitude'] ?? '?')));
            return $cached;
        }

        $url = 'https://restapi.amap.com/v3/ip?output=json&ip=' . rawurlencode($ip) . '&key=' . rawurlencode($key);
        Log::info($tag . ' | 请求高德接口');
        $raw = $this->httpGet($url);
        if ($raw === '') {
            Log::warning($tag . ' | 高德返回空响应（网络超时 / HTTP 错误）');
        }
        $geo = [];
        if ($raw !== '') {
            $json = json_decode($raw, true);
            if (!is_array($json)) {
                Log::warning($tag . ' | 高德响应非 JSON：' . mb_substr($raw, 0, 200));
            } elseif (($json['status'] ?? '') !== '1') {
                Log::warning($tag . ' | 高德业务失败：info=' . ($json['info'] ?? '?') . ' infocode=' . ($json['infocode'] ?? '?'));
            } else {
                $rect = trim((string) ($json['rectangle'] ?? ''));
                Log::info($tag . ' | 高德成功：province=' . ($json['province'] ?? '?') . ' city=' . ($json['city'] ?? '?') . ' rectangle=' . $rect);
                $points = explode(';', $rect);
                if (count($points) !== 2) {
                    Log::warning($tag . ' | rectangle 格式异常：' . $rect);
                } else {
                    $left = explode(',', $points[0]);
                    $right = explode(',', $points[1]);
                    if (count($left) !== 2 || count($right) !== 2
                        || !is_numeric($left[0]) || !is_numeric($left[1])
                        || !is_numeric($right[0]) || !is_numeric($right[1])) {
                        Log::warning($tag . ' | rectangle 坐标异常：' . $rect);
                    } else {
                        $lng = round(((float) $left[0] + (float) $right[0]) / 2, 6);
                        $lat = round(((float) $left[1] + (float) $right[1]) / 2, 6);
                        if ($lng < -180 || $lng > 180 || $lat < -90 || $lat > 90) {
                            Log::warning($tag . ' | 坐标越界：lng=' . $lng . ',lat=' . $lat);
                        } else {
                            $geo = ['longitude' => $lng, 'latitude' => $lat];
                            Log::info($tag . ' | 解析成功：lng=' . $lng . ',lat=' . $lat);
                        }
                    }
                }
            }
        }
        if ($geo === []) {
            Log::warning($tag . ' | 最终无坐标，将空结果写入缓存 30 天');
        }
        Cache::set($cacheKey, $geo, 2592000);
        return $geo;
    }

    /** 通用 HTTP POST JSON，返回 [状态码, 响应体, 错误] */
    private function httpPostJson(string $url, string $body): array
    {
        if (function_exists('curl_init')) {
            $ch = curl_init($url);
            curl_setopt_array($ch, [
                CURLOPT_POST => true,
                CURLOPT_POSTFIELDS => $body,
                CURLOPT_HTTPHEADER => ['Content-Type: application/json; charset=utf-8'],
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_CONNECTTIMEOUT => 5,
                CURLOPT_TIMEOUT => 12,
            ]);
            $raw = curl_exec($ch);
            $error = curl_error($ch);
            $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
            curl_close($ch);
            if ($raw === false) {
                return [$status, '', $error !== '' ? mb_substr($error, 0, 160) : '无法连接 IndexNow 服务'];
            }
            return [$status, (string) $raw, ''];
        }

        $context = stream_context_create([
            'http' => [
                'method' => 'POST',
                'header' => "Content-Type: application/json; charset=utf-8\r\n",
                'content' => $body,
                'timeout' => 12,
                'ignore_errors' => true,
            ],
        ]);
        $raw = @file_get_contents($url, false, $context);
        $status = 0;
        if (isset($http_response_header) && is_array($http_response_header)) {
            $first = (string) ($http_response_header[0] ?? '');
            if (preg_match('/\s(\d{3})\s/', $first, $matches) === 1) {
                $status = (int) $matches[1];
            }
        }
        if ($raw === false) {
            return [$status, '', '无法连接 IndexNow 服务'];
        }
        return [$status, (string) $raw, ''];
    }

    /** 百度推送接口只接收纯文本 URL，每行一条 */
    private function httpPostText(string $url, string $body): array
    {
        if (function_exists('curl_init')) {
            $ch = curl_init($url);
            curl_setopt_array($ch, [
                CURLOPT_POST => true,
                CURLOPT_POSTFIELDS => $body,
                CURLOPT_HTTPHEADER => ['Content-Type: text/plain; charset=utf-8'],
                CURLOPT_RETURNTRANSFER => true,
                CURLOPT_CONNECTTIMEOUT => 5,
                CURLOPT_TIMEOUT => 12,
            ]);
            $raw = curl_exec($ch);
            $error = curl_error($ch);
            $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
            curl_close($ch);
            if ($raw === false) {
                return ['', $error !== '' ? mb_substr($error, 0, 160) : '无法连接百度推送服务'];
            }
            if ($status >= 400) {
                return ['', $this->baiduHttpError($status, (string) $raw)];
            }
            return [(string) $raw, ''];
        }

        $context = stream_context_create([
            'http' => [
                'method' => 'POST',
                'header' => "Content-Type: text/plain; charset=utf-8\r\n",
                'content' => $body,
                'timeout' => 12,
                'ignore_errors' => true,
            ],
        ]);
        $raw = @file_get_contents($url, false, $context);
        if ($raw === false) {
            return ['', '无法连接百度推送服务'];
        }
        $status = 0;
        if (isset($http_response_header) && is_array($http_response_header)) {
            $first = (string) ($http_response_header[0] ?? '');
            if (preg_match('/\s(\d{3})\s/', $first, $matches) === 1) {
                $status = (int) $matches[1];
            }
        }
        if ($status >= 400) {
            return ['', $this->baiduHttpError($status, (string) $raw)];
        }
        return [(string) $raw, ''];
    }

    /** 百度 4xx/5xx 的响应体含具体错误，展示出来便于定位 site / token / 配额问题 */
    private function baiduHttpError(int $status, string $raw): string
    {
        $decoded = json_decode(trim($raw), true);
        $message = '';
        if (is_array($decoded)) {
            $message = trim((string) ($decoded['message'] ?? ''));
            if ($message === '' && isset($decoded['error'])) {
                $error = $decoded['error'];
                $message = is_array($error)
                    ? trim((string) ($error['message'] ?? ''))
                    : trim((string) $error);
            }
        } elseif (trim($raw) !== '') {
            $message = trim((string) (preg_replace('/\s+/', ' ', strip_tags($raw)) ?? ''));
        }
        if ($message === '') {
            return '百度推送接口返回 HTTP ' . $status;
        }
        return '百度推送失败（HTTP ' . $status . '）：' . mb_substr($message, 0, 160);
    }

    public function saveSettings()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload) || !isset($payload['groups']) || !is_array($payload['groups'])) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $theme = $configs['theme'] ?? [];
        $interaction = $configs['interaction'] ?? [];
        $webConfig = $configs['web_config'] ?? [];
        $watermark = $this->watermarkConfig($configs);
        $allowed = ['display', 'interaction', 'watermark'];

        foreach ($payload['groups'] as $group) {
            $key = is_array($group) ? ($group['key'] ?? '') : '';
            if (!in_array($key, $allowed, true)) {
                continue;
            }
            $items = is_array($group) ? ($group['items'] ?? []) : [];
            if (!is_array($items)) {
                continue;
            }

            if ($key === 'display') {
                foreach ($items as $item) {
                    $itemKey = is_array($item) ? ($item['key'] ?? '') : '';
                    $value = is_array($item) ? ($item['value'] ?? null) : null;
                    if ($itemKey === 'dark' || $itemKey === 'fullImage' || $itemKey === 'themeTransition') {
                        $theme[$itemKey === 'themeTransition' ? 'transition' : $itemKey] = (bool) $value;
                    } elseif ($itemKey === 'pageSize') {
                        $theme['pageSize'] = max(1, min(20, (int) $value));
                    } elseif ($itemKey === 'mobilePageSize') {
                        $theme['mobilePageSize'] = max(1, min(20, (int) $value));
                    } elseif ($itemKey === 'listPageSize') {
                        $theme['listPageSize'] = max(1, min(50, (int) $value));
                    }
                }
            } elseif ($key === 'interaction') {
                $next = [];
                foreach ($items as $item) {
                    if (!is_array($item) || !isset($item['key'])) {
                        continue;
                    }
                    $next[] = [
                        'key' => (string) $item['key'],
                        'label' => (string) ($item['label'] ?? ''),
                        'type' => (string) ($item['type'] ?? 'switch'),
                        'value' => $item['value'] ?? false,
                    ];
                }
                $interaction = $next;
            } elseif ($key === 'watermark') {
                foreach ($items as $item) {
                    if (!is_array($item) || !isset($item['key'])) {
                        continue;
                    }
                    $value = $item['value'] ?? null;
                    switch ($item['key']) {
                        case 'enabled':
                            $watermark['enabled'] = (bool) $value;
                            break;
                        case 'text':
                            $watermark['text'] = mb_substr(trim((string) $value), 0, 60);
                            break;
                        case 'mode':
                            $watermark['mode'] = in_array($value, ['tile', 'single'], true) ? $value : 'tile';
                            break;
                        case 'position':
                            $watermark['position'] = in_array(
                                $value,
                                ['top-left', 'top-right', 'center', 'bottom-left', 'bottom-right'],
                                true
                            ) ? $value : 'bottom-right';
                            break;
                        case 'fontSize':
                            $watermark['fontSize'] = max(10, min(72, (int) $value));
                            break;
                        case 'opacity':
                            $watermark['opacity'] = max(5, min(80, (int) $value));
                            break;
                        case 'color':
                            $watermark['color'] = preg_match('/^#[0-9a-f]{6}$/i', (string) $value)
                                ? strtolower((string) $value) : '#ffffff';
                            break;
                        case 'type':
                            $watermark['type'] = in_array($value, ['text', 'image'], true) ? $value : 'text';
                            break;
                        case 'image':
                            $watermark['image'] = $this->normalizeWatermarkImage($value);
                            break;
                        case 'imageWidth':
                            $watermark['imageWidth'] = max(16, min(600, (int) $value));
                            break;
                    }
                }
            }
        }

        $json = fn($value) => json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        foreach ([
            'theme' => $theme,
            'interaction' => $interaction,
            'web_config' => $webConfig,
            'watermark' => $watermark,
        ] as $name => $value) {
            $row = Db::name('config')->where('name', $name)->find();
            if ($row) {
                Db::name('config')->where('name', $name)->update(['value' => $json($value)]);
            } else {
                Db::name('config')->insert([
                    'id' => $this->uuid(),
                    'name' => $name,
                    'value' => $json($value),
                ]);
            }
        }

        return $this->ok([
            'groups' => $this->adminSettings([
                'theme' => $theme,
                'interaction' => $interaction,
                'web_config' => $webConfig,
                'watermark' => $watermark,
            ]),
            'webConfig' => $webConfig,
        ]);
    }

    /**
     * 访客提交评论：公开接口，按「评论先审后发」决定初始状态，命中垃圾规则时直接标 spam。
     * 返回 status 供前端提示；待审核内容不会出现在前台列表。
     */
    public function submitComment()
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $nickname = trim((string) ($payload['nickname'] ?? ''));
        $content = trim((string) ($payload['content'] ?? ''));
        $articleId = (string) ($payload['articleId'] ?? '');
        if ($nickname === '' || $content === '') {
            return $this->fail('昵称与内容不能为空');
        }
        if (mb_strlen($nickname) > 64 || mb_strlen($content) > 2000) {
            return $this->fail('昵称或内容超出长度限制');
        }
        if ($articleId === '') {
            return $this->fail('文章标识缺失');
        }
        // 验证码错误返回 400，避免前端误判后台身份失效跳登录页
        if (!$this->checkCaptcha((string) ($payload['captchaId'] ?? ''), (string) ($payload['captcha'] ?? ''))) {
            return $this->fail('验证码错误或已过期');
        }
        if ($error = $this->visitorGuard('comment')) {
            return $error;
        }

        $status = $this->initialStatus('commentReview', $content);
        $id = $this->uuid();
        // 头像优先取访客档案，保证与访客预览一致；无访客档案时回退前端值
        $avatar = $this->visitorAvatar((string) ($payload['avatar'] ?? ''));
        Db::name('comment')->insert([
            'id' => $id,
            'article_id' => $articleId,
            'parent_id' => (string) ($payload['parentId'] ?? '') ?: null,
            'nickname' => mb_substr($nickname, 0, 64),
            'avatar' => $avatar,
            'email' => mb_substr((string) ($payload['email'] ?? ''), 0, 128),
            'site' => mb_substr((string) ($payload['site'] ?? ''), 0, 255),
            'address' => $this->clientIp(),
            'content' => $content,
            'status' => $status,
            'create_time' => date('Y-m-d H:i:s'),
        ]);
        return $this->ok(['id' => $id, 'status' => $status]);
    }

    /** 访客提交留言：按「留言先审后发」决定初始状态 */
    public function submitWall()
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $name = trim((string) ($payload['name'] ?? ''));
        $content = trim((string) ($payload['content'] ?? ''));
        if ($name === '' || $content === '') {
            return $this->fail('昵称与内容不能为空');
        }
        if (mb_strlen($name) > 64 || mb_strlen($content) > 500) {
            return $this->fail('昵称或内容超出长度限制');
        }
        // 验证码错误返回 400，不能返回 401，否则前端会误判为后台身份失效跳登录页
        if (!$this->checkCaptcha((string) ($payload['captchaId'] ?? ''), (string) ($payload['captcha'] ?? ''))) {
            return $this->fail('验证码错误或已过期');
        }
        if ($error = $this->visitorGuard('wall')) {
            return $error;
        }

        $status = $this->initialStatus('messageReview', $content);
        $id = $this->uuid();
        // 头像优先取访客档案，保证与访客预览一致；无访客档案时回退前端值
        $avatar = $this->visitorAvatar((string) ($payload['avatar'] ?? ''));
        Db::name('wall')->insert([
            'id' => $id,
            'name' => mb_substr($name, 0, 64),
            'content' => $content,
            'avatar' => $avatar,
            'site' => mb_substr((string) ($payload['site'] ?? ''), 0, 255),
            'address' => $this->clientIp(),
            'status' => $status,
            'create_time' => date('Y-m-d H:i:s'),
        ]);
        return $this->ok(['id' => $id, 'status' => $status]);
    }

    /** 访客申请友链：按「友链先审后发」决定初始状态 */
    public function submitLink()
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $name = trim((string) ($payload['name'] ?? ''));
        $url = trim((string) ($payload['url'] ?? ''));
        if ($name === '' || $url === '') {
            return $this->fail('站点名称与地址不能为空');
        }
        if (!filter_var($url, FILTER_VALIDATE_URL) || !preg_match('/^https?:\/\//i', $url)) {
            return $this->fail('站点地址需以 http(s):// 开头');
        }
        if (mb_strlen($name) > 128 || mb_strlen($url) > 255) {
            return $this->fail('站点名称或地址超出长度限制');
        }
        $description = mb_substr(trim((string) ($payload['description'] ?? '')), 0, 500);
        if ($error = $this->visitorGuard('link')) {
            return $error;
        }

        $status = $this->initialStatus('linkReview', $name . ' ' . $description);
        $id = $this->uuid();
        Db::name('link')->insert([
            'id' => $id,
            'name' => mb_substr($name, 0, 128),
            'url' => $url,
            'avatar' => mb_substr((string) ($payload['avatar'] ?? ''), 0, 255),
            'description' => $description,
            'email' => mb_substr((string) ($payload['email'] ?? ''), 0, 128),
            'sort' => 0,
            'status' => $status,
            'create_time' => date('Y-m-d H:i:s'),
        ]);
        return $this->ok(['id' => $id, 'status' => $status]);
    }

    /**
     * 访客赞助下单：确认赞助信息后先创建支付订单，支付成功后由回调落赞助名单。
     * 网站名称/地址暂存到 bs_config.sponsor_pending[orderNo]，等支付成功再写入赞助记录。
     * 姓名/头像从访客档案取，金额由档位决定。
     */
    public function createSponsorOrder()
    {
        $visitor = $this->visitorFromToken();
        if ($visitor === []) {
            return $this->fail('请先登记访客身份', 403);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $siteName = trim((string) ($payload['siteName'] ?? ''));
        $url = trim((string) ($payload['url'] ?? ''));
        $tierId = trim((string) ($payload['tierId'] ?? ''));
        $channel = trim((string) ($payload['channel'] ?? ''));
        $device = trim((string) ($payload['device'] ?? 'pc'));
        if ($siteName === '' || $url === '') {
            return $this->fail('网站名称与网站地址不能为空');
        }
        if (!filter_var($url, FILTER_VALIDATE_URL) || !preg_match('/^https?:\/\//i', $url)) {
            return $this->fail('网站地址需以 http(s):// 开头');
        }
        if (mb_strlen($siteName) > 64 || mb_strlen($url) > 255) {
            return $this->fail('网站名称或地址超出长度限制');
        }
        if (!in_array($channel, ['wechat', 'alipay'], true)) {
            return $this->fail('不支持的支付方式');
        }
        $tier = $this->sponsorTier($tierId);
        if ($tier === []) {
            return $this->fail('赞助档位不存在', 404);
        }
        $amountYuan = (float) ($tier['amount'] ?? 0);
        // 兼容历史档位：只填了金额文案（price）未填数值时，从文案中提取第一个数字
        if ($amountYuan <= 0 && preg_match('/\d+(?:\.\d+)?/', (string) ($tier['price'] ?? ''), $matches) === 1) {
            $amountYuan = (float) $matches[0];
        }
        $amountCent = (int) round($amountYuan * 100);
        if ($amountCent <= 0) {
            return $this->fail('该档位未设置有效的赞助金额');
        }

        $payConfig = $this->paymentConfig();
        $cfg = $payConfig[$channel];
        if (empty($cfg['enabled'])) {
            return $this->fail(($channel === 'wechat' ? '微信支付' : '支付宝') . '暂未开放');
        }
        if ($error = $this->visitorGuard('sponsor')) {
            return $error;
        }

        $visitorId = (string) $visitor['id'];
        $orderNo = $this->paymentOrderNo();
        $orderId = $this->uuid();
        $description = mb_substr('赞助支持-' . (string) ($tier['name'] ?? 'BitSpark'), 0, 100);
        Db::name('payment_order')->insert([
            'id' => $orderId,
            'order_no' => $orderNo,
            'article_id' => '',
            'resource_key' => 'sponsor:' . $tierId,
            'visitor_id' => $visitorId,
            'amount_cent' => $amountCent,
            'channel' => $channel,
            'status' => 'pending',
            'expire_time' => date('Y-m-d H:i:s', time() + 1800),
            'create_time' => date('Y-m-d H:i:s'),
            'update_time' => date('Y-m-d H:i:s'),
        ]);

        $configs = $this->configs();
        $pending = is_array($configs['sponsor_pending'] ?? null) ? $configs['sponsor_pending'] : [];
        $pending[$orderNo] = [
            'siteName' => mb_substr($siteName, 0, 64),
            'url' => $url,
            'tierId' => $tierId,
            'tierName' => mb_substr((string) ($tier['name'] ?? ''), 0, 64),
            'amount' => $amountCent / 100,
            'nickname' => mb_substr((string) ($visitor['nickname'] ?? ''), 0, 500),
            'avatar' => $this->visitorAvatar(''),
            'visitorId' => $visitorId,
        ];
        // 只保留最近 30 条待支付记录，避免配置无限增长
        if (count($pending) > 30) {
            $pending = array_slice($pending, -30, null, true);
        }
        $this->setConfigValue('sponsor_pending', $pending);

        return $this->dispatchPaymentOrder($orderId, $orderNo, $amountCent, $description, $channel, $device, $cfg);
    }

    /** 按 ID 取赞助档位；未找到返回空数组，金额由服务端档位数据决定，不接受前端传值 */
    private function sponsorTier(string $id): array
    {
        if ($id === '') {
            return [];
        }
        $row = Db::name('sponsor_tier')->where('id', $id)->whereNull('delete_time')->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : [];
    }

    /** 保存网站设置：站点信息 / SEO / 页脚信息 / ICP 与公安备案号，统一写入 web_config */
    public function saveSite()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $configs = $this->configs();
        $current = $configs['web_config'] ?? [];
        $result = [];

        // 建站时间：写入 bs_config.site_start_date（前台运行时间的唯一数据源），精确到分钟
        $foundedAt = null;
        if (array_key_exists('siteStartDate', $payload)) {
            $value = str_replace(' ', 'T', trim((string) $payload['siteStartDate']));
            if ($value === '') {
                $foundedAt = '';
            } else {
                if (preg_match('/^\d{4}-\d{2}-\d{2}$/', $value)) {
                    $value .= 'T00:00';
                }
                $parsed = \DateTime::createFromFormat('Y-m-d\TH:i', $value);
                if (!$parsed || $parsed->format('Y-m-d\TH:i') !== $value) {
                    return $this->fail('建站时间格式错误，应为 YYYY-MM-DD HH:mm');
                }
                $foundedAt = $value;
            }
        }
        $result['siteStartDate'] = (string) ($configs['site_start_date'] ?? '');

        foreach (['title', 'subtitle', 'siteUrl', 'seoDescription', 'keywords', 'homeBgLight', 'homeBgDark'] as $key) {
            if (array_key_exists($key, $payload)) {
                $current[$key] = trim((string) $payload[$key]);
            }
            $result[$key] = $current[$key] ?? '';
        }

        // 备案号落在 beian 数组：0=ICP，1=公安网备案，保持前台页脚渲染结构不变
        $beian = $current['beian'] ?? [];
        if (!is_array($beian)) {
            $beian = [];
        }
        foreach ([
            'icp' => [
                'type' => 'icp', 'url' => 'https://beian.miit.gov.cn/',
                'title' => '工业和信息化部政务服务平台',
            ],
            'police' => [
                'type' => 'police', 'url' => 'https://beian.mps.gov.cn/',
                'title' => '全国互联网安全管理服务平台',
            ],
        ] as $field => $meta) {
            if (!array_key_exists($field, $payload)) {
                continue;
            }
            $index = $field === 'icp' ? 0 : 1;
            if (!isset($beian[$index]) || !is_array($beian[$index])) {
                $beian[$index] = $meta;
            }
            $beian[$index]['label'] = trim((string) $payload[$field]);
            $result[$field] = $beian[$index]['label'];
        }
        if (isset($beian[0]) || isset($beian[1])) {
            $current['beian'] = array_values($beian);
        }

        // 页脚信息：版权 / 技术支持 / GitHub 链接，与网站设置同一次保存写入 web_config
        foreach (['copyright' => 'footer', 'powered' => 'powered'] as $field => $target) {
            if (array_key_exists($field, $payload)) {
                $current[$target] = trim((string) $payload[$field]);
            }
            $result[$field] = (string) ($current[$target] ?? '');
        }
        if (array_key_exists('github', $payload)) {
            $github = trim((string) $payload['github']);
            $social = $current['social'] ?? [];
            if (!is_array($social)) {
                $social = [];
            }
            $matched = false;
            foreach ($social as &$entry) {
                if (is_array($entry) && strtolower((string) ($entry['name'] ?? '')) === 'github') {
                    $entry['url'] = $github;
                    $matched = true;
                }
            }
            unset($entry);
            if (!$matched) {
                $social[] = ['name' => 'GitHub', 'url' => $github, 'icon' => 'github'];
            }
            $current['social'] = $social;
        }
        foreach ((array) ($current['social'] ?? []) as $entry) {
            if (is_array($entry) && strtolower((string) ($entry['name'] ?? '')) === 'github') {
                $result['github'] = (string) ($entry['url'] ?? '');
                break;
            }
        }
        $result['github'] = $result['github'] ?? '';

        // 社交图标列表：后台可增删并自选图标，完整替换 web_config.social
        if (array_key_exists('social', $payload)) {
            $socialRows = is_array($payload['social']) ? $payload['social'] : [];
            $social = [];
            foreach ($socialRows as $entry) {
                if (!is_array($entry)) {
                    continue;
                }
                $name = trim((string) ($entry['name'] ?? ''));
                if ($name === '') {
                    continue;
                }
                $item = [
                    'name' => $name,
                    'url' => trim((string) ($entry['url'] ?? '')),
                    'icon' => trim((string) ($entry['icon'] ?? '')),
                ];
                // 图片类型：用上传图代替图标；缺省 link 保持旧配置结构不变
                if (($entry['type'] ?? 'link') === 'image') {
                    $item['type'] = 'image';
                    $item['image'] = trim((string) ($entry['image'] ?? ''));
                }
                $social[] = $item;
            }
            $current['social'] = $social;
        }
        $result['social'] = (array) ($current['social'] ?? []);

        // 技术栈列表：后台可增删并自选图标，写入 about_section.technology
        $technologyList = null;
        if (array_key_exists('technologyList', $payload)) {
            $techRows = is_array($payload['technologyList']) ? $payload['technologyList'] : [];
            $technologyList = [];
            foreach ($techRows as $entry) {
                if (!is_array($entry)) {
                    continue;
                }
                $name = trim((string) ($entry['name'] ?? ''));
                if ($name === '') {
                    continue;
                }
                $icon = trim((string) ($entry['icon'] ?? ''));
                $technologyList[] = ['name' => $name, 'icon' => $icon !== '' ? $icon : 'vuejs'];
            }
            // 清空业务数据后 about_section 可能没有 technology 行，统一 upsert 补建
            $this->upsertAboutSection('technologyList', $technologyList);
        }
        if ($technologyList === null) {
            $technologyList = (array) ($this->about()['technologyList'] ?? []);
        }

        if ($foundedAt !== null) {
            $encoded = json_encode($foundedAt, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
            if (Db::name('config')->where('name', 'site_start_date')->find()) {
                Db::name('config')->where('name', 'site_start_date')->update(['value' => $encoded]);
            } else {
                Db::name('config')->insert([
                    'id' => $this->uuid(),
                    'name' => 'site_start_date',
                    'value' => $encoded,
                    'update_time' => date('Y-m-d H:i:s'),
                ]);
            }
            $result['siteStartDate'] = $foundedAt;
        }

        Db::name('config')->where('name', 'web_config')->update([
            'value' => json_encode($current, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ]);

        return $this->ok(array_merge($result, [
            'webConfig' => $current,
            'technologyList' => $technologyList,
        ]));
    }

    /**
     * 后台「关于我」真实 CRUD 落库：按区块 upsert bs_about_section。
     * 前端传入 camelCase 区块名，与 /api/admin/profile 返回的 about 保持一致。
     */
    public function saveAbout()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $sections = (isset($payload['sections']) && is_array($payload['sections'])) ? $payload['sections'] : $payload;

        $listKeys = ['characterList', 'goalList', 'technologyList', 'mapMarkers'];
        $objectKeys = ['infoOne', 'infoTwo', 'mbti', 'projectList'];
        $saved = [];
        foreach (array_merge($listKeys, $objectKeys) as $key) {
            if (!array_key_exists($key, $sections)) {
                continue;
            }
            $value = $sections[$key];
            if (!is_array($value)) {
                return $this->fail('区块 ' . $key . ' 数据格式错误');
            }
            if (in_array($key, $listKeys, true)) {
                $value = array_values(array_filter($value, 'is_array'));
                foreach ($value as &$item) {
                    if (!isset($item['id']) || $item['id'] === '') {
                        $item['id'] = $this->uuid();
                    }
                }
                unset($item);
            } elseif ($key === 'projectList') {
                $items = array_values(array_filter((array) ($value['items'] ?? []), 'is_array'));
                foreach ($items as &$item) {
                    if (!isset($item['id']) || $item['id'] === '') {
                        $item['id'] = $this->uuid();
                    }
                }
                unset($item);
                $categories = array_values(array_filter(
                    array_map('strval', (array) ($value['categories'] ?? [])),
                    fn($name) => trim($name) !== ''
                ));
                $value = ['categories' => $categories, 'items' => $items];
            }
            $this->upsertAboutSection($key, $value);
            $saved[] = $key;
        }
        if ($saved === []) {
            return $this->fail('没有需要保存的区块');
        }

        return $this->ok(['saved' => $saved, 'about' => $this->about()]);
    }

    /** about_section 区块统一 upsert，缺行时补建，避免清空数据后保存静默失败 */
    private function upsertAboutSection(string $section, array $value): void
    {
        $map = [
            'infoOne' => 'info_one',
            'infoTwo' => 'info_two',
            'character' => 'character',
            'characterList' => 'character',
            'mbti' => 'mbti',
            'goalList' => 'goals',
            'technologyList' => 'technology',
            'projectList' => 'projects',
            'mapMarkers' => 'map_markers',
        ];
        $dbSection = $map[$section] ?? $section;
        $titles = [
            'info_one' => '个人卡片',
            'info_two' => '关于我简介',
            'character' => '性格特征',
            'mbti' => 'MBTI',
            'goals' => '年度目标',
            'technology' => '技术栈',
            'projects' => '项目展示',
            'map_markers' => '地图坐标',
        ];
        $data = [
            'value' => json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
            'update_time' => date('Y-m-d H:i:s'),
        ];
        $row = Db::name('about_section')->where('section', $dbSection)->find();
        if ($row) {
            Db::name('about_section')->where('section', $dbSection)->update($data);
            return;
        }
        Db::name('about_section')->insert(array_merge([
            'id' => $this->uuid(),
            'section' => $dbSection,
            'title' => $titles[$dbSection] ?? $dbSection,
            'sort' => 0,
        ], $data));
    }

    /**
     * 后台通用资源整表同步：把表格当前行按 id 同步到数据库。
     * 保留 id 以便子表引用（如 photo.album_id），库中存在则更新，缺失则插入，
     * 提交中不存在的行做软删除。字段按白名单映射，杜绝任意字段写入。
     */
    public function syncResource(string $resource)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $map = self::syncFieldMap();
        if (!isset($map[$resource])) {
            return $this->fail('未知资源', 400);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload) || !isset($payload['rows']) || !is_array($payload['rows'])) {
            return $this->fail('请求数据格式错误');
        }
        $rows = $payload['rows'];

        $fields = $map[$resource];
        $jsonFields = self::JSON_FIELDS[$resource] ?? [];
        $now = date('Y-m-d H:i:s');
        $keepIds = [];
        foreach ($rows as $row) {
            if (!is_array($row)) {
                continue;
            }
            $id = trim((string) ($row['id'] ?? ''));
            $id = ($id === '' || !preg_match('/^[0-9a-f-]{8,}$/i', $id)) ? $this->uuid() : $id;
            $data = [];
            foreach ($fields as $camel => $column) {
                if (!array_key_exists($camel, $row)) {
                    continue;
                }
                $value = $row[$camel];
                if (in_array($column, $jsonFields, true)) {
                    $value = is_array($value) ? $value : (is_string($value) && $value !== '' ? json_decode($value, true) : []);
                    $data[$column] = json_encode(is_array($value) ? array_values($value) : [], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
                } elseif (in_array($column, ['price', 'amount', 'longitude', 'latitude'], true)) {
                    $data[$column] = (float) $value;
                } elseif (in_array($column, ['article_count', 'like_count', 'comment_count', 'photo_count', 'sort', 'color', 'tone'], true)) {
                    $data[$column] = (int) $value;
                } elseif (in_array($column, ['date', 'time', 'buy_time', 'create_time'], true) && (string) $value === '') {
                    // 空日期不写入，保留原值或让数据库用默认值
                    continue;
                } else {
                    $data[$column] = is_scalar($value) ? trim((string) $value) : '';
                }
            }
            $exists = Db::name($resource)->where('id', $id)->find();
            if ($exists) {
                if ($data !== []) {
                    Db::name($resource)->where('id', $id)->update($data);
                }
            } else {
                $data['id'] = $id;
                if (!isset($data['create_time'])) {
                    $data['create_time'] = $now;
                }
                Db::name($resource)->insert($data);
            }
            $keepIds[] = $id;
        }

        // 始终带 where：提交空表时 whereNotIn 不会生成条件，ThinkPHP 会报「缺少更新条件」
        $deleteQuery = Db::name($resource)->whereNull('delete_time');
        if ($keepIds !== []) {
            $deleteQuery->whereNotIn('id', $keepIds);
        }
        $deleteQuery->update(['delete_time' => $now]);

        return $this->ok(['saved' => count($keepIds), 'resource' => $resource]);
    }

    /** 通用同步字段白名单：camelCase 前端字段 => snake_case 数据库列 */
    private static function syncFieldMap(): array
    {
        return [
            'album' => ['name' => 'name', 'desc' => 'description', 'cover' => 'cover', 'photos' => 'photo_count', 'sort' => 'sort'],
            'link' => ['name' => 'name', 'url' => 'url', 'desc' => 'description', 'status' => 'status', 'sort' => 'sort'],
            'tag' => ['name' => 'name', 'color' => 'color'],
            'comment' => ['status' => 'status'],
            'wall' => ['name' => 'name', 'content' => 'content', 'address' => 'address', 'status' => 'status'],
            'echo' => ['nickname' => 'nickname', 'content' => 'content', 'articleTitle' => 'article_title', 'tone' => 'tone'],
            'equipment' => ['name' => 'name', 'category' => 'category', 'price' => 'price', 'buyTime' => 'buy_time', 'description' => 'description', 'cover' => 'cover', 'color' => 'color', 'sort' => 'sort'],
            'rss' => ['title' => 'title', 'source' => 'source', 'author' => 'author', 'link' => 'link', 'createTime' => 'create_time', 'description' => 'description'],
            'footprint' => ['title' => 'title', 'address' => 'address', 'longitude' => 'longitude', 'latitude' => 'latitude', 'createTime' => 'create_time', 'description' => 'description', 'cover' => 'cover', 'images' => 'images'],
            'milestone' => ['title' => 'title', 'tag' => 'tag', 'date' => 'date', 'description' => 'description', 'icon' => 'icon', 'color' => 'color', 'sort' => 'sort', 'images' => 'images'],
            'record' => ['content' => 'content', 'mood' => 'mood', 'location' => 'location', 'likeCount' => 'like_count', 'createTime' => 'create_time', 'images' => 'images'],
            'sponsor_tier' => ['name' => 'name', 'price' => 'price', 'amount' => 'amount', 'color' => 'color', 'icon' => 'icon', 'desc' => 'desc', 'rights' => 'rights', 'hot' => 'is_hot', 'sort' => 'sort'],
            'sponsor_record' => ['name' => 'name', 'tier' => 'tier', 'amount' => 'amount', 'url' => 'url', 'time' => 'time', 'message' => 'message'],
            'brand_partner' => ['name' => 'name', 'logo' => 'logo', 'url' => 'url', 'sort' => 'sort'],
        ];
    }

    /**
     * 后台「轮播图管理」真实 CRUD 落库：整表 upsert bs_config.swiper。
     * 轮播是配置型 JSON 数组，没有独立表，因此按整数组覆盖写入。
     */
    public function saveSlides()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $rows = $payload['slides'] ?? $payload;
        if (!is_array($rows)) {
            return $this->fail('轮播数据格式错误');
        }

        $slides = [];
        foreach (array_values($rows) as $row) {
            if (!is_array($row)) {
                continue;
            }
            $title = trim((string) ($row['title'] ?? ''));
            $image = trim((string) ($row['image'] ?? ''));
            $imageMobile = trim((string) ($row['imageMobile'] ?? ''));
            $url = trim((string) ($row['url'] ?? ''));
            if ($title === '' && $image === '' && $imageMobile === '') {
                continue;
            }
            $id = trim((string) ($row['id'] ?? ''));
            $slides[] = [
                'id' => $id !== '' ? $id : $this->uuid(),
                'title' => $title,
                'image' => $image,
                'imageMobile' => $imageMobile,
                'url' => $url !== '' ? $url : '/',
            ];
        }

        $encoded = json_encode($slides, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        if (Db::name('config')->where('name', 'swiper')->find()) {
            Db::name('config')->where('name', 'swiper')->update(['value' => $encoded]);
        } else {
            Db::name('config')->insert([
                'id' => $this->uuid(),
                'name' => 'swiper',
                'value' => $encoded,
                'update_time' => date('Y-m-d H:i:s'),
            ]);
        }

        return $this->ok(['saved' => count($slides), 'swiper' => $slides]);
    }

    /**
     * 后台「简历管理」真实 CRUD 落库：按区块 upsert bs_resume。
     * 前端传入 camelCase 区块名，与 /api/admin/resume 返回的 resumeData 一致。
     */
    public function saveResume()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $sections = (isset($payload['sections']) && is_array($payload['sections'])) ? $payload['sections'] : $payload;

        $map = [
            'personalInfo' => 'personal_info',
            'advantages' => 'advantages',
            'skills' => 'skills',
            'workExperience' => 'work',
            'projects' => 'projects',
            'education' => 'education',
            'links' => 'links',
        ];
        $saved = [];
        foreach ($map as $key => $dbSection) {
            if (!array_key_exists($key, $sections)) {
                continue;
            }
            $value = $sections[$key];
            if (!is_array($value)) {
                return $this->fail('区块 ' . $key . ' 数据格式错误');
            }
            // 列表类区块重排下标，避免删行后留下空洞 key；对象类区块保持结构。
            if (in_array($dbSection, ['advantages', 'skills', 'work', 'projects'], true)) {
                $value = array_values($value);
            }
            $data = [
                'value' => json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
                'update_time' => date('Y-m-d H:i:s'),
            ];
            $row = Db::name('resume')->where('section', $dbSection)->find();
            if ($row) {
                Db::name('resume')->where('section', $dbSection)->update($data);
            } else {
                Db::name('resume')->insert(array_merge([
                    'id' => $this->uuid(),
                    'section' => $dbSection,
                    'sort' => 0,
                ], $data));
            }
            $saved[] = $key;
        }
        if ($saved === []) {
            return $this->fail('没有需要保存的区块');
        }

        return $this->ok(['saved' => $saved, 'resumeData' => $this->resume()]);
    }

    public function saveProfile()
    {
        $auth = (string) $this->request->header('Authorization', '');
        if (!str_starts_with($auth, 'Bearer ')) {
            return $this->fail('缺少访问令牌', 401);
        }
        if (!$this->verifyToken(substr($auth, 7))) {
            return $this->fail('令牌无效或已过期', 401);
        }

        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $current = $this->configs()['profile'] ?? [];

        /* 家的坐标：足迹地图起点，经度 -180~180、纬度 -90~90；空值表示清空 */
        foreach (['homeLongitude' => 180, 'homeLatitude' => 90] as $key => $limit) {
            if (!array_key_exists($key, $payload)) {
                continue;
            }
            $value = $payload[$key];
            if ($value === '' || $value === null) {
                $current[$key] = null;
            } elseif (!is_numeric($value)) {
                return $this->fail('家的坐标必须是数字');
            } else {
                $number = (float) $value;
                if ($number < -$limit || $number > $limit) {
                    return $this->fail('家的坐标超出范围：' . $key);
                }
                $current[$key] = $number;
            }
            $payload[$key] = $current[$key];
        }

        foreach (self::PROFILE_KEYS as $key) {
            if (array_key_exists($key, $payload)) {
                $current[$key] = $payload[$key];
            }
        }

        Db::name('config')->where('name', 'profile')->update([
            'value' => json_encode($current, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ]);

        return $this->ok($current);
    }

    /** 兼容旧前端调用 */
    public function uploadAvatar()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        return $this->saveUploadedImage('avatar');
    }

    /** 访客头像库：公开读取，供登记弹窗选择头像 */
    public function guestAvatars()
    {
        return $this->ok(['list' => $this->guestAvatarList()]);
    }

    /* ---------------- 访客身份：独立 bs_visitor 表 + scope=visitor 的 JWT ---------------- */

    /** 访客注册：公开，选头像+昵称建档，返回仅能用于访客接口的 token */
    public function registerVisitor()
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $username = strtolower(trim((string) ($payload['username'] ?? '')));
        $password = (string) ($payload['password'] ?? '');
        $avatar = trim((string) ($payload['avatar'] ?? ''));
        if ($username === '' || strlen($username) > 32 || preg_match('/^[a-z0-9]+$/', $username) !== 1) {
            return $this->fail('账号仅支持英文和数字，且不超过 32 位');
        }
        if (strlen($password) < 6 || strlen($password) > 64) {
            return $this->fail('密码长度需为 6-64 位');
        }
        if (!in_array($avatar, array_column($this->guestAvatarList(), 'url'), true)) {
            return $this->fail('头像需从头像库中选择');
        }
        if ($error = $this->visitorGuard('register')) {
            return $error;
        }

        $clientIp = $this->clientIp();
        $ipHash = md5($clientIp);
        $now = date('Y-m-d H:i:s');
        // 账号优先：token 对应账号一致则续用原记录，否则按账号查找；找不到才新建
        $row = $this->visitorFromToken();
        if ($row !== [] && strtolower((string) ($row['username'] ?? '')) !== $username) {
            $row = [];
        }
        if ($row === []) {
            $found = Db::name('visitor')->where('username', $username)->whereNull('delete_time')->find();
            $row = $found ? (is_array($found) ? $found : $found->toArray()) : [];
        }
        // 已设密码的账号必须校验密码；未设密码的历史档案直接绑定
        if ($row !== [] && (string) ($row['password_hash'] ?? '') !== ''
            && !password_verify($password, (string) $row['password_hash'])) {
            return $this->fail('账号或密码不正确');
        }
        $id = $row !== [] ? (string) $row['id'] : $this->uuid();
        $data = [
            'ip_hash' => $ipHash,
            'username' => $username,
            'password_hash' => password_hash($password, PASSWORD_DEFAULT),
            'nickname' => $username,
            'avatar' => $avatar,
            'update_time' => $now,
        ];
        // 仅当记录尚无经纬度时解析，避免已定位的访客重复请求高德
        if (!isset($row['longitude']) || $row['longitude'] === null || $row['longitude'] === '') {
            Log::info('[GEO] registerVisitor | 记录无坐标，触发定位 ip=' . $clientIp . ' id=' . $id);
            $geo = $this->locateIp($clientIp);
            if ($geo !== []) {
                $data['longitude'] = $geo['longitude'];
                $data['latitude'] = $geo['latitude'];
                Log::info('[GEO] registerVisitor | 写入坐标 lng=' . $geo['longitude'] . ',lat=' . $geo['latitude']);
            } else {
                Log::warning('[GEO] registerVisitor | 未取得坐标，本次入库经纬度为空 id=' . $id);
            }
        } else {
            Log::info('[GEO] registerVisitor | 记录已有坐标，跳过定位 id=' . $id . ' lng=' . $row['longitude'] . ',lat=' . $row['latitude']);
        }
        if ($row !== []) {
            Db::name('visitor')->where('id', $id)->update($data);
        } else {
            $data['id'] = $id;
            $data['create_time'] = $now;
            Db::name('visitor')->insert($data);
        }

        return $this->ok([
            'token' => $this->issueVisitorToken($id),
            'id' => $id,
            'username' => $username,
            'nickname' => $data['nickname'],
            'avatar' => $avatar,
        ]);
    }

    /** 当前访客档案：token 优先，失效/缺失按 IP 兜底并回签新 token */
    public function visitorMe()
    {
        $row = $this->visitorFromToken();
        if ($row === []) {
            $found = Db::name('visitor')->where('ip_hash', md5($this->clientIp()))->whereNull('delete_time')->order('create_time desc')->find();
            $row = $found ? (is_array($found) ? $found : $found->toArray()) : [];
        }
        if ($row === []) {
            return $this->fail('访客档案不存在', 404);
        }
        // 历史记录（新增字段前建档）补齐经纬度：缓存保证同一 IP 不重复解析
        if (!isset($row['longitude']) || $row['longitude'] === null || $row['longitude'] === '') {
            Log::info('[GEO] visitorMe | 记录无坐标，触发定位 ip=' . $this->clientIp() . ' id=' . $row['id']);
            $geo = $this->locateIp($this->clientIp());
            if ($geo !== []) {
                Db::name('visitor')->where('id', (string) $row['id'])->update($geo);
                Log::info('[GEO] visitorMe | 回填坐标 lng=' . $geo['longitude'] . ',lat=' . $geo['latitude'] . ' id=' . $row['id']);
            } else {
                Log::warning('[GEO] visitorMe | 未取得坐标，本次未回填 id=' . $row['id']);
            }
        }
        // token 始终回传：有效则原样带回，失效/缺失才补发，避免前端把空串写回身份槽
        $auth = (string) $this->request->header('Authorization', '');
        $valid = str_starts_with($auth, 'Bearer ') && $this->verifyVisitorToken(substr($auth, 7)) !== [];
        return $this->ok([
            'token' => $valid ? substr($auth, 7) : $this->issueVisitorToken((string) $row['id']),
            'id' => (string) $row['id'],
            'nickname' => (string) ($row['nickname'] ?? '') ?: (string) ($row['username'] ?? ''),
            'avatar' => (string) ($row['avatar'] ?? ''),
        ]);
    }

    /** 从请求 token 解析访客记录；无效返回空数组，绝不回退到 admin_user */
    private function visitorFromToken(): array
    {
        $auth = (string) $this->request->header('Authorization', '');
        if (!str_starts_with($auth, 'Bearer ')) {
            return [];
        }
        $claims = $this->verifyVisitorToken(substr($auth, 7));
        if ($claims === []) {
            return [];
        }
        $row = Db::name('visitor')->where('id', (string) ($claims['sub'] ?? ''))->whereNull('delete_time')->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : [];
    }

    /** 提交时取访客头像：token 优先，IP 兜底，均无则用前端传值 */
    private function visitorAvatar(string $fallback): string
    {
        // 管理员身份提交：头像以服务端个人资料设置为准，不套用同 IP 访客档案
        $auth = (string) $this->request->header('Authorization', '');
        if (str_starts_with($auth, 'Bearer ') && $this->verifyToken(substr($auth, 7))) {
            return $this->profileAvatar();
        }
        $row = $this->visitorFromToken();
        if ($row === []) {
            $found = Db::name('visitor')->where('ip_hash', md5($this->clientIp()))->whereNull('delete_time')->order('create_time desc')->find();
            $row = $found ? (is_array($found) ? $found : $found->toArray()) : [];
        }
        $avatar = $row !== [] ? trim((string) ($row['avatar'] ?? '')) : '';
        return $avatar !== '' ? mb_substr($avatar, 0, 255) : mb_substr($fallback, 0, 255);
    }

    /** 签发访客 token：scope=visitor，独立语义，后台 verifyToken 不会认 */
    private function issueVisitorToken(string $id): string
    {
        $now = time();
        return JwtGuard::issue([
            'sub' => $id,
            'scope' => 'visitor',
            'iat' => $now,
            'exp' => $now + self::JWT_TTL,
        ]);
    }

    /** 校验访客 token：必须 scope=visitor，避免访客 token 冒充后台 */
    private function verifyVisitorToken(string $token): ?array
    {
        return JwtGuard::verifyVisitor($token);
    }

    /** 后台批量上传访客头像：写入私有存储后追加到头像库配置 */
    public function uploadGuestAvatars()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $files = $this->request->file('files');
        if (!$files) {
            return $this->fail('请选择要上传的图片');
        }
        if (!is_array($files)) {
            $files = [$files];
        }
        if (count($files) > 50) {
            return $this->fail('单次最多上传 50 张头像');
        }

        $avatars = $this->guestAvatarList();
        $added = [];
        $errors = [];
        foreach ($files as $file) {
            if (!$file instanceof \think\File || !$file->isValid()) {
                $errors[] = '存在无效文件，已跳过';
                continue;
            }
            $response = $this->saveUploadedImage('guest-avatar', $file);
            $payload = $response->getData();
            if (!is_array($payload) || (int) ($payload['code'] ?? 0) !== 0) {
                $errors[] = is_array($payload) ? (string) ($payload['message'] ?? '上传失败') : '上传失败';
                continue;
            }
            $url = (string) ($payload['data']['url'] ?? '');
            if ($url === '') {
                continue;
            }
            $item = ['id' => $this->uuid(), 'url' => $url];
            $avatars[] = $item;
            $added[] = $item;
        }

        if (!$added) {
            return $this->fail($errors[0] ?? '没有可用的图片');
        }
        $this->setConfigValue('guest_avatars', $avatars);
        return $this->ok([
            'list' => $avatars,
            'added' => count($added),
            'errors' => $errors,
        ]);
    }

    /** 后台删除单个访客头像（只移除配置引用，不删除物理文件） */
    public function deleteGuestAvatar(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $avatars = $this->guestAvatarList();
        $next = array_values(array_filter($avatars, static fn(array $item): bool => $item['id'] !== $id));
        if (count($next) === count($avatars)) {
            return $this->fail('头像不存在', 404);
        }
        $this->setConfigValue('guest_avatars', $next);
        return $this->ok(['id' => $id]);
    }

    /** 头像库归一化：仅接受本站 /image/ 地址，避免配置被注入外部资源 */
    private function guestAvatarList(): array
    {
        $raw = $this->configs()['guest_avatars'] ?? [];
        if (!is_array($raw)) {
            return [];
        }
        $avatars = [];
        foreach ($raw as $item) {
            $url = is_array($item) ? trim((string) ($item['url'] ?? '')) : trim((string) $item);
            if (!preg_match('#^/image/[a-z0-9-]+/[a-f0-9-]{36}\.(jpg|jpeg|png|webp|gif)$#i', $url)) {
                continue;
            }
            $id = is_array($item) ? trim((string) ($item['id'] ?? '')) : '';
            $avatars[] = ['id' => $id !== '' ? $id : md5($url), 'url' => $url];
        }
        return $avatars;
    }

    /** 通用图片上传：avatar / logo / logo-dark / favicon */
    public function uploadBrand(string $type)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if (!isset(self::UPLOAD_TYPES[$type])) {
            return $this->fail('不支持的上传类型', 400);
        }
        return $this->saveUploadedImage(self::UPLOAD_TYPES[$type]);
    }

    /** 文章资源上传：文件存 Web 根目录之外，元信息由文章保存时写入 config */
    public function uploadArticleResource()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $file = $this->request->file('file');
        if (!$file || is_array($file) || !$file->isValid()) {
            return $this->fail('请选择要上传的资源文件');
        }
        if ($file->getSize() > self::ARTICLE_RESOURCE_MAX_SIZE) {
            return $this->fail('资源文件不能超过 60MB');
        }
        $ext = strtolower($file->getOriginalExtension());
        if (!in_array($ext, self::ARTICLE_RESOURCE_EXTS, true)) {
            return $this->fail('不支持的文件类型：' . $ext);
        }

        $name = $file->getOriginalName();
        if (mb_strlen($name) > 255) {
            return $this->fail('文件名过长');
        }
        $size = $file->getSize();
        $key = $this->uuid() . '.' . $ext;
        $dir = $this->articleResourceDir();
        if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
            return $this->fail('资源目录创建失败，请检查 storage 目录权限');
        }
        try {
            $file->move($dir, $key);
        } catch (\Throwable $e) {
            Log::error('文章资源保存失败: ' . $e->getMessage());
            return $this->fail('资源保存失败，请检查目录权限或磁盘空间');
        }

        return $this->ok([
            'key' => $key,
            'name' => $name,
            'size' => $size,
            'url' => '/api/article/resource/' . $key,
        ]);
    }

    /** 公开下载：免费资源直接放行；付费资源凭访客 token 校验已购订单 */
    public function downloadArticleResource(string $key)
    {
        $isLink = preg_match('/^link-[a-f0-9]{32}$/i', $key) === 1;
        $isFile = preg_match('/^[a-f0-9-]{36}\.([a-z0-9]+)$/i', $key, $matches) === 1
            && in_array(strtolower($matches[1]), self::ARTICLE_RESOURCE_EXTS, true);
        if (!$isLink && !$isFile) {
            return $this->fail('资源地址无效', 400);
        }
        $resource = $this->resourceByKey($key);
        // 查不到归属的资源一律拒绝，避免未绑定文章的资源被直接访问
        if ($resource === []) {
            return $this->fail('资源不存在', 404);
        }
        if (($resource['mode'] ?? '') === 'paid') {
            $visitor = $this->visitorFromToken();
            if ($visitor === []) {
                return $this->fail('请先登记访客身份后再访问付费资源', 403);
            }
            $paid = Db::name('payment_order')
                ->where('visitor_id', (string) $visitor['id'])
                ->where('resource_key', $key)
                ->where('status', 'paid')
                ->find();
            if (!$paid) {
                return $this->fail('尚未购买该资源或订单未完成', 403);
            }
        }
        // 链接型：校验通过后返回真实地址，避免未购用户从页面源码直接拿到链接
        if ($isLink || ($resource['kind'] ?? 'file') === 'link') {
            $linkUrl = trim((string) ($resource['link'] ?? ''));
            if (!$this->isHttpUrl($linkUrl)) {
                return $this->fail('资源链接无效', 404);
            }
            return $this->ok([
                'url' => $linkUrl,
                'name' => (string) ($resource['name'] ?? ''),
            ]);
        }
        $path = $this->articleResourceDir() . DIRECTORY_SEPARATOR . $key;
        if (!is_file($path)) {
            return $this->fail('资源不存在', 404);
        }
        return download($path, $this->articleResourceName($key));
    }

    /** 仅接受 http/https 绝对地址，防止 javascript: 等协议注入 */
    private function isHttpUrl(string $url): bool
    {
        if ($url === '' || mb_strlen($url) > 2000) {
            return false;
        }
        return filter_var($url, FILTER_VALIDATE_URL) !== false
            && preg_match('/^https?:\/\//i', $url) === 1;
    }

    /** 链接型资源 key：由 URL 稳定派生，编辑时改名称不影响已购订单关联 */
    private function linkResourceKey(string $url): string
    {
        return 'link-' . md5($url);
    }

    /** 按资源 key 反查文章 config 中的 resource 节点 */
    private function resourceByKey(string $key): array
    {
        foreach (Db::name('article')->whereNull('delete_time')->field('config')->select() as $row) {
            $config = json_decode((string) ($row['config'] ?? ''), true);
            $resource = is_array($config) ? ($config['resource'] ?? null) : null;
            if (is_array($resource) && ($resource['key'] ?? '') === $key) {
                return $resource;
            }
        }
        return [];
    }

    /* ---------------- 付费资源订单与支付网关 ---------------- */

    /**
     * 创建支付订单：公开接口，凭访客 token 识别购买者。
     * 已购则直接返回 paid；否则新建 pending 订单并调用渠道路由。
     */
    public function createPaymentOrder()
    {
        $visitor = $this->visitorFromToken();
        if ($visitor === []) {
            return $this->fail('请先登记访客身份', 403);
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }
        $articleId = trim((string) ($payload['articleId'] ?? ''));
        $channel = trim((string) ($payload['channel'] ?? ''));
        $device = trim((string) ($payload['device'] ?? 'pc'));
        if (!in_array($channel, ['wechat', 'alipay'], true)) {
            return $this->fail('不支持的支付方式');
        }

        $article = Db::name('article')->where('id', $articleId)->whereNull('delete_time')->find();
        if (!$article) {
            return $this->fail('文章不存在', 404);
        }
        $articleData = is_array($article) ? $article : $article->toArray();
        $config = json_decode((string) ($articleData['config'] ?? ''), true);
        $resource = is_array($config) ? ($config['resource'] ?? null) : null;
        if (!is_array($resource) || ($resource['mode'] ?? '') !== 'paid') {
            return $this->fail('该文章没有可购买的付费资源');
        }
        $resourceKey = (string) ($resource['key'] ?? '');
        $amountCent = (int) ($resource['amountCent'] ?? 0);
        if ($resourceKey === '' || $amountCent <= 0) {
            return $this->fail('资源未设置有效的购买金额');
        }

        $visitorId = (string) $visitor['id'];
        if ($this->hasPaidOrder($visitorId, $resourceKey)) {
            return $this->ok([
                'status' => 'paid',
                'paid' => true,
                'message' => '已购买，可直接下载',
            ]);
        }

        $payConfig = $this->paymentConfig();
        $cfg = $payConfig[$channel];
        if (empty($cfg['enabled'])) {
            return $this->fail(($channel === 'wechat' ? '微信支付' : '支付宝') . '暂未开放');
        }

        $orderNo = $this->paymentOrderNo();
        $description = mb_substr('资源购买-' . (string) ($articleData['title'] ?? 'BitSpark'), 0, 100);
        $orderId = $this->uuid();
        Db::name('payment_order')->insert([
            'id' => $orderId,
            'order_no' => $orderNo,
            'article_id' => $articleId,
            'resource_key' => $resourceKey,
            'visitor_id' => $visitorId,
            'amount_cent' => $amountCent,
            'channel' => $channel,
            'status' => 'pending',
            'expire_time' => date('Y-m-d H:i:s', time() + 1800),
            'create_time' => date('Y-m-d H:i:s'),
            'update_time' => date('Y-m-d H:i:s'),
        ]);

        return $this->dispatchPaymentOrder($orderId, $orderNo, $amountCent, $description, $channel, $device, $cfg);
    }

    /**
     * 通用下单网关：资源购买与赞助共用。
     * 微信返回 Native 二维码链接，支付宝返回可自动提交的表单；失败时关闭订单。
     */
    private function dispatchPaymentOrder(
        string $orderId,
        string $orderNo,
        int $amountCent,
        string $description,
        string $channel,
        string $device,
        array $cfg
    ) {
        try {
            if ($channel === 'wechat') {
                $wechat = new \app\common\WechatPay($cfg);
                if (!$wechat->configured()) {
                    throw new \RuntimeException('微信支付配置不完整');
                }
                $result = $wechat->nativeOrder($orderNo, $amountCent, $description, $this->clientIp());
                Db::name('payment_order')->where('id', $orderId)->update(['qr_code' => $result['codeUrl']]);
                return $this->ok([
                    'orderNo' => $orderNo,
                    'status' => 'pending',
                    'channel' => 'wechat',
                    'payType' => 'qrcode',
                    'codeUrl' => $result['codeUrl'],
                    'amountCent' => $amountCent,
                ]);
            }

            // 支付宝：电脑网站支付 / 手机网站支付，统一返回可跳转的支付表单
            $client = $this->alipayClient($cfg);
            if ($cfg['appId'] === '' || $cfg['privateKey'] === '') {
                throw new \RuntimeException('支付宝配置不完整');
            }
            $isMobile = $device === 'h5';
            $request = $isMobile ? new \AlipayTradeWapPayRequest() : new \AlipayTradePagePayRequest();
            $biz = [
                'out_trade_no' => $orderNo,
                'total_amount' => number_format($amountCent / 100, 2, '.', ''),
                'subject' => $description,
                'product_code' => $isMobile ? 'QUICK_WAP_WAY' : 'FAST_INSTANT_TRADE_PAY',
            ];
            $request->setBizContent((string) json_encode($biz, JSON_UNESCAPED_UNICODE));
            $request->setNotifyUrl($cfg['notifyUrl']);
            $request->setReturnUrl($cfg['returnUrl']);
            $form = $client->pageExecute($request, 'POST');
            return $this->ok([
                'orderNo' => $orderNo,
                'status' => 'pending',
                'channel' => 'alipay',
                'payType' => 'form',
                'formHtml' => $form,
                'amountCent' => $amountCent,
            ]);
        } catch (\Throwable $e) {
            Log::error('支付下单失败: ' . $e->getMessage());
            // 下单失败关闭订单，避免残留 pending 记录
            Db::name('payment_order')->where('id', $orderId)->update(['status' => 'closed']);
            return $this->fail('支付下单失败：' . $e->getMessage(), 500);
        }
    }

    /** 构造支付宝 SDK 客户端：私钥与支付宝公钥由运行时解密配置注入 */
    private function alipayClient(array $cfg): \AopClient
    {
        if (!class_exists(\AopClient::class)) {
            throw new \RuntimeException('支付宝 SDK 未安装，请在后端执行 composer install');
        }
        $client = new \AopClient();
        $client->appId = $cfg['appId'];
        $client->rsaPrivateKey = $cfg['privateKey'];
        $client->alipayrsaPublicKey = $cfg['publicKey'];
        $client->signType = 'RSA2';
        $client->gatewayUrl = 'https://openapi.alipay.com/gateway.do';
        $client->format = 'json';
        $client->charset = 'UTF-8';
        return $client;
    }

    /** 订单状态查询：仅本人订单；pending 时主动向渠道查单兜底 */
    public function paymentOrderStatus(string $orderNo)
    {
        $visitor = $this->visitorFromToken();
        if ($visitor === []) {
            return $this->fail('请先登记访客身份', 403);
        }
        $order = Db::name('payment_order')->where('order_no', $orderNo)->find();
        if (!$order || (string) $order['visitor_id'] !== (string) $visitor['id']) {
            return $this->fail('订单不存在', 404);
        }
        $status = (string) $order['status'];
        if ($status === 'pending') {
            $status = $this->syncPaymentOrder($order);
        }
        return $this->ok([
            'orderNo' => $orderNo,
            'status' => $status,
            'paid' => $status === 'paid',
            'amountCent' => (int) $order['amount_cent'],
            'channel' => (string) $order['channel'],
        ]);
    }

    /** 主动查单：微信 queryOrder / 支付宝 trade.query；成功则幂等落库 */
    private function syncPaymentOrder(array $order): string
    {
        $status = (string) $order['status'];
        if ($status !== 'pending') {
            return $status;
        }
        // 超时未支付自动关单
        if (!empty($order['expire_time']) && strtotime((string) $order['expire_time']) < time()) {
            Db::name('payment_order')->where('id', $order['id'])->update(['status' => 'closed']);
            return 'closed';
        }
        try {
            $payConfig = $this->paymentConfig();
            if ($order['channel'] === 'wechat') {
                $wechat = new \app\common\WechatPay($payConfig['wechat']);
                if (!$wechat->configured()) {
                    return $status;
                }
                $result = $wechat->queryOrder((string) $order['order_no']);
                if (($result['trade_state'] ?? '') === 'SUCCESS') {
                    $this->markOrderPaid($order, (string) ($result['transaction_id'] ?? ''));
                    return 'paid';
                }
            } else {
                $cfg = $payConfig['alipay'];
                if ($cfg['appId'] === '' || $cfg['privateKey'] === '') {
                    return $status;
                }
                $client = $this->alipayClient($cfg);
                $request = new \AlipayTradeQueryRequest();
                $request->setBizContent((string) json_encode(['out_trade_no' => (string) $order['order_no']], JSON_UNESCAPED_UNICODE));
                $response = $client->execute($request);
                $body = $response->alipay_trade_query_response ?? null;
                if ($body && in_array((string) ($body->trade_status ?? ''), ['TRADE_SUCCESS', 'TRADE_FINISHED'], true)) {
                    $this->markOrderPaid($order, (string) ($body->trade_no ?? ''));
                    return 'paid';
                }
            }
        } catch (\Throwable $e) {
            Log::warning('主动查单未完成: ' . $e->getMessage());
        }
        return $status;
    }

    /** 订单支付成功落库：状态幂等，仅在 pending 时更新；赞助订单同时落到赞助名单 */
    private function markOrderPaid(array $order, string $tradeNo = ''): void
    {
        if ((string) $order['status'] !== 'pending') {
            return;
        }
        $updated = Db::name('payment_order')->where('id', $order['id'])->where('status', 'pending')->update([
            'status' => 'paid',
            'trade_no' => mb_substr($tradeNo, 0, 64),
            'paid_time' => date('Y-m-d H:i:s'),
            'update_time' => date('Y-m-d H:i:s'),
        ]);
        if ($updated > 0 && str_starts_with((string) ($order['resource_key'] ?? ''), 'sponsor:')) {
            $this->fulfillSponsorOrder((string) ($order['order_no'] ?? ''));
        }
    }

    /**
     * 支付成功后把暂存的赞助信息写入赞助名单，并清理待支付记录。
     * 网站名称/地址分别写入 name / url 列。
     */
    private function fulfillSponsorOrder(string $orderNo): void
    {
        if ($orderNo === '') {
            return;
        }
        $configs = $this->configs();
        $pending = is_array($configs['sponsor_pending'] ?? null) ? $configs['sponsor_pending'] : [];
        $info = is_array($pending[$orderNo] ?? null) ? $pending[$orderNo] : [];
        if ($info === []) {
            return;
        }
        $nickname = (string) ($info['nickname'] ?? '');
        $website = (string) ($info['siteName'] ?? '');
        $url = (string) ($info['url'] ?? '');
        Db::name('sponsor_record')->insert([
            'id' => $this->uuid(),
            'name' => mb_substr($website !== '' ? $website : $nickname, 0, 64),
            'avatar' => mb_substr((string) ($info['avatar'] ?? ''), 0, 255),
            'amount' => (float) ($info['amount'] ?? 0),
            'tier' => mb_substr((string) ($info['tierName'] ?? ''), 0, 64),
            'url' => $url,
            'time' => date('Y-m-d'),
            'message' => mb_substr($nickname, 0, 500),
            'create_time' => date('Y-m-d H:i:s'),
        ]);
        unset($pending[$orderNo]);
        $this->setConfigValue('sponsor_pending', $pending);
    }

    /** 微信支付回调：验签 → 解密 resource → 幂等落库；应答须符合微信 APIv3 格式 */
    public function wechatPayNotify()
    {
        $body = (string) $this->request->getContent();
        // HTTP 头大小写不敏感，统一按小写键名收集后映射到验签所需的固定键
        $rawHeaders = [];
        foreach ($this->request->header() as $name => $value) {
            $rawHeaders[strtolower(str_replace('_', '-', $name))] = is_array($value) ? implode(',', $value) : (string) $value;
        }
        $normalized = [];
        foreach (['timestamp', 'nonce', 'signature', 'serial'] as $field) {
            $value = $rawHeaders['wechatpay-' . $field] ?? '';
            if ($value !== '') {
                $normalized['Wechatpay-' . ucfirst($field)] = $value;
            }
        }
        $payConfig = $this->paymentConfig();
        if (empty($payConfig['wechat']['enabled'])) {
            return json(['code' => 'FAIL', 'message' => '支付未配置'], 401);
        }
        $wechat = new \app\common\WechatPay($payConfig['wechat']);
        if (!$wechat->verifySignature($normalized, $body)) {
            Log::warning('微信回调验签失败');
            return json(['code' => 'FAIL', 'message' => '签名验证失败'], 401);
        }
        $payload = json_decode($body, true);
        if (!is_array($payload) || ($payload['event_type'] ?? '') !== 'TRANSACTION.SUCCESS') {
            return json(['code' => 'SUCCESS', 'message' => 'OK']);
        }
        $resource = $wechat->decryptResource(is_array($payload['resource'] ?? null) ? $payload['resource'] : []);
        $orderNo = (string) ($resource['out_trade_no'] ?? '');
        $tradeState = (string) ($resource['trade_state'] ?? '');
        $order = $orderNo !== '' ? Db::name('payment_order')->where('order_no', $orderNo)->find() : null;
        if ($order && $tradeState === 'SUCCESS') {
            $this->markOrderPaid(is_array($order) ? $order : $order->toArray(), (string) ($resource['transaction_id'] ?? ''));
        }
        return json(['code' => 'SUCCESS', 'message' => 'OK']);
    }

    /** 支付宝异步通知：RSA2 验签 → 校验金额与商户号 → 幂等落库；应答 success/failure */
    public function alipayNotify()
    {
        $params = $this->request->post();
        if (!is_array($params) || $params === []) {
            return 'failure';
        }
        $payConfig = $this->paymentConfig();
        if (empty($payConfig['alipay']['enabled'])) {
            return 'failure';
        }
        try {
            $client = $this->alipayClient($payConfig['alipay']);
            $signOk = $client->rsaCheckV1($params, '', 'RSA2');
        } catch (\Throwable $e) {
            Log::warning('支付宝回调验签异常: ' . $e->getMessage());
            return 'failure';
        }
        if (!$signOk) {
            Log::warning('支付宝回调验签失败');
            return 'failure';
        }
        $orderNo = trim((string) ($params['out_trade_no'] ?? ''));
        $tradeStatus = (string) ($params['trade_status'] ?? '');
        if (!in_array($tradeStatus, ['TRADE_SUCCESS', 'TRADE_FINISHED'], true)) {
            return 'success';
        }
        $order = $orderNo !== '' ? Db::name('payment_order')->where('order_no', $orderNo)->find() : null;
        if (!$order) {
            return 'success';
        }
        $orderData = is_array($order) ? $order : $order->toArray();
        // 核对商户号与金额，防止伪造通知
        if ((string) ($params['app_id'] ?? '') !== $payConfig['alipay']['appId']
            || (int) round((float) ($params['total_amount'] ?? 0) * 100) !== (int) $orderData['amount_cent']) {
            Log::warning('支付宝回调金额/商户号不匹配 order=' . $orderNo);
            return 'failure';
        }
        $this->markOrderPaid($orderData, (string) ($params['trade_no'] ?? ''));
        return 'success';
    }

    /** 生成商户订单号：时间 + 随机，保证唯一且可读 */
    private function paymentOrderNo(): string
    {
        return 'BS' . date('YmdHis') . strtoupper(bin2hex(random_bytes(5)));
    }

    /** 查询当前访客对某资源是否已有支付成功订单 */
    private function hasPaidOrder(string $visitorId, string $resourceKey): bool
    {
        if ($visitorId === '') {
            return false;
        }
        return (bool) Db::name('payment_order')
            ->where('visitor_id', $visitorId)
            ->where('resource_key', $resourceKey)
            ->where('status', 'paid')
            ->find();
    }

    private function articleResourceDir(): string
    {
        return root_path() . 'storage' . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'article-resource';
    }

    /** 下载文件名优先取引用该资源的新闻标题对应的原始文件名 */
    private function articleResourceName(string $key): string
    {
        foreach (Db::name('article')->whereNull('delete_time')->field('config')->select()->toArray() as $row) {
            $config = json_decode((string) ($row['config'] ?? ''), true);
            $resource = is_array($config) ? ($config['resource'] ?? null) : null;
            if (is_array($resource) && ($resource['key'] ?? '') === $key) {
                $name = trim((string) ($resource['name'] ?? ''));
                if ($name !== '' && !preg_match('/[\/\\\\]/', $name)) {
                    return $name;
                }
            }
        }
        return $key;
    }

    /** 保存品牌标识：浅色 logo / 深色 logo / favicon */
    public function saveBrand()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return $this->fail('请求数据格式错误');
        }

        $current = $this->configs()['web_config'] ?? [];
        $result = [];
        foreach (['logo', 'logoDark', 'favicon'] as $key) {
            if (array_key_exists($key, $payload)) {
                $current[$key] = (string) $payload[$key];
            }
            $result[$key] = $current[$key] ?? '';
        }

        Db::name('config')->where('name', 'web_config')->update([
            'value' => json_encode($current, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES),
        ]);

        return $this->ok($result);
    }

    private function saveUploadedImage(string $dirName, $file = null)
    {
        $file ??= $this->request->file('file');
        if (!$file || is_array($file) || !$file->isValid()) {
            return $this->fail('请选择要上传的图片');
        }

        if ($file->getSize() > 2 * 1024 * 1024) {
            return $this->fail('图片不能超过 2MB');
        }

        $ext = strtolower($file->getOriginalExtension());
        if (!in_array($ext, ['jpg', 'jpeg', 'png', 'webp', 'gif'], true)) {
            return $this->fail('仅支持 JPG / PNG / WebP / GIF 图片');
        }

        $image = @getimagesize($file->getPathname());
        $mimes = ['image/jpeg', 'image/png', 'image/webp', 'image/gif'];
        if (!$image || !in_array($image['mime'] ?? '', $mimes, true)) {
            return $this->fail('文件内容不是有效图片');
        }

        // 文件名用 UUID v4，不使用用户原始文件名，避免路径穿越与重名覆盖
        $uuid = $this->uuid();

        // 图片存到 Web 根目录之外，只能经 /image/:path 访问并由服务端加水印
        $dir = $this->originalImageDir() . DIRECTORY_SEPARATOR . $dirName;
        if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
            $error = error_get_last();
            Log::error('上传目录创建失败: ' . $dir . ' | ' . ($error['message'] ?? 'unknown'));
            return $this->fail('上传目录创建失败，请检查 storage 目录权限');
        }
        // 目录已存在但不可写时提前拦截，避免写入阶段抛出笼统的「图片保存失败」
        if (!is_writable($dir)) {
            Log::error('上传目录不可写: ' . $dir . ' | uid=' . (function_exists('posix_geteuid') ? posix_geteuid() : '?'));
            return $this->fail('图片保存失败：上传目录不可写，请授权 PHP 运行用户可写 storage 目录');
        }

        // JPG / PNG 上传时重编码为 WebP 压缩存储；GIF（保动画）与已是 WebP 的原样保存。
        // 转码失败回退原格式，保证上传永远可用。
        $finalExt = $ext;
        $stored = false;
        $webp = $this->encodeToWebP($file->getPathname(), $ext);
        if ($webp !== null) {
            $stored = @file_put_contents($dir . DIRECTORY_SEPARATOR . $uuid . '.webp', $webp) !== false;
            if ($stored) {
                $finalExt = 'webp';
            } else {
                $error = error_get_last();
                Log::error('WebP 写入失败: ' . $dir . ' | ' . ($error['message'] ?? 'unknown'));
                // 回退到原格式保存，避免 WebP 写入异常导致整个上传失败
            }
        }
        if (!$stored) {
            try {
                $file->move($dir, $uuid . '.' . $finalExt);
            } catch (\Throwable $e) {
                Log::error('上传文件保存失败: ' . $e->getMessage() . ' | dir=' . $dir);
                return $this->fail('图片保存失败，请检查目录权限或磁盘空间');
            }
        }

        return $this->ok(['url' => '/image/' . $dirName . '/' . $uuid . '.' . $finalExt]);
    }

    /**
     * 把 JPG / PNG 重编码为 WebP（质量 80）。
     * Web SAPI 有 GD 时进程内处理，否则交给带 GD 的 PHP CLI；都不支持时返回 null 回退原样。
     */
    private function encodeToWebP(string $source, string $ext): ?string
    {
        if (!in_array($ext, ['jpg', 'jpeg', 'png'], true)) {
            return null;
        }

        if (function_exists('imagewebp')) {
            return WatermarkRenderer::toWebP($source, $ext, 80);
        }

        $bin = $this->cliPhpBinary('imagewebp');
        if ($bin === '') {
            return null;
        }
        $configFile = tempnam(sys_get_temp_dir(), 'webp');
        $output = tempnam(sys_get_temp_dir(), 'webpout');
        if ($configFile === false || $output === false) {
            @unlink($configFile === false ? '' : $configFile);
            @unlink($output === false ? '' : $output);
            return null;
        }
        // 上传临时文件后缀是 .tmp，必须把真实格式显式传给 CLI 脚本
        file_put_contents($configFile, json_encode([
            '__webp' => true,
            '__webpExt' => $ext,
            '__webpQuality' => 80,
        ]));

        $script = root_path() . 'scripts' . DIRECTORY_SEPARATOR . 'watermark_render.php';
        $command = escapeshellarg($bin)
            . ' ' . escapeshellarg($script)
            . ' ' . escapeshellarg($source)
            . ' ' . escapeshellarg($output)
            . ' ' . escapeshellarg($configFile)
            . ' ' . escapeshellarg(root_path())
            . ' 2>&1';
        $out = [];
        $code = 1;
        @exec($command, $out, $code);
        @unlink($configFile);
        $bytes = ($code === 0 && is_file($output)) ? (string) file_get_contents($output) : '';
        @unlink($output);
        return $bytes !== '' ? $bytes : null;
    }

    /**
     * 图片访问入口：原图保存在 Web 根目录之外，只有走这个链接时才动态加水印。
     * 兼容历史 /uploads/... 地址（物理文件存在时由 Web 服务器直出，不存在时回落到这里）。
     */
    public function serveImage(string $path)
    {
        $path = str_replace('\\', '/', $path);
        if (!preg_match('/^([a-z0-9-]+)\/([a-f0-9-]{36})\.(jpg|jpeg|png|webp|gif)$/i', $path, $matches)) {
            return $this->fail('图片地址无效', 400);
        }

        $dir = strtolower($matches[1]);
        $ext = strtolower($matches[3]);
        $relative = $dir . '/' . $matches[2] . '.' . $ext;
        $original = $this->originalImageDir() . DIRECTORY_SEPARATOR . $dir . DIRECTORY_SEPARATOR . $matches[2] . '.' . $ext;
        if (!is_file($original)) {
            $legacy = root_path() . 'public' . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . $relative;
            if (!is_file($legacy)) {
                return $this->fail('图片不存在', 400);
            }
            $original = $legacy;
        }

        $config = $this->watermarkConfig();
        // 本站上传的图片不再按目录区分：页面内嵌直出原图，单独打开链接一律叠水印
        $needWatermark = $config['enabled'];

        // 文章/页面中以 <img> 或 CSS 背景加载时直出原图；只有地址栏直接打开图片链接时才叠加水印。
        // Sec-Fetch-Dest=image 是浏览器资源子请求的标准标识；无该头时按 Accept 是否含 text/html 回退判断。
        $fetchDest = strtolower((string) $this->request->header('Sec-Fetch-Dest', ''));
        $accept = strtolower((string) $this->request->header('Accept', ''));
        $embedded = $fetchDest === 'image' || ($fetchDest === '' && $accept !== '' && strpos($accept, 'text/html') === false);
        if ($embedded) {
            $needWatermark = false;
        }

        if (!$needWatermark) {
            $rawKey = md5($relative . '|' . filemtime($original) . '|raw');
            return $this->imageResponse($original, $ext, $rawKey, false);
        }

        $cacheDir = root_path() . 'runtime' . DIRECTORY_SEPARATOR . 'watermark';
        $cacheKey = md5($relative . '|' . filemtime($original) . '|' . md5(json_encode($config, JSON_UNESCAPED_UNICODE)));
        $cached = $cacheDir . DIRECTORY_SEPARATOR . $cacheKey . '.' . $ext;

        if (!is_file($cached)) {
            $rendered = $this->renderWatermark($original, $ext, $config);
            if ($rendered === null) {
                // 无 GD / 无可用中文字体时退回原图，避免图片完全不可访问
                return $this->imageResponse($original, $ext, $cacheKey, false);
            }
            if (!is_dir($cacheDir) && !mkdir($cacheDir, 0755, true) && !is_dir($cacheDir)) {
                return $this->imageResponse($original, $ext, $cacheKey, false);
            }
            if (file_put_contents($cached, $rendered) === false) {
                return $this->imageResponse($original, $ext, $cacheKey, false);
            }
        }

        return $this->imageResponse($cached, $ext, $cacheKey, true);
    }

    /** 私有原图根目录：不在 public 下，Web 服务器无法直接访问 */
    private function originalImageDir(): string
    {
        return root_path() . 'storage' . DIRECTORY_SEPARATOR . 'uploads';
    }

    /** 水印配置归一化：数据库未写入时使用默认值，保证升级后开箱可用 */
    private function watermarkConfig(array $configs = []): array
    {
        if (!$configs) {
            $configs = $this->configs();
        }
        $raw = $configs['watermark'] ?? [];
        if (!is_array($raw)) {
            $raw = [];
        }
        return [
            'enabled' => (bool) ($raw['enabled'] ?? false),
            'type' => in_array($raw['type'] ?? '', ['text', 'image'], true) ? $raw['type'] : 'text',
            'text' => (string) ($raw['text'] ?? 'BITSPARK · 禁止转载'),
            'image' => $this->normalizeWatermarkImage($raw['image'] ?? ''),
            'imageWidth' => max(16, min(600, (int) ($raw['imageWidth'] ?? 160))),
            'mode' => in_array($raw['mode'] ?? '', ['tile', 'single'], true) ? $raw['mode'] : 'tile',
            'position' => in_array(
                $raw['position'] ?? '',
                ['top-left', 'top-right', 'center', 'bottom-left', 'bottom-right'],
                true
            ) ? $raw['position'] : 'bottom-right',
            'fontSize' => max(10, min(72, (int) ($raw['fontSize'] ?? 20))),
            'opacity' => max(5, min(80, (int) ($raw['opacity'] ?? 18))),
            'color' => preg_match('/^#[0-9a-f]{6}$/i', (string) ($raw['color'] ?? ''))
                ? strtolower((string) $raw['color']) : '#ffffff',
        ];
    }

    /** 水印图片只接受本系统上传到 watermark 目录的地址，防止任意路径读取 */
    private function normalizeWatermarkImage(mixed $value): string
    {
        $value = trim((string) $value);
        return preg_match('#^/image/watermark/[a-f0-9-]{36}\.(jpg|jpeg|png|webp|gif)$#i', $value)
            ? $value : '';
    }

    /** 中文字体查找：优先项目自带字体，其次常见系统字体 */
    private function watermarkFont(): ?string
    {
        return WatermarkRenderer::resolveFont(root_path());
    }

    /** 水印渲染：Web SAPI 有 GD/FreeType 时进程内处理，否则交给带 GD 的 PHP CLI */
    private function renderWatermark(string $original, string $ext, array $config): ?string
    {
        if (($config['type'] ?? 'text') === 'image' && ($config['image'] ?? '') !== '') {
            $imagePath = $this->originalImageDir() . DIRECTORY_SEPARATOR . 'watermark'
                . DIRECTORY_SEPARATOR . basename((string) $config['image']);
            if (!is_file($imagePath)) {
                return null; // 水印图丢失时回退原图，避免图片整体不可访问
            }
            $config['imagePath'] = $imagePath;
        }
        // 图片水印不依赖 FreeType；文字水印仍需字体支撑
        if (function_exists('imagecreatetruecolor')
            && (($config['type'] ?? 'text') === 'image' || function_exists('imagettftext'))) {
            return WatermarkRenderer::render($original, $ext, $config, $this->watermarkFont());
        }
        return $this->renderWatermarkViaCli($original, $ext, $config);
    }

    /**
     * 查找可用的 PHP CLI 兜底解释器。
     * $requireFunction 为必须支持的函数：文字水印要 imagettftext（FreeType），WebP 转换只要 imagewebp。
     */
    private function cliPhpBinary(string $requireFunction): string
    {
        $php = (string) (getenv('WATERMARK_PHP_BIN') ?: '');
        $webDir = dirname(PHP_BINARY);
        $candidates = [
            $php,
            PHP_BINDIR . DIRECTORY_SEPARATOR . 'php',
            PHP_BINDIR . DIRECTORY_SEPARATOR . 'php.exe',
            $webDir . DIRECTORY_SEPARATOR . 'php',
            $webDir . DIRECTORY_SEPARATOR . 'php.exe',
            '/usr/bin/php',
            '/usr/local/bin/php',
        ];
        // Windows 宝塔把各版本 PHP 放在同级目录，扫描出满足条件的那个
        foreach (glob(dirname($webDir) . DIRECTORY_SEPARATOR . '*' . DIRECTORY_SEPARATOR . 'php.exe') ?: [] as $bin) {
            $candidates[] = $bin;
        }
        foreach (glob('/usr/bin/php*') ?: [] as $bin) {
            $candidates[] = $bin;
        }

        $binCache = root_path() . 'runtime' . DIRECTORY_SEPARATOR
            . ($requireFunction === 'imagewebp' ? 'webp_php_bin.txt' : 'watermark_php_bin.txt');
        if (is_file($binCache)) {
            array_unshift($candidates, trim((string) file_get_contents($binCache)));
        }

        $expression = '(PHP_VERSION_ID >= 80000 && function_exists(' . var_export($requireFunction, true) . '))?"1":"0"';
        foreach (array_unique(array_filter($candidates)) as $bin) {
            if (!is_file($bin) || !is_executable($bin)) {
                continue;
            }
            $probe = escapeshellarg($bin) . ' -r ' . escapeshellarg('echo ' . $expression . ';') . ' 2>&1';
            $out = [];
            $code = 1;
            @exec($probe, $out, $code);
            if ($code === 0 && trim(implode('', $out)) === '1') {
                @file_put_contents($binCache, $bin);
                return $bin;
            }
        }
        return '';
    }

    /** CLI 兜底：本地 Web PHP 未编译 GD 时，用同机 PHP CLI 生成水印图 */
    private function renderWatermarkViaCli(string $original, string $ext, array $config): ?string
    {
        $chosen = $this->cliPhpBinary('imagettftext');
        if ($chosen === '') {
            return null;
        }

        $cacheDir = root_path() . 'runtime' . DIRECTORY_SEPARATOR . 'watermark';
        if (!is_dir($cacheDir) && !mkdir($cacheDir, 0755, true) && !is_dir($cacheDir)) {
            return null;
        }

        $configFile = tempnam(sys_get_temp_dir(), 'wmcfg');
        $output = $cacheDir . DIRECTORY_SEPARATOR . 'cli-' . md5($original . json_encode($config)) . '.' . $ext;
        if ($configFile === false) {
            return null;
        }
        file_put_contents($configFile, json_encode($config, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
        $script = root_path() . 'scripts' . DIRECTORY_SEPARATOR . 'watermark_render.php';
        $command = escapeshellarg($chosen)
            . ' ' . escapeshellarg($script)
            . ' ' . escapeshellarg($original)
            . ' ' . escapeshellarg($output)
            . ' ' . escapeshellarg($configFile)
            . ' ' . escapeshellarg(root_path())
            . ' 2>&1';
        $out = [];
        $code = 1;
        @exec($command, $out, $code);
        @unlink($configFile);

        if ($code !== 0 || !is_file($output)) {
            return null;
        }
        $bytes = (string) file_get_contents($output);
        @unlink($output);
        return $bytes !== '' ? $bytes : null;
    }

    /** 统一图片响应：带上缓存头，并用自定义头标记是否真正叠加了水印 */
    private function imageResponse(string $file, string $ext, string $etag, bool $watermarked)
    {
        $mimes = [
            'jpg' => 'image/jpeg', 'jpeg' => 'image/jpeg', 'png' => 'image/png',
            'webp' => 'image/webp', 'gif' => 'image/gif',
        ];
        $headers = [
            'Content-Type' => $mimes[$ext] ?? 'application/octet-stream',
            'Cache-Control' => 'public, max-age=86400',
            // 同一 URL 会因请求用途返回原图或水印图，必须让缓存按请求类型隔离
            'Vary' => 'Sec-Fetch-Dest, Accept',
            'X-Image-Watermark' => $watermarked ? 'applied' : 'none',
        ];
        if ($etag !== '') {
            $headers['ETag'] = '"' . $etag . '"';
        }
        return response((string) file_get_contents($file), 200, $headers);
    }

    public function createCate()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $payload = $this->catePayload();
        if ($payload === null) {
            return $this->fail('请求数据格式错误');
        }
        if ($payload['name'] === '') {
            return $this->fail('分类名称不能为空');
        }
        if ($this->cateNameTaken($payload['name'])) {
            return $this->fail('分类名称已存在');
        }

        $now = date('Y-m-d H:i:s');
        $id = $this->uuid();
        Db::name('cate')->insert([
            'id' => $id,
            'name' => $payload['name'],
            'url' => $payload['slug'],
            'icon' => $payload['icon'],
            'description' => $payload['desc'],
            'bg_light' => $payload['bgLight'],
            'bg_dark' => $payload['bgDark'],
            'parent_id' => null,
            'sort' => (int) Db::name('cate')->whereNull('delete_time')->max('sort') + 1,
            'article_count' => 0,
            'status' => $payload['status'],
            'show_on_home' => $payload['showOnHome'],
            'create_time' => $now,
            'update_time' => $now,
        ]);

        return $this->ok($this->adminCate($this->findCate($id)));
    }

    public function updateCate(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if (!$this->findCate($id)) {
            return $this->fail('分类不存在', 404);
        }
        $payload = $this->catePayload();
        if ($payload === null) {
            return $this->fail('请求数据格式错误');
        }
        if ($payload['name'] === '') {
            return $this->fail('分类名称不能为空');
        }
        if ($this->cateNameTaken($payload['name'], $id)) {
            return $this->fail('分类名称已存在');
        }

        Db::name('cate')->where('id', $id)->update([
            'name' => $payload['name'],
            'url' => $payload['slug'],
            'icon' => $payload['icon'],
            'description' => $payload['desc'],
            'bg_light' => $payload['bgLight'],
            'bg_dark' => $payload['bgDark'],
            'status' => $payload['status'],
            'show_on_home' => $payload['showOnHome'],
            'update_time' => date('Y-m-d H:i:s'),
        ]);

        return $this->ok($this->adminCate($this->findCate($id)));
    }

    public function deleteCate(string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if (!$this->findCate($id)) {
            return $this->fail('分类不存在', 404);
        }
        Db::name('cate')->where('id', $id)->update(['delete_time' => date('Y-m-d H:i:s')]);

        return $this->ok(['id' => $id]);
    }

    public function resource(string $name)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if (!in_array($name, self::RESOURCES, true) || in_array($name, self::SENSITIVE_RESOURCES, true)) {
            return $this->fail('未知资源', 400);
        }
        return $this->ok($this->rows($name));
    }

    public function item(string $name, string $id)
    {
        if ($error = $this->authError()) {
            return $error;
        }
        if (!in_array($name, self::RESOURCES, true) || in_array($name, self::SENSITIVE_RESOURCES, true)) {
            return $this->fail('未知资源', 400);
        }
        $row = Db::name($name)->where('id', $id)->find();
        if (!$row) {
            // nginx 的 error_page 404 会把 JSON 响应重写成前端页面，故用 400
            return $this->fail('记录不存在', 400);
        }
        $view = $this->decodeJson($name, is_array($row) ? $row : $row->toArray());
        if ($name === 'admin_user') {
            $view = $this->accountView($view);
        }
        return $this->ok($view);
    }

    /** 账号管理仅允许 superadmin；返回错误响应表示无权限 */
    private function superAdminError()
    {
        if ($error = $this->authError()) {
            return $error;
        }
        $auth = (string) $this->request->header('Authorization', '');
        $claims = $this->verifyToken(substr($auth, 7));
        if (($claims['role'] ?? '') !== 'superadmin') {
            return $this->fail('需要超级管理员权限', 403);
        }
        return null;
    }

    private function currentAdminId(): string
    {
        $auth = (string) $this->request->header('Authorization', '');
        $claims = $this->verifyToken(substr($auth, 7));
        return (string) ($claims['sub'] ?? '');
    }

    private function accountRows(): array
    {
        $list = Db::name('admin_user')
            ->whereNull('delete_time')
            ->order('create_time asc')
            ->select()
            ->toArray();
        return array_map(fn($row) => $this->accountView($row), $list);
    }

    /** 输出给前端的账号字段：剔除 password 等敏感列 */
    private function accountView(array $row): array
    {
        return [
            'id' => (string) ($row['id'] ?? ''),
            'username' => (string) ($row['username'] ?? ''),
            'nickname' => (string) ($row['nickname'] ?? ''),
            'avatar' => (string) ($row['avatar'] ?? ''),
            'role' => (string) ($row['role'] ?? 'admin'),
            'status' => (int) ($row['status'] ?? 0),
            'lastLogin' => (string) ($row['last_login'] ?? ''),
            'createTime' => (string) ($row['create_time'] ?? ''),
        ];
    }

    private function findAccountRow(string $id): array
    {
        $row = Db::name('admin_user')->where('id', $id)->whereNull('delete_time')->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : [];
    }

    private function accountByUsername(string $username): ?array
    {
        $row = Db::name('admin_user')
            ->where('username', $username)
            ->whereNull('delete_time')
            ->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : null;
    }

    /** 账号写接口入参：password 留空表示不修改（仅编辑时允许） */
    private function accountPayload(bool $requirePassword): ?array
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return null;
        }
        $username = trim((string) ($payload['username'] ?? ''));
        $nickname = trim((string) ($payload['nickname'] ?? ''));
        $role = (string) ($payload['role'] ?? 'admin');
        $status = $payload['status'] ?? 1;
        $password = (string) ($payload['password'] ?? '');

        if ($username === '' || strlen($username) > 64 || mb_strlen($nickname) > 64) {
            return null;
        }
        if (!in_array($role, ['superadmin', 'admin', 'editor'], true)) {
            return null;
        }
        if (!in_array($status, [0, 1, '0', '1'], true)) {
            return null;
        }
        if (($requirePassword || $password !== '') && mb_strlen($password) < 6) {
            return null;
        }

        return [
            'username' => $username,
            'nickname' => $nickname,
            'role' => $role,
            'status' => (int) $status,
            'password' => $password,
        ];
    }

    /** 写接口统一鉴权：返回错误响应表示未通过，null 表示通过 */
    private function authError()
    {
        $auth = (string) $this->request->header('Authorization', '');
        if (!str_starts_with($auth, 'Bearer ')) {
            return $this->fail('缺少访问令牌', 401);
        }
        if (!$this->verifyToken(substr($auth, 7))) {
            return $this->fail('令牌无效或已过期', 401);
        }
        return null;
    }

    /** 文章写接口的统一入参解析与校验 */
    private function articlePayload(): ?array
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return null;
        }
        $title = trim((string) ($payload['title'] ?? ''));
        $content = (string) ($payload['content'] ?? '');
        $category = trim((string) ($payload['category'] ?? ''));
        $rawTags = $payload['tags'] ?? [];
        if (is_string($rawTags)) {
            $rawTags = preg_split('/[、,，]/', $rawTags) ?: [];
        }
        $tags = [];
        foreach (is_array($rawTags) ? $rawTags : [] as $tag) {
            $tag = trim((string) $tag);
            if ($tag !== '' && !in_array($tag, $tags, true)) {
                $tags[] = $tag;
            }
        }
        $status = (string) ($payload['status'] ?? 'draft');
        if (!in_array($status, ['published', 'draft', 'review', 'no_home'], true)) {
            $status = 'draft';
        }
        $seoDescription = trim((string) ($payload['seoDescription'] ?? ''));
        $keywords = trim((string) ($payload['keywords'] ?? ''));
        // 封面未上传时由正文首图兜底，后台与前台统一读取 cover 字段
        $cover = $this->normalizeCover((string) ($payload['cover'] ?? ''));
        if ($cover === '') {
            $cover = $this->coverFromContent($content);
        }
        $resource = null;
        if (isset($payload['resource']) && is_array($payload['resource'])) {
            $rawResource = $payload['resource'];
            $mode = (string) ($rawResource['mode'] ?? '');
            $kind = (string) ($rawResource['kind'] ?? 'file');
            $name = trim((string) ($rawResource['name'] ?? ''));
            $amountCent = $mode === 'paid'
                ? max(0, min((int) ($rawResource['amountCent'] ?? 0), 100000000))
                : 0;
            if (in_array($mode, ['free', 'paid'], true) && $kind === 'link') {
                // 链接型资源：保存外链地址，付费订单仍以生成的 key 关联校验
                $linkUrl = trim((string) ($rawResource['link'] ?? ''));
                if ($this->isHttpUrl($linkUrl)) {
                    $linkKey = $this->linkResourceKey($linkUrl);
                    $resource = [
                        'kind' => 'link',
                        'mode' => $mode,
                        'key' => $linkKey,
                        'name' => mb_substr($name !== '' ? $name : parse_url($linkUrl, PHP_URL_HOST), 0, 255),
                        'link' => mb_substr($linkUrl, 0, 2000),
                        'size' => 0,
                        'amountCent' => $amountCent,
                    ];
                }
            } elseif (in_array($mode, ['free', 'paid'], true)) {
                // 文件型资源：沿用 uuid.扩展名 的 key 与白名单校验
                $key = (string) ($rawResource['key'] ?? '');
                if (preg_match('/^[a-f0-9-]{36}\.([a-z0-9]+)$/i', $key, $extMatch)
                    && in_array(strtolower($extMatch[1]), self::ARTICLE_RESOURCE_EXTS, true)) {
                    $resource = [
                        'kind' => 'file',
                        'mode' => $mode,
                        'key' => $key,
                        'name' => mb_substr($name, 0, 255),
                        'size' => max(0, min((int) ($rawResource['size'] ?? 0), self::ARTICLE_RESOURCE_MAX_SIZE)),
                        'amountCent' => $amountCent,
                    ];
                }
            }
        }
        if (mb_strlen($title) > 255 || mb_strlen($category) > 64
            || mb_strlen($seoDescription) > 500 || mb_strlen($keywords) > 255) {
            return null;
        }

        // 引言与 SEO 描述统一：列表与详情页都展示 SEO 描述；留空时回退正文截取
        $abstract = $seoDescription !== ''
            ? $seoDescription
            : (trim((string) ($payload['abstract'] ?? '')) ?: $this->abstractFromContent($content));
        return [
            'title' => $title,
            'content' => $content,
            'cover' => $cover,
            'abstract' => $abstract,
            'seoDescription' => $seoDescription,
            'keywords' => $keywords,
            'category' => $category,
            'tags' => array_slice($tags, 0, 20),
            'status' => $status,
            'top' => !empty($payload['top']),
            'author' => trim((string) ($payload['author'] ?? '')),
            'resource' => $resource,
        ];
    }

    private function findArticleRow(string $id): array
    {
        $row = Db::name('article')->where('id', $id)->whereNull('delete_time')->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : [];
    }

    private function resolveCateId(string $name): string
    {
        $row = Db::name('cate')->where('name', $name)->where('status', 1)->whereNull('delete_time')->find();
        return $row ? (string) $row['id'] : '';
    }

    /** 标签按名称复用；软删过的标签直接恢复，避免撞 name 唯一键 */
    private function resolveTagIds(array $names): array
    {
        $ids = [];
        foreach ($names as $name) {
            $row = Db::name('tag')->where('name', $name)->find();
            if ($row) {
                if ($row['delete_time'] !== null) {
                    Db::name('tag')->where('id', $row['id'])->update(['delete_time' => null]);
                }
                $ids[] = (string) $row['id'];
                continue;
            }
            $id = $this->uuid();
            $now = date('Y-m-d H:i:s');
            Db::name('tag')->insert([
                'id' => $id,
                'name' => $name,
                'color' => '',
                'article_count' => 0,
                'create_time' => $now,
                'update_time' => $now,
            ]);
            $ids[] = $id;
        }
        return $ids;
    }

    /** 重建文章的分类 / 标签关联，并同步两端的文章计数 */
    private function syncArticleLinks(
        string $id,
        string $cateId,
        array $tagIds,
        string $oldCateId = '',
        array $oldTagIds = []
    ): void {
        $this->removeArticleLinks($id, $oldCateId, $oldTagIds);

        Db::name('cate')->where('id', $cateId)->inc('article_count')->update();
        Db::name('article_cate')->insert(['article_id' => $id, 'cate_id' => $cateId]);
        foreach ($tagIds as $tagId) {
            Db::name('tag')->where('id', $tagId)->inc('article_count')->update();
            Db::name('article_tag')->insert(['article_id' => $id, 'tag_id' => $tagId]);
        }
    }

    /** 只删关联并回收计数；不传旧关联时从库里读 */
    private function removeArticleLinks(string $id, string $cateId = '', array $tagIds = []): void
    {
        if ($cateId === '') {
            $cateId = (string) Db::name('article_cate')->where('article_id', $id)->value('cate_id');
        }
        if ($tagIds === []) {
            $tagIds = Db::name('article_tag')->where('article_id', $id)->column('tag_id');
        }
        if ($cateId !== '') {
            Db::name('cate')->where('id', $cateId)->where('article_count', '>', 0)->dec('article_count')->update();
        }
        foreach ($tagIds as $tagId) {
            Db::name('tag')->where('id', $tagId)->where('article_count', '>', 0)->dec('article_count')->update();
        }
        Db::name('article_cate')->where('article_id', $id)->delete();
        Db::name('article_tag')->where('article_id', $id)->delete();
    }

    private function articleConfig(array $payload, array $existing = []): string
    {
        $existing['seoDescription'] = $payload['seoDescription'];
        $existing['keywords'] = $payload['keywords'];
        $existing['resource'] = $payload['resource'];
        return json_encode($existing, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    }

    /** 编辑页没有摘要输入框：正文去掉 Markdown 标记后取前 160 字作为摘要 */
    private function abstractFromContent(string $content): string
    {
        $plain = preg_replace('/!?\[([^\]]*)\]\([^)]*\)/', '$1', $content) ?? '';
        $plain = preg_replace('/[#*`>~_|-]/u', '', $plain) ?? '';
        $plain = strip_tags($plain);
        $plain = preg_replace('/\s+/u', ' ', $plain) ?? '';
        return mb_substr(trim($plain), 0, 160);
    }

    /** 正文首图：Markdown 图片与 HTML img 按出现位置取最早一张 */
    private function coverFromContent(string $content): string
    {
        $source = preg_replace('/```[\s\S]*?```/', '', $content) ?? $content;
        $candidates = [];
        if (preg_match('/!\[[^\]]*\]\(\s*(?:<([^>]+)>|([^\s)]+))(?:\s+["\'][^"\']*["\'])?\s*\)/i', $source, $match, PREG_OFFSET_CAPTURE)) {
            $url = ($match[1][0] ?? '') !== '' ? $match[1][0] : ($match[2][0] ?? '');
            $candidates[] = [$match[0][1], $url];
        }
        if (preg_match('/<img\b[^>]*\bsrc\s*=\s*(?:"([^"]*)"|\'([^\']*)\'|([^\s>]+))/i', $source, $match, PREG_OFFSET_CAPTURE)) {
            $url = ($match[1][0] ?? '') !== '' ? $match[1][0] : (($match[2][0] ?? '') !== '' ? $match[2][0] : ($match[3][0] ?? ''));
            $candidates[] = [$match[0][1], $url];
        }
        usort($candidates, static fn(array $a, array $b): int => $a[0] <=> $b[0]);
        foreach ($candidates as [, $url]) {
            $cover = $this->normalizeCover((string) $url);
            if ($cover !== '') {
                return $cover;
            }
        }
        return '';
    }

    /** 封面只接受 http(s) 或本站相对路径，排除 javascript/data 等危险协议 */
    private function normalizeCover(string $value): string
    {
        $value = trim(html_entity_decode($value, ENT_QUOTES | ENT_HTML5, 'UTF-8'));
        if ($value === '' || mb_strlen($value) > 255 || preg_match('/^(javascript|data|vbscript):/i', $value)) {
            return '';
        }
        if (preg_match('#^https?://[^\s]+$#i', $value)) {
            return $value;
        }
        return str_starts_with($value, '/') && !str_starts_with($value, '//') ? $value : '';
    }

    private function findAdminArticle(string $id): array
    {
        foreach ($this->articleRows() as $article) {
            if ($article['id'] === $id) {
                return $this->adminArticle($article);
            }
        }
        return [];
    }

    private function catePayload(): ?array
    {
        $payload = json_decode((string) $this->request->getContent(), true);
        if (!is_array($payload)) {
            return null;
        }
        $name = trim((string) ($payload['name'] ?? ''));
        $slug = trim((string) ($payload['slug'] ?? ''));
        $icon = trim((string) ($payload['icon'] ?? ''));
        // 图标名会作为 CSS class 渲染，只放行字母数字与连字符：兼容 ri-xxx-line 与 react 这类短名
        if ($icon !== '' && !preg_match('/^(ri-)?[a-z0-9]+(?:-[a-z0-9]+)*$/i', $icon)) {
            $icon = '';
        }
        return [
            'name' => $name,
            'slug' => $slug !== '' ? $slug : $name,
            'desc' => trim((string) ($payload['desc'] ?? '')),
            'icon' => mb_strlen($icon) <= 64 ? $icon : '',
            'bgLight' => $this->normalizeCateBg((string) ($payload['bgLight'] ?? '')),
            'bgDark' => $this->normalizeCateBg((string) ($payload['bgDark'] ?? '')),
            'status' => ($payload['status'] ?? 'active') === 'hidden' ? 0 : 1,
            'showOnHome' => ($payload['showOnHome'] ?? true) === false ? 0 : 1,
        ];
    }

    /** 分类背景图只接受本站 /image/ 上传路径，防止任意 URL 注入 */
    private function normalizeCateBg(string $value): string
    {
        $value = trim($value);
        return preg_match('#^/image/[a-z0-9-]+/[a-f0-9-]{36}\.(jpg|jpeg|png|webp|gif)$#i', $value)
            ? $value : '';
    }

    private function cateNameTaken(string $name, string $exceptId = ''): bool
    {
        $query = Db::name('cate')->where('name', $name)->whereNull('delete_time');
        if ($exceptId !== '') {
            $query->where('id', '<>', $exceptId);
        }
        return $query->find() !== null;
    }

    private function findCate(string $id): array
    {
        $row = Db::name('cate')->where('id', $id)->whereNull('delete_time')->find();
        return $row ? (is_array($row) ? $row : $row->toArray()) : [];
    }

    private function adminCate(array $row): array
    {
        return [
            'id' => (string) ($row['id'] ?? ''),
            'name' => (string) ($row['name'] ?? ''),
            'slug' => (string) ($row['url'] ?? ''),
            'icon' => (string) ($row['icon'] ?? ''),
            'desc' => (string) ($row['description'] ?? ''),
            'bgLight' => (string) ($row['bg_light'] ?? ''),
            'bgDark' => (string) ($row['bg_dark'] ?? ''),
            'count' => (int) ($row['article_count'] ?? 0),
            'status' => (int) ($row['status'] ?? 1) === 1 ? 'active' : 'hidden',
            'showOnHome' => (int) ($row['show_on_home'] ?? 1) === 1,
        ];
    }

    /** 访客提交护栏：按 IP + 类型限流，超限返回错误 */
    private function visitorGuard(string $scope)
    {
        $key = 'submit_guard:' . $scope . ':' . md5($this->clientIp());
        $hits = (int) Cache::get($key, 0);
        if ($hits >= 10) {
            return $this->fail('提交过于频繁，请稍后再试', 429);
        }
        Cache::set($key, $hits + 1, 60);
        return null;
    }

    /** 按互动开关决定初始状态：antiSpam 命中直接 spam，否则先审后发开则 pending */
    private function initialStatus(string $reviewKey, string $content): string
    {
        $flags = [];
        foreach ($this->configs()['interaction'] ?? [] as $item) {
            if (is_array($item) && isset($item['key'])) {
                $flags[$item['key']] = !empty($item['value']);
            }
        }
        if (!empty($flags['antiSpam']) && $this->isSpam($content)) {
            return 'spam';
        }
        return !empty($flags[$reviewKey]) ? 'pending' : 'approved';
    }

    /** 垃圾规则：敏感词命中或链接堆砌。规则集中在此，便于后续扩展 */
    private function isSpam(string $content): bool
    {
        foreach (['博彩', '赌博', '色情', '加微信', '刷单', '返利', '代开发票', '办证', '兼职日结'] as $word) {
            if (mb_strpos($content, $word) !== false) {
                return true;
            }
        }
        return preg_match_all('/https?:\/\//i', $content) > 2;
    }

    /** 客户端 IP：优先取代理链首段 */
    private function clientIp(): string
    {
        $forwarded = (string) $this->request->header('X-Forwarded-For', '');
        $ip = $forwarded !== '' ? explode(',', $forwarded)[0] : (string) $this->request->ip();
        return mb_substr(trim($ip), 0, 64);
    }

    private function uuid(): string
    {
        return sprintf(
            '%04x%04x-%04x-%04x-%04x-%04x%04x%04x',
            random_int(0, 0xffff), random_int(0, 0xffff),
            random_int(0, 0xffff),
            random_int(0, 0x0fff) | 0x4000,
            random_int(0, 0x3fff) | 0x8000,
            random_int(0, 0xffff), random_int(0, 0xffff), random_int(0, 0xffff)
        );
    }

    private function issueToken(array $user): string
    {
        $now = time();
        return JwtGuard::issue([
            'sub' => $user['id'],
            'username' => $user['username'],
            'role' => $user['role'],
            'iat' => $now,
            'exp' => $now + self::JWT_TTL,
        ]);
    }

    /** 管理员 token 验签：与路由中间件共用 JwtGuard，单次请求内不重复查库 */
    private function verifyToken(string $token): ?array
    {
        return JwtGuard::verifyAdmin($token);
    }

    private function ok(array $data, int $status = 200)
    {
        return json(['code' => 0, 'message' => 'ok', 'data' => $data], $status);
    }

    private function fail(string $message, int $status = 400)
    {
        return json(['code' => $status, 'message' => $message, 'data' => null], $status);
    }

    private function rows(string $table, string $order = ''): array
    {
        $query = Db::name($table);
        if (!in_array($table, self::NO_SOFT_DELETE, true)) {
            $query->whereNull('delete_time');
        }
        $order = $order ?: (self::ORDERS[$table] ?? '');
        if ($order !== '') {
            $query->order($order);
        }
        $list = $query->select()->toArray();
        $rows = array_map(fn($row) => $this->decodeJson($table, $row), $list);
        // 通用资源接口也必须脱敏，避免 password 哈希经 /api/admin_user 泄露
        if ($table === 'admin_user') {
            return array_map(fn($row) => $this->accountView($row), $rows);
        }
        return $rows;
    }

    private function decodeJson(string $table, array $row): array
    {
        foreach (self::JSON_FIELDS[$table] ?? [] as $field) {
            if (!isset($row[$field])) {
                continue;
            }
            $decoded = is_string($row[$field]) ? json_decode($row[$field], true) : $row[$field];
            $row[$field] = $decoded ?? (in_array($field, ['config', 'value'], true) ? new \stdClass() : []);
        }
        return $row;
    }

    private function configs(): array
    {
        $raw = Db::name('config')->column('value', 'name');
        $result = [];
        foreach ($raw as $name => $value) {
            $decoded = json_decode($value, true);
            $result[$name] = $decoded;
        }
        return $result;
    }

    /** 后台身份头像：只取个人资料设置里的 avatar，不读账号表的 avatar */
    private function profileAvatar(): string
    {
        $raw = Db::name('config')->where('name', 'profile')->value('value');
        if (!$raw) {
            return '';
        }
        $profile = json_decode((string) $raw, true);
        return is_array($profile) ? (string) ($profile['avatar'] ?? '') : '';
    }

    /** 高德 Key：后台设置加密入库优先，未配置时回退 .env（兼容旧配置） */
    private function amapKey(): string
    {
        $raw = Db::name('config')->where('name', 'amap')->value('value');
        if ($raw) {
            $stored = json_decode((string) $raw, true);
            if (is_array($stored)) {
                $plain = $this->decryptSecret((string) ($stored['key'] ?? ''), self::SECRET_DOMAIN_AMAP);
                if ($plain !== '') {
                    return $plain;
                }
            }
        }
        return trim((string) env('AMAP_IP_KEY', ''));
    }

    /** 配置表 KV 写入：存在则更新，不存在则补建 */
    private function setConfigValue(string $name, array $value): void
    {
        $json = json_encode($value, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        if (Db::name('config')->where('name', $name)->find()) {
            Db::name('config')->where('name', $name)->update(['value' => $json]);
        } else {
            Db::name('config')->insert([
                'id' => $this->uuid(),
                'name' => $name,
                'value' => $json,
                'update_time' => date('Y-m-d H:i:s'),
            ]);
        }
    }

    /**
     * 站点统计：按业务表实时计算，不再读 bs_config 里的静态快照。
     * 字数统计剥离 Markdown 标记与空白后按 UTF-8 字符计；运行天数从建站时间推算。
     */
    private function statis(array $configs): array
    {
        $count = fn(string $table): int => (int) Db::name($table)->whereNull('delete_time')->count();
        $contents = Db::name('article')->whereNull('delete_time')->column('content');
        $words = 0;
        foreach ($contents as $content) {
            $plain = strip_tags((string) $content);
            $plain = preg_replace('/[#*`>_~|\[\]()!-]/u', '', $plain) ?? '';
            $plain = preg_replace('/\s+/u', '', $plain) ?? '';
            $words += mb_strlen($plain, 'UTF-8');
        }

        $runDays = 0;
        $start = (string) ($configs['site_start_date'] ?? '');
        if ($start !== '') {
            $timestamp = strtotime($start);
            if ($timestamp !== false) {
                $runDays = max(0, (int) floor((time() - $timestamp) / 86400));
            }
        }

        return [
            'articleCount' => $count('article'),
            'commentCount' => $count('comment'),
            'cateCount' => $count('cate'),
            'friendCount' => $count('link'),
            'tagCount' => $count('tag'),
            'totalWords' => $words,
            'runDays' => $runDays,
        ];
    }

    private function camel(array $row): array
    {
        $result = [];
        foreach ($row as $key => $value) {
            $camel = preg_replace_callback('/_([a-zA-Z0-9])/', fn($m) => strtoupper($m[1]), $key);
            $result[$camel] = $value;
        }
        return $result;
    }

    private function mapCate(array $row): array
    {
        return [
            'id' => $row['id'],
            'name' => $row['name'],
            'url' => $row['url'],
            'icon' => $row['icon'],
            'description' => $row['description'],
            'bgLight' => (string) ($row['bg_light'] ?? ''),
            'bgDark' => (string) ($row['bg_dark'] ?? ''),
            'articleCount' => (int) $row['article_count'],
            'order' => (int) $row['sort'],
            'showOnHome' => (int) ($row['show_on_home'] ?? 1) === 1,
        ];
    }

    private function mapTag(array $row): array
    {
        return [
            'id' => $row['id'],
            'name' => $row['name'],
            'color' => $row['color'],
            'articleCount' => (int) $row['article_count'],
        ];
    }

    private function cateTree(array $rows): array
    {
        $items = array_map(fn($row) => $this->mapCate($row), $rows);
        $top = [];
        foreach ($items as $item) {
            $top[$item['id']] = $item;
        }
        foreach ($rows as $row) {
            if (!empty($row['parent_id']) && isset($top[$row['parent_id']])) {
                $top[$row['parent_id']]['children'][] = $top[$row['id']];
                unset($top[$row['id']]);
            }
        }
        return array_values($top);
    }

    private function articles(array $cateMap, array $tagMap): array
    {
        $list = $this->decorateArticles($this->rows('article'), $cateMap, $tagMap);
        // 置顶优先，其次按创建时间倒序：与前台首页/分类页展示顺序保持一致
        usort($list, static function (array $a, array $b): int {
            $top = (int) ($b['isTop'] ?? 0) <=> (int) ($a['isTop'] ?? 0);
            return $top !== 0 ? $top : strcmp((string) ($b['createTime'] ?? ''), (string) ($a['createTime'] ?? ''));
        });
        return $list;
    }

    /** $public=true 只返回已通过审核的顶层评论及其通过审核的子评论 */
    private function comments(bool $public = false): array
    {
        $rows = $this->rows('comment');
        if ($public) {
            $rows = array_values(array_filter($rows, fn($row) => ($row['status'] ?? 'approved') === 'approved'));
        }
        $items = array_map(fn($row) => $this->camel($row), $rows);
        $byParent = [];
        foreach ($items as $item) {
            $byParent[$item['parentId'] ?: ''][] = $item;
        }
        foreach ($items as &$item) {
            $item['children'] = $byParent[$item['id']] ?? [];
        }
        unset($item);
        return array_values(array_filter($items, fn($item) => !$item['parentId']));
    }

    private function records(): array
    {
        $commentRows = $this->rows('record_comment');
        $byRecord = [];
        foreach ($commentRows as $row) {
            $byRecord[$row['record_id']][] = $this->camel($row);
        }
        $list = [];
        foreach ($this->rows('record') as $row) {
            $item = $this->camel($row);
            $item['comments'] = $byRecord[$row['id']] ?? [];
            $list[] = $item;
        }
        return $list;
    }

    private function albums(): array
    {
        $photoRows = $this->rows('photo');
        $byAlbum = [];
        foreach ($photoRows as $row) {
            $byAlbum[$row['album_id']][] = $this->camel($row);
        }
        $list = [];
        foreach ($this->rows('album') as $row) {
            $item = $this->camel($row);
            $item['photos'] = $byAlbum[$row['id']] ?? [];
            $list[] = $item;
        }
        return $list;
    }

    /** 前台只读数据：仅返回审核通过的记录，避免后台待审/垃圾内容泄露到前台 */
    private function publicRows(string $table): array
    {
        return array_values(array_filter(
            $this->simple($table),
            fn($row) => ($row['status'] ?? 'approved') === 'approved'
        ));
    }

    private function simple(string $table): array
    {
        if ($table === 'sponsor_tier') {
            return array_map(function ($row) {
                $item = $this->camel($row);
                $item['hot'] = !empty($item['isHot']);
                return $item;
            }, $this->rows($table));
        }
        if ($table === 'sponsor_record') {
            // url 已改为真实列；历史记录网址仍存在 bs_config.sponsor_urls，url 为空时按 id 兼容回填
            $urls = $this->configs()['sponsor_urls'] ?? [];
            $urls = is_array($urls) ? $urls : [];
            return array_map(function ($row) use ($urls) {
                $item = $this->camel($row);
                if (empty($item['url'])) {
                    $id = (string) ($item['id'] ?? '');
                    if (isset($urls[$id])) {
                        $item['url'] = (string) $urls[$id];
                    }
                }
                return $item;
            }, $this->rows($table));
        }
        return array_map(fn($row) => $this->camel($row), $this->rows($table));
    }

    private function echoes(): array
    {
        return array_map(fn($row) => $this->camel($row), $this->rows('echo'));
    }

    private function about(): array
    {
        $map = [
            'info_one' => 'infoOne',
            'info_two' => 'infoTwo',
            'character' => 'characterList',
            'mbti' => 'mbti',
            'goals' => 'goalList',
            'technology' => 'technologyList',
            'projects' => 'projectList',
            'map_markers' => 'mapMarkers',
        ];
        $result = [];
        foreach ($this->rows('about_section') as $row) {
            if (isset($map[$row['section']])) {
                $result[$map[$row['section']]] = $row['value'];
            }
        }
        return $result;
    }

    private function resume(): array
    {
        $map = [
            'personal_info' => 'personalInfo',
            'advantages' => 'advantages',
            'skills' => 'skills',
            'work' => 'workExperience',
            'projects' => 'projects',
            'education' => 'education',
            'links' => 'links',
        ];
        $result = [];
        foreach ($this->rows('resume') as $row) {
            if (isset($map[$row['section']])) {
                $result[$map[$row['section']]] = $row['value'];
            }
        }
        return $result;
    }

    private function adminData(): array
    {
        $configs = $this->configs();
        return [
            'adminStats' => $this->adminStats(),
            'trafficTrend' => $this->trafficTrend(),
            'categoryDistribution' => $this->categoryDistribution(),
            'adminArticles' => $this->adminArticles(),
            'adminCategories' => $this->adminCategories(),
            'adminTags' => $this->adminTags(),
            'adminComments' => $this->adminComments(),
            'adminMessages' => $this->adminMessages(),
            'adminAlbums' => $this->adminAlbums(),
            'adminLinks' => $this->adminLinks(),
            'adminVisitors' => $this->adminVisitors(),
            'adminActivities' => $this->adminActivities(),
            'adminSettings' => $this->adminSettings($configs),
            'adminAiSettings' => $this->aiSettingsView($configs),
        ];
    }

    private function adminStats(): array
    {
        $articles = $this->articleRows();
        return [
            ['key' => 'articles', 'label' => '文章总数', 'value' => count($articles), 'delta' => '', 'unit' => '篇', 'icon' => 'ri-file-list-3-line'],
            ['key' => 'comments', 'label' => '评论总数', 'value' => count($this->comments()), 'delta' => '', 'unit' => '条', 'icon' => 'ri-chat-3-line'],
            ['key' => 'views', 'label' => '累计浏览', 'value' => array_sum(array_column($articles, 'readCount')), 'delta' => '', 'unit' => '', 'icon' => 'ri-eye-line'],
            ['key' => 'messages', 'label' => '留言总数', 'value' => count($this->rows('wall')), 'delta' => '', 'unit' => '条', 'icon' => 'ri-message-3-line'],
        ];
    }

    /**
     * 记录当日访问：浏览量每次请求 +1，访客数按当日 IP 去重。
     * 统计失败不影响业务接口；旧库未建表时同样静默跳过。
     */
    private function recordDailyTraffic(): void
    {
        try {
            $date = date('Y-m-d');
            $ipHash = md5($this->clientIp());
            $now = date('Y-m-d H:i:s');

            $daily = Db::name('traffic_daily')->where('stat_date', $date)->find();
            if (!$daily) {
                Db::name('traffic_daily')->insert([
                    'id' => $this->uuid(),
                    'stat_date' => $date,
                    'views' => 0,
                    'visits' => 0,
                    'create_time' => $now,
                ]);
            }
            Db::name('traffic_daily')->where('stat_date', $date)->inc('views')->update();

            $seen = Db::name('traffic_daily_visit')
                ->where('stat_date', $date)->where('ip_hash', $ipHash)->find();
            if (!$seen) {
                try {
                    Db::name('traffic_daily_visit')->insert([
                        'id' => $this->uuid(),
                        'stat_date' => $date,
                        'ip_hash' => $ipHash,
                        'create_time' => $now,
                    ]);
                    Db::name('traffic_daily')->where('stat_date', $date)->inc('visits')->update();
                } catch (\Throwable) {
                    // 唯一索引冲突：并发下同一访客重复命中，不计重复访客
                }
            }
        } catch (\Throwable) {
            // 埋点失败不影响业务
        }
    }

    /** 按日聚合：返回最近 days 天（含无数据的补零日），供趋势图按天展示 */
    private function trafficDaily(int $days = 30): array
    {
        $days = max(1, min(366, $days));
        $end = new \DateTimeImmutable('today');
        $start = $end->modify('-' . ($days - 1) . ' days');
        try {
            $rows = Db::name('traffic_daily')
                ->where('stat_date', '>=', $start->format('Y-m-d'))
                ->where('stat_date', '<=', $end->format('Y-m-d'))
                ->order('stat_date asc')
                ->select()->toArray();
        } catch (\Throwable) {
            $rows = [];
        }
        $map = [];
        foreach ($rows as $row) {
            $map[(string) $row['stat_date']] = $row;
        }
        $result = [];
        for ($i = 0; $i < $days; $i++) {
            $date = $start->modify('+' . $i . ' days')->format('Y-m-d');
            $row = $map[$date] ?? null;
            $result[] = [
                'date' => substr($date, 5),
                'views' => (int) ($row['views'] ?? 0),
                'visits' => (int) ($row['visits'] ?? 0),
            ];
        }
        return $result;
    }

    private function trafficTrend(): array
    {
        // 以 traffic_stat 为准（若埋点写入过）；空缺月份用真实业务数据补齐，避免整图空白
        $months = [];
        foreach ($this->rows('traffic_stat', 'stat_month asc') as $row) {
            $months[(string) $row['stat_month']] = [
                'views' => (int) $row['views'],
                'visits' => (int) $row['visits'],
            ];
        }

        // 浏览量：文章 read_count 按发布月份归属
        foreach ($this->rows('article') as $article) {
            $month = substr((string) ($article['create_time'] ?? ''), 0, 7);
            if ($month === '') {
                continue;
            }
            $months[$month]['views'] = ($months[$month]['views'] ?? 0) + (int) ($article['read_count'] ?? 0);
        }
        // 访客数：按注册月份统计去重 IP 的访客
        $visitorIps = [];
        foreach ($this->rows('visitor') as $visitor) {
            $month = substr((string) ($visitor['create_time'] ?? ''), 0, 7);
            if ($month === '') {
                continue;
            }
            $visitorIps[$month][$visitor['ip_hash']] = true;
        }
        foreach ($visitorIps as $month => $ips) {
            $months[$month]['visits'] = ($months[$month]['visits'] ?? 0) + count($ips);
        }

        ksort($months);
        return array_map(
            fn($month, $stat) => [
                'month' => substr((string) $month, 5),
                // 浏览量下限为访客数：每个访客至少产生一次浏览，避免曲线倒挂
                'views' => max((int) ($stat['views'] ?? 0), (int) ($stat['visits'] ?? 0)),
                'visits' => (int) ($stat['visits'] ?? 0),
            ],
            array_keys($months),
            array_values($months)
        );
    }

    private function categoryDistribution(): array
    {
        return array_map(
            fn($cate) => ['name' => $cate['name'], 'value' => (int) $cate['article_count']],
            $this->rows('cate')
        );
    }

    private function adminActivities(): array
    {
        $items = [];
        // 后台操作日志：一旦有写入即优先展示
        foreach ($this->rows('admin_log', 'create_time desc') as $row) {
            $items[] = [
                'id' => (string) $row['id'],
                'type' => (string) ($row['type'] ?? 'system'),
                'action' => (string) ($row['action'] ?? ''),
                'target' => (string) ($row['target'] ?? ''),
                'time' => (string) ($row['create_time'] ?? ''),
            ];
        }

        // 业务事件兜底：让动态栏在没有操作日志时也展示真实发生的事
        foreach ($this->rows('article') as $article) {
            $items[] = [
                'id' => 'article-' . $article['id'],
                'type' => 'article',
                'action' => '发布了文章',
                'target' => (string) ($article['title'] ?? ''),
                'time' => (string) ($article['create_time'] ?? ''),
            ];
        }
        foreach ($this->rows('comment') as $comment) {
            if (($comment['status'] ?? 'approved') !== 'approved') {
                continue;
            }
            $items[] = [
                'id' => 'comment-' . $comment['id'],
                'type' => 'comment',
                'action' => '发表了评论',
                'target' => mb_substr((string) ($comment['content'] ?? ''), 0, 40),
                'time' => (string) ($comment['create_time'] ?? ''),
            ];
        }
        foreach ($this->rows('wall') as $wall) {
            $items[] = [
                'id' => 'message-' . $wall['id'],
                'type' => 'message',
                'action' => '留下了留言',
                'target' => mb_substr((string) ($wall['content'] ?? ''), 0, 40),
                'time' => (string) ($wall['create_time'] ?? ''),
            ];
        }
        foreach ($this->rows('link') as $link) {
            $items[] = [
                'id' => 'link-' . $link['id'],
                'type' => 'link',
                'action' => '提交了友链',
                'target' => (string) ($link['name'] ?? ''),
                'time' => (string) ($link['create_time'] ?? ''),
            ];
        }

        usort($items, fn($a, $b) => strcmp($b['time'], $a['time']));
        return array_slice($items, 0, 8);
    }

    private function adminArticles(): array
    {
        return array_map(fn($article) => $this->adminArticle($article), $this->articleRows());
    }

    private function adminArticle(array $article): array
    {
        return [
            'id' => $article['id'],
            'title' => $article['title'],
            'content' => $article['content'] ?? '',
            'cover' => $article['cover'] ?? '',
            'seoDescription' => $article['seoDescription'] ?? '',
            'keywords' => $article['keywords'] ?? '',
            // 后台回填用原始 config：付费链接的真实地址不能对前台下发，但编辑必须可见
            'resource' => $this->adminResource($article),
            'category' => $article['cateList'][0]['name'] ?? '',
            'tags' => array_column($article['tagList'], 'name'),
            'author' => $article['author'] ?? '',
            'status' => $article['status'],
            'views' => (int) ($article['readCount'] ?? 0),
            'likes' => (int) ($article['likeCount'] ?? 0),
            'comments' => (int) ($article['commentCount'] ?? 0),
            'date' => substr($article['createTime'], 0, 10),
            'top' => !empty($article['isTop']),
        ];
    }

    private function adminCategories(): array
    {
        return array_map(fn($row) => $this->adminCate($row), $this->rows('cate'));
    }

    private function adminTags(): array
    {
        return array_map(fn($tag) => [
            'id' => $tag['id'],
            'name' => $tag['name'],
            'slug' => $tag['name'],
            'count' => $tag['articleCount'],
            'heat' => $tag['articleCount'],
        ], $this->tagList());
    }

    private function adminComments(): array
    {
        $articleTitles = array_column($this->articleRows(), 'title', 'id');
        $result = [];
        foreach ($this->flattenComments($this->comments()) as $comment) {
            $result[] = [
                'id' => $comment['id'],
                'author' => $comment['nickname'],
                'article' => $articleTitles[$comment['articleId']] ?? '',
                'content' => $comment['content'],
                'date' => $comment['createTime'],
                'status' => $comment['status'],
                'ip' => $comment['address'] ?? '',
            ];
        }
        return $result;
    }

    private function adminMessages(): array
    {
        return array_map(fn($wall) => [
            'id' => $wall['id'],
            'name' => $wall['name'],
            'content' => $wall['content'],
            'date' => $wall['createTime'],
            'status' => $wall['status'] ?? 'approved',
        ], $this->simple('wall'));
    }

    private function adminAlbums(): array
    {
        return array_map(fn($album) => [
            'id' => $album['id'],
            'name' => $album['name'],
            'desc' => $album['description'],
            'cover' => $album['cover'],
            'photos' => count($album['photos']),
            'date' => substr($album['createTime'], 0, 10),
            'status' => 'active',
        ], $this->albums());
    }

    private function adminLinks(): array
    {
        return array_map(fn($link) => [
            'id' => $link['id'],
            'name' => $link['name'],
            'url' => $link['url'],
            'desc' => $link['description'],
            'status' => in_array($link['status'] ?? '', ['approved', 'pending', 'spam'], true) ? $link['status'] : 'approved',
            'date' => substr((string) $link['createTime'], 0, 10),
        ], $this->simple('link'));
    }

    /** 后台访客档案：仅输出真实字段，IP 哈希截断展示，坐标缺失留空由前端显示占位 */
    private function adminVisitors(): array
    {
        return array_map(fn($row) => [
            'id' => (string) $row['id'],
            'username' => (string) ($row['username'] ?? ''),
            'nickname' => (string) ($row['nickname'] ?? ''),
            'avatar' => (string) ($row['avatar'] ?? ''),
            'ipHash' => substr((string) ($row['ip_hash'] ?? ''), 0, 8),
            'longitude' => $row['longitude'] ?? null,
            'latitude' => $row['latitude'] ?? null,
            'createTime' => (string) ($row['create_time'] ?? ''),
            'updateTime' => (string) ($row['update_time'] ?? ''),
        ], $this->rows('visitor', 'create_time desc'));
    }

    /** 后台支付订单列表：按创建时间倒序，关联文章标题与访客账号 */
    private function adminPaymentOrders(): array
    {
        $titles = Db::name('article')->column('title', 'id');
        $visitors = Db::name('visitor')->column('username', 'id');
        $list = [];
        foreach ($this->rows('payment_order', 'create_time desc') as $row) {
            $list[] = [
                'id' => (string) $row['id'],
                'orderNo' => (string) $row['order_no'],
                'articleId' => (string) $row['article_id'],
                'articleTitle' => (string) ($titles[$row['article_id']] ?? ''),
                'resourceKey' => (string) $row['resource_key'],
                'visitorId' => (string) $row['visitor_id'],
                'visitor' => (string) ($visitors[$row['visitor_id']] ?? ''),
                'amountCent' => (int) $row['amount_cent'],
                'channel' => (string) $row['channel'],
                'status' => (string) $row['status'],
                'tradeNo' => (string) $row['trade_no'],
                'paidTime' => $row['paid_time'] ? (string) $row['paid_time'] : '',
                'createTime' => (string) $row['create_time'],
            ];
        }
        return $list;
    }

    private function adminSettings(array $configs): array
    {
        $theme = $configs['theme'] ?? [];
        return [
            [
                'key' => 'display', 'label' => '显示设置', 'en' => 'DISPLAY',
                'items' => [
                    ['key' => 'dark', 'label' => '默认深色主题', 'type' => 'switch', 'value' => (bool) ($theme['dark'] ?? false)],
                    ['key' => 'themeTransition', 'label' => '主题切换过渡', 'type' => 'switch', 'value' => (bool) ($theme['transition'] ?? true)],
                    ['key' => 'fullImage', 'label' => '首页轮播全屏', 'type' => 'switch', 'value' => (bool) ($theme['fullImage'] ?? false)],
                    ['key' => 'pageSize', 'label' => '首页文章数（桌面）', 'type' => 'number', 'value' => (int) ($theme['pageSize'] ?? 5), 'hint' => '首页「最新文章」桌面端展示条数，范围 1–20', 'min' => 1, 'max' => 20],
                    ['key' => 'mobilePageSize', 'label' => '首页文章数（移动端）', 'type' => 'number', 'value' => (int) ($theme['mobilePageSize'] ?? 5), 'hint' => '首页「最新文章」移动端展示条数，范围 1–20', 'min' => 1, 'max' => 20],
                    ['key' => 'listPageSize', 'label' => '列表分页条数', 'type' => 'number', 'value' => (int) ($theme['listPageSize'] ?? 8), 'hint' => '分类页 / 标签页 / 后台列表每页条数，范围 1–50', 'min' => 1, 'max' => 50],
                ],
            ],
            [
                'key' => 'interaction', 'label' => '互动设置', 'en' => 'INTERACTION',
                'items' => array_map(fn($item) => [
                    'key' => $item['key'], 'label' => $item['label'], 'type' => $item['type'], 'value' => $item['value'],
                ], $configs['interaction'] ?? []),
            ],
            [
                'key' => 'watermark', 'label' => '图片水印', 'en' => 'WATERMARK',
                'items' => (function () use ($configs) {
                    $wm = $this->watermarkConfig($configs);
                    $textOnly = ['key' => 'type', 'value' => 'text'];
                    $imageOnly = ['key' => 'type', 'value' => 'image'];
                    return [
                        ['key' => 'enabled', 'label' => '启用图片水印', 'type' => 'switch', 'value' => $wm['enabled'], 'hint' => '页面内嵌图片始终直出原图；只有单独打开图片链接时才叠加'],
                        [
                            'key' => 'type', 'label' => '水印类型', 'type' => 'select', 'value' => $wm['type'],
                            'options' => [
                                ['label' => '文字水印', 'value' => 'text'],
                                ['label' => '图片水印', 'value' => 'image'],
                            ],
                        ],
                        [
                            'key' => 'text', 'label' => '水印文字', 'type' => 'text',
                            'value' => $wm['text'], 'hint' => '中文字体需按 README 安装，留空则不叠字',
                            'visibleWhen' => $textOnly,
                        ],
                        [
                            'key' => 'image', 'label' => '水印图片', 'type' => 'image',
                            'value' => $wm['image'],
                            'hint' => 'PNG 透明背景效果最佳；上传后点底部「保存配置」生效',
                            'visibleWhen' => $imageOnly,
                        ],
                        [
                            'key' => 'imageWidth', 'label' => '水印图宽度', 'type' => 'number',
                            'value' => $wm['imageWidth'], 'min' => 16, 'max' => 600,
                            'hint' => '像素，等比缩放；建议不超过原图宽度的三分之一',
                            'visibleWhen' => $imageOnly,
                        ],
                        [
                            'key' => 'mode', 'label' => '水印模式', 'type' => 'select', 'value' => $wm['mode'],
                            'options' => [
                                ['label' => '平铺整图', 'value' => 'tile'],
                                ['label' => '单处水印', 'value' => 'single'],
                            ],
                        ],
                        [
                            'key' => 'position', 'label' => '单处位置', 'type' => 'select', 'value' => $wm['position'],
                            'options' => [
                                ['label' => '左上', 'value' => 'top-left'],
                                ['label' => '右上', 'value' => 'top-right'],
                                ['label' => '居中', 'value' => 'center'],
                                ['label' => '左下', 'value' => 'bottom-left'],
                                ['label' => '右下', 'value' => 'bottom-right'],
                            ],
                            'hint' => '仅在「单处水印」模式下生效',
                        ],
                        [
                            'key' => 'fontSize', 'label' => '字号', 'type' => 'number',
                            'value' => $wm['fontSize'], 'min' => 10, 'max' => 72,
                            'visibleWhen' => $textOnly,
                        ],
                        [
                            'key' => 'opacity', 'label' => '浓度', 'type' => 'number',
                            'value' => $wm['opacity'], 'min' => 5, 'max' => 80,
                            'hint' => '5–80，数值越大越明显；文字与图片水印通用',
                        ],
                        [
                            'key' => 'color', 'label' => '颜色', 'type' => 'color',
                            'value' => $wm['color'], 'visibleWhen' => $textOnly,
                        ],
                    ];
                })(),
            ],
        ];
    }

    private function articleRows(): array
    {
        $cateRows = $this->rows('cate');
        $tagRows = $this->rows('tag');
        return $this->articles(array_column($cateRows, null, 'id'), array_column($tagRows, null, 'id'));
    }

    /** 文章分页：按筛选条件在数据库层 LIMIT，不再一次性返回全站文章 */
    private function articleListSection(array $params): array
    {
        $page = max(1, min(100000, (int) ($params['page'] ?? 1)));
        $pageSize = max(1, min(100, (int) ($params['pageSize'] ?? 10)));
        $query = $this->articleQuery($params);
        $total = (clone $query)->count();
        $totalPages = $total > 0 ? (int) ceil($total / $pageSize) : 0;
        if ($page > $totalPages && $totalPages > 0) {
            $page = $totalPages;
        }

        $rows = (clone $query)
            ->order('is_top desc, create_time desc')
            ->page($page, $pageSize)
            ->select()
            ->toArray();
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');

        return [
            'articleList' => $this->decorateArticles($rows, $cateMap, $tagMap),
            'articlePagination' => [
                'page' => $page,
                'pageSize' => $pageSize,
                'total' => (int) $total,
                'totalPages' => $totalPages,
            ],
        ];
    }

    /** 单篇文章 + 按置顶/时间顺序的上一篇/下一篇，避免详情页拉全量列表 */
    private function articleDetailSection(array $params): array
    {
        $id = trim((string) ($params['id'] ?? ''));
        if ($id === '') {
            return ['articleDetail' => null, 'articlePrev' => null, 'articleNext' => null];
        }
        $row = $this->findArticleRow($id);
        if (!$row) {
            return ['articleDetail' => null, 'articlePrev' => null, 'articleNext' => null];
        }
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');
        $detail = $this->decorateArticles([$row], $cateMap, $tagMap)[0] ?? null;

        return [
            'articleDetail' => $detail,
            'articlePrev' => $this->articleNeighbor($row, 'prev', $cateMap, $tagMap),
            'articleNext' => $this->articleNeighbor($row, 'next', $cateMap, $tagMap),
        ];
    }

    /** 随机推荐：数据库随机取若干条，前端不再按全量列表本地洗牌 */
    private function articleRandomSection(array $params): array
    {
        $size = max(1, min(20, (int) ($params['size'] ?? 6)));
        $query = Db::name('article')->whereNull('delete_time');
        $excludeId = trim((string) ($params['excludeId'] ?? ''));
        if ($excludeId !== '') {
            $query->where('id', '<>', $excludeId);
        }
        $rows = $query->orderRaw('RAND()')->limit($size)->select()->toArray();
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');

        return ['articleRandomList' => $this->decorateArticles($rows, $cateMap, $tagMap)];
    }

    /** 热门文章：按阅读数倒序限条返回，侧栏不再依赖全量文章本地排序 */
    private function articleHotSection(array $params): array
    {
        $size = max(1, min(20, (int) ($params['size'] ?? 5)));
        $rows = Db::name('article')
            ->whereNull('delete_time')
            ->order('read_count desc')
            ->limit($size)
            ->select()
            ->toArray();
        $cateMap = array_column($this->rows('cate'), null, 'id');
        $tagMap = array_column($this->rows('tag'), null, 'id');

        return ['articleHotList' => $this->decorateArticles($rows, $cateMap, $tagMap)];
    }

    /** 按月归档：只取归档所需字段，不把正文列表下发到页面 */
    private function articleArchive(): array
    {
        $rows = Db::name('article')
            ->whereNull('delete_time')
            ->field('id, title, create_time, content')
            ->order('create_time desc')
            ->select()
            ->toArray();
        $groups = [];
        foreach ($rows as $row) {
            $key = substr((string) ($row['create_time'] ?? ''), 0, 7);
            if ($key === '' || strlen($key) < 7) {
                continue;
            }
            if (!isset($groups[$key])) {
                $groups[$key] = [
                    'year' => (int) substr($key, 0, 4),
                    'month' => (int) substr($key, 5, 2),
                    'label' => substr($key, 0, 4) . ' 年 ' . substr($key, 5, 2) . ' 月',
                    'words' => 0,
                    'articles' => [],
                ];
            }
            $content = (string) ($row['content'] ?? '');
            $groups[$key]['words'] += mb_strlen((string) preg_replace('/\s+/u', '', $content));
            $groups[$key]['articles'][] = [
                'id' => (string) $row['id'],
                'title' => (string) ($row['title'] ?? ''),
                'createTime' => (string) ($row['create_time'] ?? ''),
            ];
        }
        return array_values($groups);
    }

    /** 文章日历热力图：按创建日期聚合，只下发日期与数量 */
    private function articleCalendar(): array
    {
        $rows = Db::name('article')->whereNull('delete_time')->field('create_time')->select()->toArray();
        $counts = [];
        foreach ($rows as $row) {
            $date = substr((string) ($row['create_time'] ?? ''), 0, 10);
            if ($date === '') {
                continue;
            }
            $counts[$date] = ($counts[$date] ?? 0) + 1;
        }
        $result = [];
        foreach ($counts as $date => $count) {
            $result[] = ['date' => $date, 'count' => $count];
        }
        return $result;
    }

    /** 文章列表公共筛选：分类/标签/关键词/首页可见/排除当前文章 */
    private function articleQuery(array $params)
    {
        $query = Db::name('article')->whereNull('delete_time');
        if (!empty($params['home'])) {
            $query->where('status', '<>', 'no_home');
        }
        if (($params['cateId'] ?? '') !== '') {
            $ids = Db::name('article_cate')->where('cate_id', (string) $params['cateId'])->column('article_id');
            $query->whereIn('id', $ids ?: ['__none__']);
        }
        if (($params['tagId'] ?? '') !== '') {
            $ids = Db::name('article_tag')->where('tag_id', (string) $params['tagId'])->column('article_id');
            $query->whereIn('id', $ids ?: ['__none__']);
        }
        if (($params['excludeId'] ?? '') !== '') {
            $query->where('id', '<>', (string) $params['excludeId']);
        }
        if (trim((string) ($params['keyword'] ?? '')) !== '') {
            $keyword = trim((string) $params['keyword']);
            $like = '%' . addcslashes($keyword, '%_') . '%';
            $tagIds = Db::name('tag')->whereLike('name', $like)->column('id');
            $tagArticleIds = $tagIds
                ? Db::name('article_tag')->whereIn('tag_id', $tagIds)->column('article_id')
                : [];
            $query->where(function ($q) use ($like, $tagArticleIds) {
                $q->whereLike('title', $like)
                    ->whereLike('abstract', $like, 'OR')
                    ->whereOr('id', 'in', $tagArticleIds ?: ['__none__']);
            });
        }
        return $query;
    }

    /** 置顶优先、时间倒序下的相邻文章；方向与列表索引 prev/next 保持一致 */
    private function articleNeighbor(array $row, string $direction, array $cateMap, array $tagMap): ?array
    {
        $top = (int) ($row['is_top'] ?? 0);
        $time = (string) ($row['create_time'] ?? '');
        $query = Db::name('article')->whereNull('delete_time')->where('id', '<>', $row['id']);
        if ($direction === 'prev') {
            $query->whereRaw('(is_top > ? OR (is_top = ? AND create_time > ?))', [$top, $top, $time])
                ->order('is_top asc, create_time asc');
        } else {
            $query->whereRaw('(is_top < ? OR (is_top = ? AND create_time < ?))', [$top, $top, $time])
                ->order('is_top desc, create_time desc');
        }
        $neighbor = $query->find();
        if (!$neighbor) {
            return null;
        }
        $neighbor = is_array($neighbor) ? $neighbor : $neighbor->toArray();
        return $this->decorateArticles([$neighbor], $cateMap, $tagMap)[0] ?? null;
    }

    /** 给文章行补分类、标签、评论数与资源信息；供全量/分页/详情共用 */
    private function decorateArticles(array $rows, array $cateMap, array $tagMap): array
    {
        if (!$rows) {
            return [];
        }
        $ids = array_column($rows, 'id');
        $catesByArticle = [];
        foreach (Db::name('article_cate')->whereIn('article_id', $ids)->select()->toArray() as $link) {
            $catesByArticle[$link['article_id']][] = $link['cate_id'];
        }
        $tagsByArticle = [];
        foreach (Db::name('article_tag')->whereIn('article_id', $ids)->select()->toArray() as $link) {
            $tagsByArticle[$link['article_id']][] = $link['tag_id'];
        }
        $commentCounts = [];
        foreach (Db::name('comment')
            ->whereNull('delete_time')
            ->where('status', 'approved')
            ->whereIn('article_id', $ids)
            ->field('article_id, COUNT(*) AS cnt')
            ->group('article_id')
            ->select()
            ->toArray() as $row) {
            $commentCounts[$row['article_id']] = (int) $row['cnt'];
        }

        $list = [];
        foreach ($rows as $row) {
            $item = $this->camel($this->decodeJson('article', $row));
            $item['commentCount'] = $commentCounts[$row['id']] ?? 0;
            $config = is_array($item['config'] ?? null) ? $item['config'] : (array) ($item['config'] ?? []);
            $item['seoDescription'] = trim((string) ($config['seoDescription'] ?? ''));
            $item['keywords'] = trim((string) ($config['keywords'] ?? ''));
            $resource = $config['resource'] ?? null;
            $item['resource'] = is_array($resource) ? $this->publicResource($resource) : null;
            $item['cateList'] = [];
            foreach ($catesByArticle[$row['id']] ?? [] as $cateId) {
                if (isset($cateMap[$cateId])) {
                    $item['cateList'][] = $this->mapCate($cateMap[$cateId]);
                }
            }
            $item['tagList'] = [];
            foreach ($tagsByArticle[$row['id']] ?? [] as $tagId) {
                if (isset($tagMap[$tagId])) {
                    $item['tagList'][] = $this->mapTag($tagMap[$tagId]);
                }
            }
            $list[] = $item;
        }
        return $list;
    }

    /** 后台资源输出：从原始 config 还原，付费链接等敏感字段对编辑可见 */
    private function adminResource(array $article): ?array
    {
        $config = $article['config'] ?? null;
        $config = is_array($config) ? $config : (array) $config;
        $resource = $config['resource'] ?? null;
        if (!is_array($resource)) {
            return null;
        }
        $kind = ($resource['kind'] ?? 'file') === 'link' ? 'link' : 'file';
        $key = (string) ($resource['key'] ?? '');
        return [
            'kind' => $kind,
            'mode' => (string) ($resource['mode'] ?? ''),
            'key' => $key,
            'name' => (string) ($resource['name'] ?? ''),
            'size' => (int) ($resource['size'] ?? 0),
            'amountCent' => (int) ($resource['amountCent'] ?? 0),
            'link' => $kind === 'link' ? (string) ($resource['link'] ?? '') : '',
            'url' => '/api/article/resource/' . $key,
        ];
    }

    /** 前台资源输出：付费链接不下发真实地址，购买后凭 token 走解锁接口获取 */
    private function publicResource(array $resource): array
    {
        $kind = ($resource['kind'] ?? 'file') === 'link' ? 'link' : 'file';
        $mode = (string) ($resource['mode'] ?? '');
        $key = (string) ($resource['key'] ?? '');
        $item = [
            'kind' => $kind,
            'mode' => $mode,
            'key' => $key,
            'name' => (string) ($resource['name'] ?? ''),
            'size' => (int) ($resource['size'] ?? 0),
            'amountCent' => (int) ($resource['amountCent'] ?? 0),
            'url' => '/api/article/resource/' . $key,
        ];
        if ($kind === 'link') {
            $item['link'] = $mode === 'paid' ? '' : (string) ($resource['link'] ?? '');
        }
        return $item;
    }

    private function tagList(): array
    {
        return array_values(array_map(fn($t) => $this->mapTag($t), $this->rows('tag')));
    }

    /** 统一个人资料：profile 是唯一数据源，同步覆盖各展示位 */
    private function profileData(array $configs): array
    {
        $profile = $configs['profile'] ?? [];
        $webConfig = $configs['web_config'] ?? [];
        $about = $this->about();
        $resumeData = $this->resume();

        foreach (['name', 'avatar', 'role', 'location', 'email', 'bio'] as $key) {
            if (isset($profile[$key])) {
                $webConfig[$key] = $profile[$key];
            }
        }
        // about_section 被清空时仍用个人资料兜底生成个人卡，/my 不应整页空白
        if (!isset($about['infoOne']) || !is_array($about['infoOne'])) {
            $about['infoOne'] = [];
        }
        foreach (['name', 'avatar', 'signature', 'tags'] as $key) {
            if (isset($profile[$key])) {
                $about['infoOne'][$key] = $profile[$key];
            }
        }
        if (empty($about['infoOne']['social']) && !empty($webConfig['social']) && is_array($webConfig['social'])) {
            $about['infoOne']['social'] = $webConfig['social'];
        }
        // 简历 personal_info 从未在后台落库时也用个人资料兜底生成，否则 /resume 的 resume-hero 全空。
        // 字段级合并：后台填过的简历字段优先，个人资料只补齐空值。
        if (!isset($resumeData['personalInfo']) || !is_array($resumeData['personalInfo'])) {
            $resumeData['personalInfo'] = [];
        }
        $personal = &$resumeData['personalInfo'];
        if (!isset($personal['contact']) || !is_array($personal['contact'])) {
            $personal['contact'] = [];
        }
        foreach (['title', 'name', 'age', 'location', 'avatar'] as $key) {
            if (isset($profile[$key]) && ($personal[$key] ?? '') === '') {
                $personal[$key] = $profile[$key];
            }
        }
        foreach (['email', 'github', 'phone'] as $key) {
            if (isset($profile[$key]) && ($personal['contact'][$key] ?? '') === '') {
                $personal['contact'][$key] = $profile[$key];
            }
        }
        unset($personal);

        return ['profile' => $profile, 'webConfig' => $webConfig, 'about' => $about, 'resumeData' => $resumeData];
    }

    private function flattenComments(array $comments): array
    {
        $result = [];
        foreach ($comments as $comment) {
            $result[] = $comment;
            foreach ($comment['children'] ?? [] as $child) {
                $result[] = $child;
            }
        }
        return $result;
    }
}
