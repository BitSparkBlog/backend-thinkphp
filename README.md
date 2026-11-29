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
  schema.sql             26 张表结构
  seed.sql               种子数据（INSERT IGNORE，可重复导入）
route/app.php            API 路由注册
public/                  Web 入口
```

## 快速开始

### 1. 安装依赖

```bash
composer install
```

确认 PHP 已启用 `pdo_mysql` 扩展。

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
mysql -u root -p bitspark < database/schema.sql
mysql -u root -p bitspark < database/seed.sql
```

已按旧版结构建库的项目，执行 `database/migration_cate_status.sql` 补上分类显示状态字段即可。

### 4. 启动服务

```bash
php think run
```

服务默认监听 `http://127.0.0.1:8000`。前端 Vite 已将 `/api` 代理到该地址。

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
| `POST` | `/api/login` | 管理员登录，需携带验证码，返回 JWT |
| `GET` | `/api/me` | 校验 `Authorization: Bearer <token>`，返回当前令牌信息 |
| `PUT` | `/api/config/profile` | 保存统一个人资料（需 JWT），字段白名单：姓名、头像、年龄、职位、角色、所在地、邮箱、GitHub、电话、签名、简介、标签、MBTI、家的经度 `homeLongitude` 与纬度 `homeLatitude`（供足迹地图飞线起点使用，经度 -180~180、纬度 -90~90，允许传空值清空） |
| `PUT` | `/api/config/brand` | 保存品牌标识（需 JWT），字段白名单：`logo` / `logoDark` / `favicon` |
| `PUT` | `/api/config/site` | 保存网站设置（需 JWT），字段白名单：`title` / `subtitle` / `siteUrl` / `seoDescription` / `keywords` / `siteStartDate` / `icp` / `police` / `copyright` / `github` / `powered`；站点字段写入 `web_config`（`siteUrl` 供友链页本站信息展示），`siteStartDate` 写入 `bs_config.site_start_date`（格式 `YYYY-MM-DDTHH:mm`，兼容纯日期并补 `T00:00`，前台运行时间读此项），`icp` / `police` 写入 `beian[0]` / `beian[1].label`，`copyright` 写 `footer`、`github` 写 `social[GitHub].url`、`powered` 写 `powered`；`social` 数组完整替换 `web_config.social`（name/url/icon；`type=image` 时额外存 `image` 图片地址，缺省 link 兼容旧配置），`technologyList` 数组（name/icon）写入 `about_section.technology`；返回保存后的字段、完整 `webConfig` 与 `technologyList` |
| `PUT` | `/api/config/settings` | 保存显示 / 互动两组配置（需 JWT），body `{ groups: AdminSettingGroup[] }`；display 写 `theme`（`transition` 对应前端 `themeTransition`），interaction 写 `interaction`；页脚信息已合并到 `/api/config/site`；返回保存后的 groups 与 webConfig |
| `POST` | `/api/ai/write` | AI 编写（需 JWT），body `{ mode, prompt, title?, content? }`；`mode` 取 `outline` / `article` / `continue` / `polish`，服务端代理 OpenAI 兼容的 `/chat/completions`，返回 `{ content: "<Markdown>" }` |
| `POST` | `/api/upload/avatar` | 上传个人头像（需 JWT），保留的旧接口，新代码建议用下方通用接口 |
| `POST` | `/api/upload/:type` | 通用图片上传（需 JWT），`type` 取 `avatar` / `logo` / `logo-dark` / `favicon` / `slide` / `social`（社交图标），表单字段 `file`，限 JPG/PNG/WebP/GIF 且 ≤ 2MB，返回 `{ url: "/uploads/<type>/<uuid>.<ext>" }` |
| `POST` | `/api/cate` | 新建分类（需 JWT），字段 `name / slug / desc / status` |
| `PUT` | `/api/cate/:id` | 更新分类（需 JWT），字段同上 |
| `DELETE` | `/api/cate/:id` | 删除分类（需 JWT，软删除） |
| `GET` | `/api/:resource` | 读取单张业务表 |
| `GET` | `/api/:resource/:id` | 按 UUID 读取单条记录 |

### 前台 section 清单

应用启动只请求 `base` 与 `shell`（全站壳层依赖），其余由对应页面各自请求：

| section | 返回数据 | 使用页面 |
| --- | --- | --- |
| `base` | profile / webConfig / statis / siteStartDate / typedWords / emojiBag / swiper / theme | 全站启动 |
| `shell` | cateList / tagList / articleList / commentList / recordList / about | 全站启动（页头、侧栏、页脚、搜索） |
| `home` | wallList / articleList / cateList / tagList | 首页 |
| `article` | articleList / commentList | 文章详情 |
| `cate` / `tags` / `tag` | cateList 或 tagList + articleList | 分类页、标签页 |
| `data` | statis / siteStartDate / cateList / tagList / articleList | 数据统计 |
| `album` / `wall` / `record` | albumList / wallList / recordList | 相册、留言墙、闪念 |
| `friend` / `sponsor` / `footprint` / `milestone` | friendList / sponsorTiers / sponsorRecords / brandPartners / footprintList / milestoneList | 友链、赞助、足迹、里程碑 |
| `fishpond` / `echoes` / `equipment` | rssList / echoList / equipmentList | 鱼塘、回声、装备 |
| `resume` / `my` | resumeData / about | 简历、关于我 |

### 后台 section 清单

`dashboard` / `articles` / `categories` / `tags` / `comments` / `messages` / `albums` / `links` / `settings` / `slides` / `resume` / `profile` / `records` / `wall` / `fishpond` / `echoes` / `footprints` / `milestones` / `equipments` / `sponsors`，分别对应同名管理页面。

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
- 旧库执行 `database/migration_ai_settings.sql` 补齐配置行；历史 `.env` 中的 `AI_API_KEY / AI_BASE_URL / AI_MODEL` 仅作迁移兜底（占位符 `your-api-key` 无效），建议迁移后删除。
- 更换 `JWT_SECRET` 会导致已存密文无法解密，需要重新填写一次 API Key。

## 数据库

共 26 张表，按业务分组：

- 权限：管理员
- 内容：文章、分类、标签及关联表、评论
- 互动：留言、回声、闪念及评论
- 展示：相册、照片、友链、赞助档位、赞助记录、品牌、足迹、里程碑、装备、RSS
- 配置：站点配置、关于我分段、简历分段
- 统计：后台动态日志、月度访问统计

控制台的流量趋势直接读取 `bs_traffic_stat`，最近动态直接读取 `bs_admin_log`；指标卡仍由业务表实时聚合，不使用前端虚拟数据。

UUID 采用确定性生成：`uuid.uuid5(NAMESPACE_DNS, "bitspark:{表}:{原数字ID}")`，保证相同源数据可稳定重建关联关系。

种子数据内置账号 `admin` 与 `editor`，口令均为 `admin123`。**仅用于本地开发，生产环境务必更换口令。**

## 当前限制

- 分类管理、个人资料与头像上传已提供写接口；文章、标签、相册、友链等后台模块的增删改仍在前端本地进行。
- 写接口在控制器内校验 JWT，未使用全局鉴权中间件。

## 许可

基于 ThinkPHP 8，遵循 Apache-2.0 开源协议。详见 [LICENSE.txt](LICENSE.txt)。
