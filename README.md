# BitSpark Blog API 宝塔面板部署

以下以 Linux 宝塔面板 + Nginx + MySQL 为例，站点根目录按 `/www/wwwroot/bitspark` 说明。

## 1. 安装环境

在宝塔「软件商店」安装：

- **Nginx**（或 Apache，二选一）
- **PHP 8.0+**（推荐 8.1 / 8.2），在 PHP 设置 → 安装扩展中启用 `pdo_mysql`、`mbstring`、`curl`、`openssl`、`fileinfo`、`gd`（图片水印需要）
- **MySQL 5.7+**（或 MariaDB 10.5+），字符集统一 `utf8mb4`
- **Composer**（用于安装后端依赖；若已本地安装好 `vendor` 并一并上传，可跳过）

前端源码改动后重新构建需要 Node.js 18+ 与 pnpm；仅部署现有仓库可跳过，后端仓库 `public/dist` 已附带构建产物。

## 2. 上传代码与安装依赖

把 `backend-thinkphp` 整个目录内容上传到 `/www/wwwroot/bitspark`，确认以下文件存在：

```text
/www/wwwroot/bitspark/
├── .env                 ← 下一步创建
├── app/  config/  route/  database/  vendor/
└── public/
    ├── index.php        ← Web 入口
    ├── dist/index.html  ← 前端首页产物
    └── uploads/         ← 上传目录
```

`vendor/` 未提交到 Git，需在宝塔终端执行（PHP CLI 版本需与站点一致）：

```bash
cd /www/wwwroot/bitspark
composer install --no-dev --optimize-autoloader
```

## 3. 创建数据库并导入

宝塔 →「数据库」→「添加数据库」：数据库名 `bitspark`，用户名/密码自定义，字符集选 `utf8mb4` / `utf8mb4_unicode_ci`。

点该数据库的「导入」，上传 `database/bitspark.sql`。脚本当前仅含表结构，不含种子数据，导入后需自行初始化管理员账号与站点配置。

## 4. 配置 .env

在项目根目录 `/www/wwwroot/bitspark/.env` 创建配置（宝塔文件管理器新建，或终端 `nano .env`）：

```ini
APP_DEBUG = false

DB_TYPE = mysql
DB_HOST = 127.0.0.1
DB_NAME = bitspark
DB_USER = bitspark
DB_PASS = 换成数据库密码
DB_PORT = 3306
DB_CHARSET = utf8mb4
DB_PREFIX = bs_
JWT_SECRET = 用 openssl rand -hex 32 生成的随机字符串

DEFAULT_LANG = zh-cn
```

- 生成随机密钥：`openssl rand -hex 32`；生产环境 `APP_DEBUG` 必须为 `false`。
- `.env` 已加入 `.gitignore`，不要提交；文件权限建议 `600`，仅运行用户可读。
- AI 编写密钥不在 `.env` 配置，部署后在后台「系统设置 → AI 编写」填写，服务端 AES-256-GCM 加密入库。
- 更换 `JWT_SECRET` 会使所有令牌失效（需重新登录），也会让已加密的 AI 密钥无法解密（需重新填写）。
- 访客 IP 解析经纬度（存 `bs_visitor.longitude/latitude`）的高德 Key 在后台「系统设置 → 高德地图 → AMAP_KEY」填写，服务端 AES-256-GCM 加密入库、明文不回传；到[高德开放平台](https://console.amap.com/dev/key/app)创建应用并申请 **Web 服务 API** 类型 Key（个人开发者免费，仅支持国内 IPv4）。未配置或解析失败时跳过，不影响访客登记；`.env` 的 `AMAP_IP_KEY` 仅作旧配置兜底，新部署无需填写。`bs_visitor` 无坐标的历史记录会在访客下次访问时按 IP 自动补齐；同一 IP 结果缓存 30 天。
- 后台发布闪念的坐标拾取组件使用高德 JSAPI 2.0，在「系统设置 → 高德地图」另外填写 **AMAP_JSAPI_KEY（Web 端 JSAPI 类型 Key）** 与 **AMAP_SECURITY_CODE（JSAPI 安全密钥）**；两者需在高德控制台配套申请，并配置域名白名单。JSAPI Key 必须明文交给浏览器加载地图，因此接口会回显这两个字段，生产环境务必限定后台访问范围。未配置时仍可手动输入「经度,纬度」。前端 `.env.local` 的 `VITE_AMAP_KEY` / `VITE_AMAP_SECURITY_CODE` 仅作本地开发兜底。

## 5. 添加站点与运行目录

宝塔 →「网站」→「添加站点」：填域名，根目录选 `/www/wwwroot/bitspark`（不是 `public`）。

建好后进入站点「设置」→「基本配置」→ **运行目录** 改为 `/public` 并保存。这样公网只能访问 `public/` 下的文件，`.env`、`database/`、`composer.json` 等不会暴露。

建议同时关闭「目录浏览」，开启「防跨站攻击」；有域名时申请 Let's Encrypt 证书开启 HTTPS。

## 6. 配置伪静态

在站点「设置」→「伪静态」填入 Nginx 规则：

```nginx
# 动态图片入口：必须用 ^~ 抢在宝塔默认的静态图片缓存正则之前，
# 否则 /image/xxx.png 会被当成物理文件查找，找不到直接 404，永远进不到 PHP。
location ^~ /image/ {
    try_files $uri /index.php?s=$uri&$args;
}
location ^~ /uploads/ {
    try_files $uri /index.php?s=$uri&$args;
}

# sitemap 动态入口：索引与分页物理文件存在也必须转给 PHP，否则访问到旧快照
location ~ ^/sitemap[^/]*\.xml$ {
    rewrite ^/(sitemap[^/]*\.xml)$ /index.php?s=/$1 last;
}

location / {
    try_files $uri $uri/ /index.php?s=$uri&$args;
}
```

要点：

- `$uri` 指向真实文件时（如 `/dist/assets/xxx.js`），Nginx 直接返回，不进入 PHP；其余请求交给 ThinkPHP 路由。
- **`/image/`、`/uploads/` 下的图片是动态入口（加水印 / 读私有原图），物理文件在 `storage/uploads/` 不在 `public/`**，必须显式用 `^~` 前缀匹配转给 PHP。宝塔默认配置里的 `location ~ .*\.(gif|jpg|png...)$` 是正则 location，优先级高于普通 `location /`，会把带图片扩展名的请求拦下来直接返回 404。
- **`/sitemap.xml` 及 `/sitemap-{tag|cate|article}-{page}.xml` 均为动态入口**：每次访问实时查询并输出 XML。由于 `public/` 下可能存在旧快照，`location /` 的 `try_files $uri` 会直接返回它们而绕过 PHP，必须用 `location ~ ^/sitemap[^/]*\.xml$` 匹配并 rewrite 给 `index.php`；改完 Nginx 配置需重载。
- 本项目用 `Route::miss('index/index')` 把未匹配的 GET 请求回退到前端入口，保证 `/article/<uuid>` 等 SPA 内页直接刷新可用。
- **务必删除站点「配置文件」里自带的 `error_page 404 /404.html;` 一行**：接口返回的 JSON 404 会被它重写成前端 HTML，前端拿不到错误说明。删后重载 Nginx。

Apache 站点无需填写伪静态：`public/.htaccess` 已内置重写规则（含 sitemap 动态入口转发），但要确保 `mod_rewrite` 已启用且允许 `.htaccess` 覆盖。

## 7. 设置目录权限

宝塔 →「文件」，对以下目录递归授权 PHP-FPM 运行用户（宝塔通常是 `www`）可读写：

- `runtime/`：验证码、缓存写入失败会导致验证码不显示或登录异常
- `storage/`：所有图片的私有原图目录（`storage/uploads/<类型>/`），不可写时上传会报「图片保存失败」

命令行等价操作（把路径替换为实际部署目录）：

```bash
chown -R www:www /path/to/backend-thinkphp/runtime /path/to/backend-thinkphp/storage
chmod -R 775 /path/to/backend-thinkphp/runtime /path/to/backend-thinkphp/storage
```

> `storage/` 已被 `.gitignore` 忽略，部署包通常不含该目录，由首次上传时自动创建；若用 root 用户解压过旧目录，需重新授权运行用户可写。
> 如果授权后仍失败，依次检查：磁盘是否已满（`df -h`）、PHP `open_basedir` 是否限制访问 `storage/`、SELinux 是否拦截（`getenforce`）。日志见 `runtime/log/` 下当日文件。

## 8. 部署前端产物并验证

后端首页控制器直接读取 `public/dist/index.html`，文件缺失时返回 503。仓库已附带产物，首次部署可直接使用；前端源码改动后需重新构建覆盖：

```bash
cd /path/to/frontend-vue
pnpm install
pnpm build
# 将新生成的 dist 整体覆盖到 /www/wwwroot/bitspark/public/dist
```

构建时 `base` 固定为 `/dist/`，产物中的 `assets/`、`images/`、`favicon.ico`、`index.html` 必须完整。

部署完成后逐项验证：

1. `https://域名/` 显示前端首页（HUD 风格），不是 ThinkPHP 欢迎页，也不是 503 提示。
2. `https://域名/api/site/webConfig` 返回 `{"code":0,"message":"ok",...}` JSON，不是 HTML。
3. `https://域名/article/<任意UUID>` 直接刷新仍返回前端页面。
4. 访问后台 `/superadmin` 可登录（管理员账号需自行初始化，见第 3 步），登录后立即修改口令；再到「系统设置 → AI 编写」填写密钥。
5. 上传一张 JPG / PNG 头像，确认 `storage/uploads/avatar/` 下生成 `.webp` 文件（GIF 保持 `.gif`）。

## 9. AI 编写超时配置

AI 长文推理常超过 nginx 默认 60 秒，若心跳仍不足以避免 502，需在服务器调大三处超时（宝塔面板对应入口）：

| 配置项 | 位置 | 建议值 |
| --- | --- | --- |
| `fastcgi_read_timeout` | 站点「设置 → 配置文件」的 `server` 块 | `300s` |
| `request_terminate_timeout` | PHP「设置 → 配置修改」的 `www.conf` | `0`（不限制）或 `300` |
| `max_execution_time` | PHP「设置 → 配置修改」的 `php.ini` | `0` 或 `300` |

改完重载 Nginx 与 PHP-FPM 再试。若上游接口地址、模型名或密钥有误导致长时间无响应，服务端会在 180 秒后返回带具体原因的 `event: error`，前端据此提示，不会一直转圈。

## 10. 常见故障

| 现象 | 原因 | 处理 |
| --- | --- | --- |
| 首页 503「前端构建产物不存在」 | `public/dist/index.html` 缺失 | 上传构建产物到 `public/dist` |
| 首页显示 ThinkPHP 欢迎页 | 运行目录未设为 `/public`，或伪静态未生效 | 检查站点运行目录与伪静态，重载 Nginx |
| `/api/*` 返回 404 HTML 而非 JSON | 伪静态未命中，或被 `error_page 404` 拦截 | 检查 `try_files`，删除配置中的 `error_page 404` 行 |
| 接口 500 / SQL 报错 | `.env` 数据库配置错误 | 核对 `DB_*`，生产环境 `APP_DEBUG=false` |
| 验证码不显示、登录失败 | `runtime/` 不可写 | 递归授权 `www` 用户 |
| 图片上传失败 | `storage/uploads/` 不可写或 PHP 未装 `fileinfo` | 授权目录，安装扩展 |
| `/image/...` 图片 404（文件已在 `storage/uploads/`） | 宝塔静态图片正则 location 抢先匹配，请求没进 PHP | 伪静态加 `location ^~ /image/` 与 `location ^~ /uploads/`，重载 Nginx |
| 改了代码仍是旧页面 | `dist` 未更新或浏览器缓存 | 覆盖 `public/dist`，强刷浏览器 |
| 后台接口 401 | 令牌过期，或 `JWT_SECRET` 被改动 | 重新登录；若改过密钥，AI 密钥也需重填 |
| AI 编写流式接口返回 nginx 502 | 上游推理时间长，nginx `fastcgi_read_timeout` 或 PHP-FPM `request_terminate_timeout` 先超时 | 服务端已发 SSE 心跳保活并解除 PHP 脚本时限；仍 502 时按「AI 编写超时配置」调大三个超时值并重载 |
