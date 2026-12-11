<div align="center">

![BitSpark Logo](bitspark.png)

![Vue 3](https://img.shields.io/badge/Vue%203-35495E?logo=vuedotjs&logoColor=4FC08D)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?logo=typescript&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-646CFF?logo=vite&logoColor=white)
![PHP 8](https://img.shields.io/badge/PHP%208-777BB4?logo=php&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)

# BitSpark Blog API

BitSpark 博客的后端服务，基于 ThinkPHP 8 构建，为前端站点与 superadmin 控制台提供统一数据接口。

</div>

## 技术栈

- PHP 8.0+
- ThinkPHP 8 / think-orm 3.x
- MySQL 5.7+，字符集 `utf8mb4`
- 主键统一使用 UUID，表前缀 `bs_`，字段使用 `snake_case`

## 目录结构

```text
app/
  controller/Api.php     统一接口控制器
  middleware/Cors.php    跨域中间件
config/                  应用、数据库、缓存等配置
database/
  bitspark.sql           最新表结构 + 管理员与配置种子数据（含全部分段配置与状态字段）
route/app.php            API 路由注册
app/common/WatermarkRenderer.php  GD 水印渲染器（Web/CLI 共用）
scripts/watermark_render.php      Web 无 GD 时的 CLI 渲染入口
public/                  Web 入口（站点运行目录）
  dist/                  前端构建产物，Index 控制器直接输出
  uploads/               历史上传图片目录（新上传不再写入此处）
storage/uploads/        新上传原图私有目录，Web 无法直接访问
runtime/watermark/      加水印后的图片缓存
```

## 快速开始

### 1. 安装依赖

```bash
composer install
```

确认 PHP 已启用 `pdo_mysql`、`mbstring`、`curl`、`openssl`、`fileinfo`、`gd` 扩展；`gd` 用于图片水印，未启用时会尝试同机 PHP CLI 渲染。

### 2. 配置数据库

在根目录创建 `.env`（该文件已加入 `.gitignore`，不会提交）：

```ini
APP_DEBUG = true

DB_TYPE = mysql
DB_HOST = 127.0.0.1
DB_NAME = bitspark
DB_USER = root
DB_PASS = your_password
DB_PORT = 3306
DB_CHARSET = utf8mb4
DB_PREFIX = bs_
JWT_SECRET = replace_with_a_random_string
```

### 3. 初始化数据

```bash
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS bitspark DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
mysql -u root -p bitspark < database/bitspark.sql
```

`bitspark.sql` 包含 26 张表结构与管理员、配置种子数据，文件内自带 `DROP TABLE`，**重复导入会覆盖同名表，已有业务数据不要重复导**。

### 4. 启动服务

```bash
php think run
```

服务默认监听 `http://127.0.0.1:8000`。前端 Vite 已将 `/api` 代理到该地址。

## 宝塔面板部署

以下以 Linux 宝塔面板 + Nginx + MySQL 为例，站点根目录按 `/www/wwwroot/bitspark` 说明。

### 1. 安装环境

在宝塔「软件商店」安装：

- **Nginx**（或 Apache，二选一）
- **PHP 8.0+**（推荐 8.1 / 8.2），在 PHP 设置 → 安装扩展中启用 `pdo_mysql`、`mbstring`、`curl`、`openssl`、`fileinfo`、`gd`（图片水印需要）
- **MySQL 5.7+**（或 MariaDB 10.5+），字符集统一 `utf8mb4`
- **Composer**（用于安装后端依赖；若已本地安装好 `vendor` 并一并上传，可跳过）

前端源码改动后重新构建需要 Node.js 18+ 与 pnpm；仅部署现有仓库可跳过，后端仓库 `public/dist` 已附带构建产物。

### 2. 上传代码与安装依赖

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

### 3. 创建数据库并导入

宝塔 →「数据库」→「添加数据库」：数据库名 `bitspark`，用户名/密码自定义，字符集选 `utf8mb4` / `utf8mb4_unicode_ci`。

点该数据库的「导入」，上传 `database/bitspark.sql`。导入后 `bs_admin_user` 会有 `admin`、`editor` 两个账号，初始口令均为 `admin123`，**登录后立即修改**。

### 4. 配置 .env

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

### 5. 添加站点与运行目录

宝塔 →「网站」→「添加站点」：填域名，根目录选 `/www/wwwroot/bitspark`（不是 `public`）。

建好后进入站点「设置」→「基本配置」→ **运行目录** 改为 `/public` 并保存。这样公网只能访问 `public/` 下的文件，`.env`、`database/`、`composer.json` 等不会暴露。

建议同时关闭「目录浏览」，开启「防跨站攻击」；有域名时申请 Let's Encrypt 证书开启 HTTPS。

### 6. 配置伪静态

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

### 7. 设置目录权限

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

### 8. 部署前端产物并验证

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
4. 访问后台 `/superadmin`，用 `admin / admin123` 登录后立即修改口令；再到「系统设置 → AI 编写」填写密钥。
5. 上传一张 JPG / PNG 头像，确认 `storage/uploads/avatar/` 下生成 `.webp` 文件（GIF 保持 `.gif`）。

### 9. 常见故障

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
| AI 编写流式接口返回 nginx 502 | 上游推理时间长，nginx `fastcgi_read_timeout` 或 PHP-FPM `request_terminate_timeout` 先超时 | 服务端已发 SSE 心跳保活并解除 PHP 脚本时限；仍 502 时按下方「AI 编写超时配置」调大三个超时值并重载 |

## 搜索引擎抓取（SEO）

前端是 SPA，`index.html` 里只有空的 `#app`；百度等爬虫基本不执行 JS，直接抓会拿到空页面。`Index` 控制器在输出构建产物时做了服务端预渲染：命中常见搜索引擎 UA 才写入静态正文，普通用户继续拿到 SPA 空壳。

- **所有页面**：用 `bs_config.web_config` 的站点标题、副标题刷新静态 `<title>`，并刷新 `<meta description>` / `<meta keywords>`；SEO 描述为空时依次回退到站长简介、副标题、站点全名，关键词为空时用真实标签名补齐，不再输出空 meta。
- **首页 `/`**：从数据库读取真实数据，把站点简介、精选专题、最新文章（含摘要与详情链接）和文章分类写进 `#app`，并输出 `canonical`、`og:*`、`WebSite` JSON-LD。
- **文章页 `/article/<uuid>`**：从数据库读取文章，填入真实标题、SEO 描述/关键词、`canonical`、`og:*`、`Article` JSON-LD，并把 Markdown 正文转成语义化 HTML 写进 `#app`。
- 静态正文放在 `#app` 内，并保留完整 `<noscript>` 内容；只有命中 `baiduspider` / `googlebot` / `bingbot` / `sogou` / `360spider` / `bytespider` 等常见搜索引擎 UA 时才注入，普通用户不会先看到 SEO 首屏。
- 所有 HTML 响应均带 `Vary: User-Agent`；若前面有 CDN / 反向代理，需要把 `User-Agent` 纳入缓存键，或对 HTML 关闭缓存，避免蜘蛛版和普通用户版串缓存。
- 草稿、审核中、加密文章以及不存在的 ID 不预渲染，回退到普通 SPA 壳。

正文渲染由 `app/common/ArticleHtml.php` 完成，支持标题、代码块、列表、引用、表格、图片与常用行内标记；全部文本转义，图片/链接只放行站内路径与 http(s) 外链。改文章或站点设置后无需重新打包，爬虫下次抓取即为最新内容。

可通过 `curl -A Baiduspider http://<域名>/ | head -40` 查看首页静态内容，`curl -A Baiduspider http://<域名>/article/<uuid> | head -40` 查看文章页；不带蜘蛛 UA 或带普通浏览器 UA 时返回 SPA 空壳。百度若仍展示旧快照（例如资源哈希仍是旧值），需到百度搜索资源平台提交「更新快照 / 重新抓取」，线上文件本身已即时生效。

## 上传压缩（WebP）

后台所有图片上传（文章、相册、轮播、头像、Logo、水印图、首页 Hero 图等）统一在服务端转为 WebP 存储：

- JPG / PNG 重编码为 **WebP（质量 80）**，保留 PNG 透明通道；接口返回的 URL 后缀相应变为 `.webp`。
- 已是 WebP 的文件直接保存；GIF 保持原格式以保留动画。
- 转换后的文件写入 `storage/uploads/<类型>/<UUID>.webp`，仍在 Web 根目录之外，直开链接加水印的机制不变。
- Web 端 PHP 有 GD 时进程内转换；无 GD 时自动改用同机 PHP CLI（需支持 `imagewebp`），解释器路径缓存在 `runtime/webp_php_bin.txt`。两者都不可用则回退保存原格式，上传不会失败。
- 历史 JPG / PNG 图片不受影响，仍可通过原 `/image/...` 地址访问。
- 需 PHP GD 启用 WebP 支持（宝塔默认开启），检查命令：`php -r 'var_dump(function_exists("imagewebp"));'`。

## 图片水印

后台「系统设置 → 图片水印」可配置开关、类型（文字 / 图片）、平铺/单处模式、位置与浓度。文字模式另设文字、字号、颜色；图片模式上传水印图后设置宽度。保存后立即生效，已上传的图片无需重新上传。

**仅直开链接加水印**：文章里的 `<img>`、CSS 背景等页面内嵌请求（`Sec-Fetch-Dest: image`）直出原图；地址栏输入或新标签打开 `/image/...` 链接（`Sec-Fetch-Dest: document`）才叠加水印。响应带 `Vary: Sec-Fetch-Dest, Accept`，同一 URL 的原图与水印图缓存互相隔离。

实现要点：

- **图片私有**：上传接口把文件写入 `storage/uploads/<类型>/<UUID>.<扩展名>`（JPG / PNG 已转存为 WebP），该目录在 Web 根目录之外，无法直接下载。
- **图片水印**：水印图上传到 `watermark` 目录（建议 PNG 透明背景），按 `imageWidth` 等比缩放，`opacity` 控制整体透明度，并复用平铺/单处与位置配置。
- **链接加水印**：接口返回 `/image/<类型>/<文件名>`，访问时由 `GET /image/:path` 按请求用途决定是否叠加；历史 `/uploads/:path` 链接在物理文件不存在时也会回落到该入口。
- **缓存**：结果缓存在 `runtime/watermark/`，文件名包含配置指纹与原图修改时间；改配置或换图会自动失效。该目录需可写。
- **不再按目录跳过**：所有本站上传的图片统一处理，后台已移除「跳过目录」配置；页面内嵌时直出原图，只有单独打开链接才叠水印。旧配置里残留的 `excludeDirs` 字段会被忽略。
- **动图**：GIF 只处理首帧，输出为静态图。

中文字体按以下顺序查找，命中第一个即使用：

1. `storage/fonts/watermark.ttf`（或 `watermark.ttc`）——推荐把项目授权的中文字体放在这里
2. Linux 常见文泉驿 / Noto CJK 字体
3. Windows 系统自带的微软雅黑 / 黑体

Linux 宝塔若没有中文字体，可执行 `yum install -y wqy-microhei-fonts`（CentOS）或 `apt install -y fonts-wqy-microhei`（Debian/Ubuntu）后重启 PHP。

Web SAPI 未编译 GD/FreeType 时，会自动查找同机 PHP 8+ CLI（需带 `imagettftext`）调用 `scripts/watermark_render.php` 渲染；可用环境变量 `WATERMARK_PHP_BIN` 指定 CLI 路径，探测结果缓存在 `runtime/watermark_php_bin.txt`。若两者都不可用，则回退返回原图，不会让图片无法访问。

## API 接口

所有接口统一返回：

```json
{ "code": 0, "message": "ok", "data": {} }
```

`code = 0` 表示成功；非 0 表示失败，`message` 为错误说明。接口数据为空时返回空数组或空对象，前端不使用虚拟数据兜底。

| 方法 | 路径 | 说明 |
| --- | --- | --- |
| `GET` | `/api/site/:section` | 前台按页面/版块单独取数（见下方清单） |
| `GET` | `/api/admin/:section` | 后台按管理页面单独取数，统一包在 `data.admin` 下（见下方清单） |
| `GET` | `/api/bootstrap` | 兼容旧调用的聚合接口，一次性返回全部数据；前端已不再使用 |
| `GET` | `/api/captcha` | 生成图片验证码，返回 `{ id, image }`，`image` 为 SVG data URI |
| `POST` | `/api/comment` | 访客提交评论（**无需 JWT**），body `{ articleId, nickname, content, email?, avatar?, site?, parentId? }`，返回 `{ id, status }` |
| `POST` | `/api/wall` | 访客提交留言（**无需 JWT**），body `{ name, content, avatar?, site? }`，返回 `{ id, status }` |
| `POST` | `/api/link` | 访客申请友链（**无需 JWT**），body `{ name, url, avatar?, description?, email? }`，`url` 须为 http(s) 绝对地址，返回 `{ id, status }` |
| `POST` | `/api/login` | 管理员登录，需携带验证码，返回 JWT |
| `GET` | `/api/article/:id/like?visitorId=<uuid>` | 查询访客点赞状态与最新计数（**无需 JWT**），返回 `{ articleId, liked, likeCount }` |
| `POST` | `/api/article/:id/like` | 点赞 / 取消点赞（**无需 JWT**），body `{ visitorId, action: "like" \| "unlike" }`；同一访客幂等，返回 `{ articleId, liked, likeCount }` |
| `GET` | `/api/me` | 校验 `Authorization: Bearer <token>`，返回当前令牌信息 |
| `PUT` | `/api/config/profile` | 保存统一个人资料（需 JWT），字段白名单：姓名、头像、年龄、职位、角色、所在地、邮箱、GitHub、电话、签名、简介、标签、MBTI、家的经度 `homeLongitude` 与纬度 `homeLatitude`（供足迹地图飞线起点使用，经度 -180~180、纬度 -90~90，允许传空值清空） |
| `PUT` | `/api/config/brand` | 保存品牌标识（需 JWT），字段白名单：`logo` / `logoDark` / `favicon` |
| `PUT` | `/api/config/site` | 保存网站设置（需 JWT），字段白名单：`title` / `subtitle` / `siteUrl` / `seoDescription` / `keywords` / `siteStartDate` / `icp` / `police` / `copyright` / `github` / `powered`；站点字段写入 `web_config`（`siteUrl` 供友链页本站信息展示），`siteStartDate` 写入 `bs_config.site_start_date`（格式 `YYYY-MM-DDTHH:mm`，兼容纯日期并补 `T00:00`，前台运行时间读此项），`icp` / `police` 写入 `beian[0]` / `beian[1].label`，`copyright` 写 `footer`、`github` 写 `social[GitHub].url`、`powered` 写 `powered`；`social` 数组完整替换 `web_config.social`（name/url/icon；`type=image` 时额外存 `image` 图片地址，缺省 link 兼容旧配置），`technologyList` 数组（name/icon）写入 `about_section.technology`；返回保存后的字段、完整 `webConfig` 与 `technologyList` |
| `PUT` | `/api/config/settings` | 保存显示 / 互动 / 图片水印三组配置（需 JWT），body `{ groups: AdminSettingGroup[] }`；display 写 `theme`（`transition` 对应前端 `themeTransition`），interaction 写 `interaction`，watermark 写 `bs_config.watermark`；页脚信息已合并到 `/api/config/site`；返回保存后的 groups 与 webConfig |
| `POST` | `/api/ai/write/stream` | AI 编写流式接口（需 JWT），body 同上；以 `text/event-stream` 逐帧返回 `event: delta`（`data: {"content":"..."}`）、`event: error`（`data: {"message":"..."}`）、`event: done`；编辑器逐块写入，首字前显示「AI 正在思考中」 |
| `PUT` | `/api/admin/baidu/token` | 保存百度站长 Token（需 JWT），body `{ token, clearToken? }`；`clearToken=true` 优先，AES-256-GCM 加密写入 `bs_config.baidu`，明文不回显 |
| `POST` | `/api/admin/baidu/push` | 手动 / 批量推送文章（需 JWT），body `{ ids: string[], force? }`；仅已发布文章可推送，默认跳过已推送，成功记录写入 `bs_config.baidu_push` |
| `PUT` | `/api/admin/baidu/sitemap` | 保存 sitemap 设置（需 JWT），body `{ perPage, includeCate, includeTag, includePages }`；写入 `bs_config.baidu_sitemap` |
| `GET` | `/sitemap.xml` | 动态 Sitemap 索引（公开，无需 JWT）：只含首页/静态页与标签/分类/文章子 sitemap 引用，每次访问实时构建 |
| `GET` | `/sitemap-<type>-<page>.xml` | 动态子 sitemap（公开，无需 JWT），`type` 取 `home` / `tag` / `cate` / `article`，`page` 从 1 开始，每页条数由 `perPage` 决定 |
| `POST` | `/api/admin/baidu/sitemap/generate` | 按已保存设置生成 `sitemap.xml` 与全部分页静态快照到 `public/`（需 JWT），返回链接总数、总大小与索引地址；动态入口生效后这些静态文件不再被访问 |
| `POST` | `/api/upload/avatar` | 上传个人头像（需 JWT），保留的旧接口，新代码建议用下方通用接口 |
| `POST` | `/api/upload/:type` | 通用图片上传（需 JWT），`type` 取 `avatar` / `logo` / `logo-dark` / `favicon` / `slide` / `social` / `home-bg` / `article` / `album` / `photo` / `wall` / `echo` / `record` / `footprint` / `milestone` / `equipment` / `sponsor`；表单字段 `file`，限 JPG/PNG/WebP/GIF 且 ≤ 2MB；原图写入 `storage/uploads/<type>/`，返回 `{ url: "/image/<type>/<uuid>.<ext>" }` |
| `GET` | `/image/:path` | 公开访问图片；页面内嵌加载直出原图，单独打开链接时按水印配置叠加返回；`path` 为 `<type>/<uuid>.<ext>` |
| `GET` | `/uploads/:path` | 兼容历史图片链接，行为同上 |
| `POST` | `/api/cate` | 新建分类（需 JWT），字段 `name / slug / desc / status` |
| `PUT` | `/api/cate/:id` | 更新分类（需 JWT），字段同上 |
| `DELETE` | `/api/cate/:id` | 删除分类（需 JWT，软删除） |
| `GET` | `/api/admin/accounts` | 账号列表（需 superadmin JWT），已脱敏，不返回口令哈希 |
| `POST` | `/api/admin/account` | 新建账号（需 superadmin JWT），字段 `username / nickname / role / status / password` |
| `PUT` | `/api/admin/account/:id` | 更新账号（需 superadmin JWT），`password` 留空表示不修改 |
| `DELETE` | `/api/admin/account/:id` | 删除账号（需 superadmin JWT，软删除；禁止删除当前登录账号） |
| `GET` | `/api/:resource` | 读取单张业务表 |
| `GET` | `/api/:resource/:id` | 按 UUID 读取单条记录 |

### 访客账号体系（旧库升级）

访客登记已改为「头像 + 账号（英文/数字，小写）+ 密码（6-64 位）」，账号优先建档并凭密码续用。`database/bitspark.sql` 里的 `bs_visitor` 已包含新字段；已有库需要给 `bs_visitor` 补两列和一个唯一索引，**可以重复执行**下面语句（已存在会跳过）：

```sql
-- 1. 访客账号：允许 NULL，历史档案不会被约束，首次用账号登记时由后端绑定
SET @sql = (
  SELECT IF(
    EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bs_visitor' AND COLUMN_NAME = 'username'),
    'SELECT 1',
    'ALTER TABLE `bs_visitor` ADD COLUMN `username` varchar(64) NULL DEFAULT NULL COMMENT ''访客账号（英文/数字，小写）'' AFTER `ip_hash`'
  )
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 2. 密码哈希：历史档案为空串，后端按「未设密码」处理，首次登记时直接绑定账号
SET @sql = (
  SELECT IF(
    EXISTS(SELECT 1 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bs_visitor' AND COLUMN_NAME = 'password_hash'),
    'SELECT 1',
    'ALTER TABLE `bs_visitor` ADD COLUMN `password_hash` varchar(255) NOT NULL DEFAULT '''' COMMENT ''访客密码哈希'' AFTER `username`'
  )
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

-- 3. 账号唯一索引：MySQL 唯一索引允许多个 NULL，历史空账号不冲突
SET @sql = (
  SELECT IF(
    EXISTS(SELECT 1 FROM information_schema.STATISTICS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'bs_visitor' AND INDEX_NAME = 'uk_visitor_username'),
    'SELECT 1',
    'ALTER TABLE `bs_visitor` ADD UNIQUE INDEX `uk_visitor_username` (`username`)'
  )
);
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
```

执行前确认当前库就是站点使用的库；若 `username` 列已存在且有重复的非空值，第 3 步建索引会失败，需先清理重复账号。

### 访客提交与审核

三个公开提交接口按 `bs_config.interaction` 的四个开关决定写入状态，返回 `status` 供前端提示：

| 开关 key | 作用 |
| --- | --- |
| `commentReview` / `messageReview` / `linkReview` | 开启时新提交落 `pending`，关闭时直接 `approved` |
| `antiSpam` | 开启时命中敏感词或链接堆砌（>2 个）直接落 `spam` |

- `spam` 优先级高于先审后发；三种状态均落库，后台可在对应管理页审核或改回。
- 前台所有 section 只输出 `status = approved` 的记录，待审与垃圾内容不会提前泄露；后台 section 保留全量。
- 同一 IP + 类型 60 秒内最多提交 10 次，超限返回 429。
- 敏感词表在 `Api::isSpam()` 中集中维护。

### 文章点赞

- 访客首次进入文章页时由浏览器生成本地 UUID 作为 `visitorId`，查询接口返回该访客是否已赞及数据库最新计数。
- 点赞 / 取消均通过同一 POST 接口切换，服务端按 `visitorId` 幂等处理；重复点赞不会重复计数，取消后计数不会低于 0。
- 已赞访客列表按文章 ID 存在 `bs_config.article_like`，计数仍写 `bs_article.like_count`；**无需执行 SQL**，不新增数据表。
- 仅 `status = published` 文章可点赞；未登录访客清除浏览器本地数据后会视为新访客。

### 百度站长推送

- `GET /api/admin/baidu` 返回 `baiduSettings`（仅 `configured` / `siteUrl` / `updatedAt`）与 `baiduArticles`。
- Token 用 `JWT_SECRET` 派生的独立密钥加密，接口不回传明文；站点地址取 `web_config.siteUrl`，未配置时不能推送。
- 百度普通收录接口的 `site` 参数按平台展示值原样提交，保留协议、去掉路径，例如 `https://www.example.com/blog` → `https://www.example.com`；**不能做 URL 编码**，否则 `https://` 变成 `https%3A%2F%2F` 会返回 `site init fail`。
- 推送链接为 `<siteUrl>/article/<文章 UUID>`；仅 `status=published` 文章可推送，单次最多 50 篇。百度返回 4xx/5xx 时会展示响应体中的具体错误（如 `site init fail`、`token is not valid`、`over quota`）。
- 成功记录按文章 ID 存于 `bs_config.baidu_push`，不会新增数据表；已推送文章默认跳过，后台「重新推送」传 `force=true`。
- 返回逐篇结果 `results` 与刷新后的 `articles`，前端据此显示「已推送」状态。

#### Sitemap 设置与生成

- **索引 + 分页结构**：`sitemap.xml` 为 `sitemapindex`，只引用子 sitemap，共四组：`sitemap-home-1.xml`（首页与可选静态页）、`sitemap-tag-N.xml`（`/tags` 与标签页）、`sitemap-cate-N.xml`（分类页）、`sitemap-article-N.xml`（已发布文章）。子 sitemap 是标准 `urlset`，只输出 `loc` 与 `lastmod`，不含 `changefreq` / `priority`。
- **合规说明**：标准 `sitemapindex` 协议只允许 `<sitemap>` 子元素，首页 URL 必须放在子 sitemap 中。早期版本曾在索引里直接写入 `<url>`（首页），导致百度报「XML 标记无效：父标记 sitemapindex、标记 url」；现已拆到 `sitemap-home-1.xml`。
- **每页链接数 `perPage`**：默认 1000，范围 1 ~ 50000；每组按此值拆分为多页，索引中列出全部分页地址。
- **动态入口**：`/sitemap.xml` 与 `/sitemap-<type>-<page>.xml` 均在访问时实时构建，新建 / 编辑 / 删除文章后无需手动生成。前提是 Nginx / Apache 已把 `sitemap*.xml` 转给 PHP（见「配置伪静态」），否则访问到的是 `public/` 下的旧静态文件。
- `GET /api/admin/baidu` 的 `baiduSettings.sitemap` 返回当前设置与生成结果；设置保存在 `bs_config.baidu_sitemap`，**无需执行 SQL**。
- 可配置项：`perPage`、`includeCate`、`includeTag`、`includePages`；旧的 `changefreq` / `priority` 已移除。
- 构建时只收录 `status=published` 文章，`lastmod` 取文章更新时间（缺省用创建时间）的日期部分。
- 手动生成按钮仍可用：写入 `sitemap.xml` 与全部分页到 `public/` 作为静态快照，并按新的 `perPage` 清理残留旧分页；生成结果（时间、链接总数、总大小）回写 `bs_config.baidu_sitemap`。动态入口生效后这些静态文件不再被访问，可删除。

### 前台 section 清单

新前端不再请求启动阶段的公共壳层聚合接口；应用立即挂载，站点级、页面级和组件级数据都按数据域单独请求：

| section | 返回数据 | 使用位置 |
| --- | --- | --- |
| `webConfig` | webConfig | App（favicon / 标题 / 页头 / 页脚） |
| `profile` | profile | App、首页与足迹地图 |
| `theme` | theme | App（显示设置默认值） |
| `statis` | statis | 首页、数据页、侧栏 |
| `siteStartDate` | siteStartDate | 数据页、侧栏运行时间 |
| `typedWords` | typedWords | 首页 |
| `emojiBag` | emojiBag | 文章评论 |
| `swiper` | swiper | 首页轮播、后台轮播保存后刷新 |
| `cateList` | cateList | 页头、分类页、数据页 |
| `tagList` | tagList | 标签页、数据页、搜索 |
| `articleList` | articleList + articlePagination | 首页、分类页、标签页、搜索（服务端分页） |
| `articleDetail` | articleDetail + articlePrev + articleNext | 文章详情页、页面 SEO |
| `articleRandom` | articleRandomList | 随机推荐 |
| `articleHot` | articleHotList | 热门文章侧栏 |
| `articleArchive` | articleArchive | 数据页按月归档 |
| `articleCalendar` | articleCalendar | 关于我页热力图 |
| `commentList` | commentList | 文章页、最新评论侧栏 |
| `recordList` | recordList | 闪念页、闪念侧栏 |
| `about` | about | 关于我、技术栈侧栏 |
| `visitorGeoList` | visitorGeoList | 首页访客地图 |
| `album` / `wall` / `record` / `friend` | albumList / wallList / recordList / friendList | 相册、留言墙、闪念、友链 |
| `sponsorTiers` / `sponsorRecords` / `brandPartners` | 对应赞助数据 | 赞助页与后台保存后刷新 |
| `footprint` / `milestone` / `fishpond` / `echoes` / `equipment` | 对应列表 | 足迹、里程碑、鱼塘、回声、装备 |
| `resume` / `my` | resumeData / about | 简历、关于我 |

`articleList` 支持查询参数：

```text
page        页码，默认 1
pageSize    每页条数，默认 10，最大 100
cateId      按分类过滤
tagId       按标签过滤
keyword     按标题 / 摘要 / 标签名过滤，只返回前 8 条搜索结果
home=true   排除 status=no_home 的文章
excludeId   排除指定文章（随机推荐用）
```

返回示例：

```json
{
  "code": 0,
  "message": "ok",
  "data": {
    "articleList": [],
    "articlePagination": { "page": 1, "pageSize": 10, "total": 0, "totalPages": 0 }
  }
}
```

`base` / `shell` / `home` / `article` / `cate` / `tags` / `tag` / `data` / `sponsor` 仅作为旧版 `public/dist` 的兼容 section 保留；新前端源码已不再调用，下一次彻底重建产物后可移除。

### 后台 section 清单

`dashboard` / `articles` / `categories` / `tags` / `comments` / `messages` / `albums` / `links` / `settings` / `baidu` / `slides` / `resume` / `profile` / `records` / `wall` / `fishpond` / `echoes` / `footprints` / `milestones` / `equipments` / `sponsors`，分别对应同名管理页面。

登录请求体：

```json
{
  "username": "admin",
  "password": "admin123",
  "captchaId": "接口返回的验证码 id",
  "captcha": "ABCD"
}
```

验证码为 4 位字符，缓存 5 分钟，校验后立即失效，防止重放。

登录返回的 `token` 为 HS256 JWT，包含 `sub`、`username`、`role`、`iat`、`exp`，有效期 7 天。前端在后续请求中通过 `Authorization: Bearer <token>` 携带；过期令牌会在本地自动失效。签名密钥来自 `.env` 的 `JWT_SECRET`，生产环境必须替换为随机字符串。

资源接口白名单：`admin_user`、`article`、`cate`、`tag`、`comment`、`wall`、`echo`、`record`、`record_comment`、`album`、`photo`、`link`、`sponsor_tier`、`sponsor_record`、`brand_partner`、`footprint`、`milestone`、`equipment`、`rss`、`config`、`about_section`、`resume`。

全局已启用 CORS，允许跨域访问。使用 `php think route:list` 可查看已注册路由。

文章编辑器工具栏的「AI 编写」在后台「系统设置 → AI 编写」面板配置 API Key、接口地址与模型，保存后写入 `bs_config.ai`：

- API Key 使用 AES-256-GCM 加密存储，加密密钥由 `.env` 的 `JWT_SECRET` 派生，不下发前端；接口只返回「是否已配置」，不返回明文。
- 接口地址填到 `/v1` 为止（例如 DeepSeek、通义、Kimi、OpenAI），模型填对应模型名；任意 OpenAI 兼容服务均可。
- 未填写密钥时编辑器会收到明确错误提示，不会发出无效请求。API Key 留空表示保持原值，勾选「清除密钥」才会删除。
- `database/bitspark.sql` 已包含所需配置；旧库首次在后台「系统设置 → AI 编写」保存时会自动写入 `bs_config.ai`，无需手动执行迁移脚本。历史 `.env` 中的 `AI_API_KEY / AI_BASE_URL / AI_MODEL` 仅作迁移兜底（占位符 `your-api-key` 无效），建议迁移后删除。
- 更换 `JWT_SECRET` 会导致已存密文无法解密，需要重新填写一次 API Key。
- 编辑器强制走 `/api/ai/write/stream` 流式输出：上游 `stream=true`，服务端透传两种流式协议——Chat Completions 的 `choices[].delta.content`，以及 Responses API 的 `event: response.output_text.delta`（`data: {"delta":"..."}`）；统一转成前端 `event: delta`。响应头带 `X-Accel-Buffering: no`，Nginx / PHP-FPM 需关闭缓冲才能实时到浏览器。无一次性 JSON 兜底：上游未返回 delta 帧时会明确报错，不会降级为整段输出。
- 请求体已关闭思考模式（DeepSeek 当前模型默认开启思考）：`reasoning: {"effort":"none"}`（Responses API 协议），避免先输出思维链再作答带来的慢速与额外 token 消耗。
- 服务端已解除 PHP `max_execution_time` 限制，并在等待上游首字期间每 10 秒发一条 SSE 注释心跳（前端忽略），避免长时间无数据被 nginx 判为读超时。
- **流式请求走 Responses API**：DeepSeek 仅 Responses 模式支持流式，编辑器请求发往 `/responses`（不是 `/chat/completions`），请求体为 `instructions`（系统提示）+ `input`（用户内容）+ `stream: true` + `reasoning: {"effort":"none"}`（关思考）。后台接口地址填 `https://api.deepseek.com/v1` 时会自动去掉 `/v1` 再拼 `/responses`，最终为 `https://api.deepseek.com/responses`。
- 流式事件兼容两种格式：Responses 语义化事件 `response.output_text.delta` 的 `delta` 字段，以及 Chat Completions 的 `choices[].delta.content`（兼容其他 OpenAI 兼容网关）。Responses 以 `response.completed / incomplete / failed` 结束（无 `[DONE]`），`response.failed` 会转成明确错误。若上游未返回 delta 帧，编辑器会提示对应错误，不会降级为整段输出。非流式接口 `/api/ai/write` 已删除，AI 编写仅保留流式接口。
- 模型名用 `deepseek-flash`（Responses API 支持）；`deepseek-v4-pro` 也支持 Responses。若用不支持 Responses 的模型，编辑器会报上游错误。

### AI 编写超时配置

AI 长文推理常超过 nginx 默认 60 秒，若心跳仍不足以避免 502，需在服务器调大三处超时（宝塔面板对应入口）：

| 配置项 | 位置 | 建议值 |
| --- | --- | --- |
| `fastcgi_read_timeout` | 站点「设置 → 配置文件」的 `server` 块 | `300s` |
| `request_terminate_timeout` | PHP「设置 → 配置修改」的 `www.conf` | `0`（不限制）或 `300` |
| `max_execution_time` | PHP「设置 → 配置修改」的 `php.ini` | `0` 或 `300` |

改完重载 Nginx 与 PHP-FPM 再试。若上游接口地址、模型名或密钥有误导致长时间无响应，服务端会在 180 秒后返回带具体原因的 `event: error`，前端据此提示，不会一直转圈。

## 数据库

共 27 张表，按业务分组：

- 权限：管理员
- 内容：文章、分类、标签及关联表、评论
- 互动：留言、回声、闪念及评论
- 展示：相册、照片、友链、赞助档位、赞助记录、品牌、足迹、里程碑、装备、RSS
- 配置：站点配置、关于我分段、简历分段
- 统计：后台动态日志、月度访问统计
- 支付：付费资源订单（`bs_payment_order`）

`bs_config.watermark` 保存图片水印配置，`database/bitspark.sql` 已含默认值；旧库缺该配置时，后台首次保存「图片水印」会自动写入。

控制台的流量趋势直接读取 `bs_traffic_stat`，最近动态直接读取 `bs_admin_log`；指标卡仍由业务表实时聚合，不使用前端虚拟数据。

UUID 采用确定性生成：`uuid.uuid5(NAMESPACE_DNS, "bitspark:{表}:{原数字ID}")`，保证相同源数据可稳定重建关联关系。

种子数据内置账号 `admin` 与 `editor`，口令均为 `admin123`。**仅用于本地开发，生产环境务必更换口令。**

### 付费资源与支付（微信 / 支付宝）

文章可绑定单个附加资源并标记「免费 / 付费」，来源二选一：

- **上传文件**：上限 60MB（白名单见 `Api::ARTICLE_RESOURCE_EXTS`）。
- **填写链接**：任意 http(s) 地址，存于 `config.resource.link`，`kind=link`。链接型 key 由 URL 派生（`link-<md5>`），无需占用服务器存储。

付费金额以整数分存入 `bs_article.config.resource.amountCent`。免费资源可直接访问；付费资源走 `/api/article/resource/<key>`，凭访客 token 校验 `bs_payment_order` 的已支付订单，未购买返回 403。付费链接的真实地址不写入前台数据（脱敏），仅在校验通过由该接口以 JSON 返回 `{url, name}`，前端新窗打开；后台编辑仍可读取真实地址。文件型付费则返回文件流下载。

> 服务端 PHP 还需同步调整上传限制，否则大文件会在进入接口前被 PHP 拦截并提示「上传文件大小超过了最大值！」：`upload_max_filesize = 60M`、`post_max_size = 70M`、`memory_limit` 不低于 `post_max_size`。宝塔面板在对应 PHP 版本的「配置修改 / 上传限制」中设置后重启 PHP。前端也会在 60MB 时提前拦截并提示。

支付配置在后台「站点管理 → 支付配置」填写，存于 `bs_config.payment`：微信商户私钥 / APIv3 密钥、支付宝应用私钥用 AES-256-GCM 加密（依赖 `JWT_SECRET`），公钥与商户号明文；密钥不回显，留空表示保持原值。支付渠道：

- **微信支付**：官方 APIv3 普通商户 Native 扫码，RSA2048 请求签名 + 微信支付公钥验签 + APIv3 密钥解密回调，主动查单兜底。
- **支付宝**：官方 SDK（`alipay-sdk-packagist/alipay-sdk-php`），电脑网站支付 `alipay.trade.page.pay` 与手机网站支付 `alipay.trade.wap.pay`，RSA2 签名与异步通知验签。

回调地址为公网可访问路径：微信 `/api/payment/notify/wechat`、支付宝 `/api/payment/notify/alipay`，需在各自开放平台配置一致。回调验签通过后才写库，状态更新幂等。

**旧库升级**：`database/bitspark.sql` 已含订单表；已有库需执行以下建表语句（幂等判断后再执行）。注意先 `USE` 站点实际使用的库（报错里的 `blog` 就是当前库名）：

```sql
CREATE TABLE IF NOT EXISTS `bs_payment_order` (
  `id` char(36) NOT NULL,
  `order_no` varchar(64) NOT NULL COMMENT '商户订单号',
  `article_id` char(36) NOT NULL,
  `resource_key` varchar(64) NOT NULL,
  `visitor_id` char(36) NOT NULL DEFAULT '',
  `amount_cent` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '金额（分）',
  `channel` varchar(16) NOT NULL DEFAULT '' COMMENT 'wechat/alipay',
  `status` varchar(16) NOT NULL DEFAULT 'pending' COMMENT 'pending/paid/closed',
  `qr_code` varchar(512) NOT NULL DEFAULT '',
  `trade_no` varchar(64) NOT NULL DEFAULT '',
  `paid_time` datetime NULL DEFAULT NULL,
  `expire_time` datetime NULL DEFAULT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_order_no` (`order_no`),
  KEY `idx_visitor_resource` (`visitor_id`, `resource_key`, `status`),
  KEY `idx_status_time` (`status`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章资源支付订单';
```

支付密钥依赖 `JWT_SECRET` 加密，部署前请确认 `.env` 已设置强随机值；更换 `JWT_SECRET` 会导致已保存密钥无法解密，需重新配置。

## 当前限制

- 分类、文章（含 SEO / 置顶）、账号、个人资料与头像上传已提供真实写接口；标签、相册、友链等后台模块的增删改仍在前端本地进行。
- 写接口在控制器内校验 JWT，未使用全局鉴权中间件。

## 许可

基于 ThinkPHP 8，遵循 Apache-2.0 开源协议。详见 [LICENSE.txt](LICENSE.txt)。
