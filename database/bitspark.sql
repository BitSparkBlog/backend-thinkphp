/*
 Navicat Premium Dump SQL

 Source Server         : bitspark
 Source Server Type    : MySQL
 Source Server Version : 50738 (5.7.38-log)
 Source Host           : localhost:3306
 Source Schema         : bitspark

 Target Server Type    : MySQL
 Target Server Version : 50738 (5.7.38-log)
 File Encoding         : 65001

 Date: 01/12/2026 23:04:53
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for bs_about_section
-- ----------------------------
DROP TABLE IF EXISTS `bs_about_section`;
CREATE TABLE `bs_about_section`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `section` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '段落键：info_one/info_two/character/mbti/goals/technology/projects/map_markers',
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `value` json NOT NULL COMMENT '段落内容',
  `sort` int(11) NOT NULL DEFAULT 0,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_section`(`section`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '关于我分段内容' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_about_section
-- ----------------------------
INSERT INTO `bs_about_section` VALUES ('0011d682-4501-46d6-b75b-224ee1e45009', 'technology', '技术栈', '[]', 0, '2026-11-30 13:17:46');
INSERT INTO `bs_about_section` VALUES ('85b73e24-7ab8-44fa-9d19-7e5a21244232', 'mbti', 'MBTI', '{\"desc\": \"主打一个擅长捕捉情绪、喜欢鼓励别人，看见大家发光会很开心，但很容易内耗、不懂拒绝🥰\", \"type\": \"ENFJ\", \"image\": \"/image/photo/0d05028d-8dbf-4847-a588-c63a71e87e53.webp\", \"title\": \"主人公\"}', 0, '2026-11-30 00:05:52');
INSERT INTO `bs_about_section` VALUES ('cc354747-6a2a-4bc7-b4fd-a599641d499b', 'info_two', '关于我简介', '{\"stats\": [], \"title\": \"\", \"paragraphs\": [\"大家好，我是全栈工程师Sam✨\", \"前端调样式、后端写接口两头通吃，既能跟页面的像素死磕，也能跟数据库友好唠嗑。\", \"bug 是日常惊喜，上线是阶段性闯关；\", \"会写代码，会排坑，偶尔还客串产品提想法。\", \"上能撸页面给用户看，下能搭服务稳后台，\", \"一个人撑起前后半片天，不是万能，但啥都能凑一手！\"]}', 0, '2026-11-30 00:04:10');

-- ----------------------------
-- Table structure for bs_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `bs_admin_log`;
CREATE TABLE `bs_admin_log`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `user_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '操作人 UUID',
  `type` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'article/comment/message/link/system',
  `action` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '动作描述',
  `target` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '目标对象',
  `ip` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '后台操作动态日志' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_admin_log
-- ----------------------------

-- ----------------------------
-- Table structure for bs_admin_user
-- ----------------------------
DROP TABLE IF EXISTS `bs_admin_user`;
CREATE TABLE `bs_admin_user`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '登录账号',
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '密码哈希',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '显示昵称',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `role` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin' COMMENT '角色：superadmin/admin/editor',
  `status` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1启用 0禁用',
  `last_login` datetime NULL DEFAULT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_username`(`username`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '后台管理员' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_admin_user
-- ----------------------------
INSERT INTO `bs_admin_user` VALUES ('64beb391-5962-5d57-90f2-803cce13c947', 'admin', '$2y$10$m9ytV/0aztZksNmIixYdC.zUplOb9FjWdCv5n.HKCKHVuzFZuDTXO', '超级管理员', '/images/sam.png', 'superadmin', 1, '2026-11-29 16:30:27', '2026-11-29 12:00:00', '2026-11-29 16:30:27', NULL);

-- ----------------------------
-- Table structure for bs_visitor
-- ----------------------------
DROP TABLE IF EXISTS `bs_visitor`;
CREATE TABLE `bs_visitor`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `ip_hash` char(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'MD5(客户端IP)，用于无 token 时的兜底识别',
  `username` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '访客账号（英文/数字，小写）',
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '访客密码哈希',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '访客昵称（展示用，等于账号）',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '访客头像（头像库内地址）',
  `longitude` decimal(10, 6) NULL DEFAULT NULL COMMENT '经度（高德 GCJ-02，IP 定位城市中心点；NULL 表示未解析）',
  `latitude` decimal(10, 6) NULL DEFAULT NULL COMMENT '纬度（高德 GCJ-02，IP 定位城市中心点；NULL 表示未解析）',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_visitor_username`(`username`) USING BTREE,
  INDEX `idx_visitor_ip`(`ip_hash`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '前台访客身份' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Table structure for bs_album
-- ----------------------------
DROP TABLE IF EXISTS `bs_album`;
CREATE TABLE `bs_album`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `photo_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '相册' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_album
-- ----------------------------

-- ----------------------------
-- Table structure for bs_article
-- ----------------------------
DROP TABLE IF EXISTS `bs_article`;
CREATE TABLE `bs_article`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `abstract` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '摘要',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL COMMENT '正文 Markdown',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `author` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'published' COMMENT 'published/draft/review/no_home',
  `type` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default',
  `is_top` tinyint(1) NOT NULL DEFAULT 0,
  `is_encrypt` tinyint(1) NOT NULL DEFAULT 0,
  `password` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '文章访问密码',
  `read_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `like_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `share_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `comment_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `config` json NULL COMMENT '扩展配置：top/cover/status 等',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_status_time`(`status`, `create_time`) USING BTREE,
  INDEX `idx_top`(`is_top`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_article
-- ----------------------------

-- ----------------------------
-- Table structure for bs_article_cate
-- ----------------------------
DROP TABLE IF EXISTS `bs_article_cate`;
CREATE TABLE `bs_article_cate`  (
  `article_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `cate_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`article_id`, `cate_id`) USING BTREE,
  INDEX `idx_cate`(`cate_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章-分类关联' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_article_cate
-- ----------------------------

-- ----------------------------
-- Table structure for bs_article_tag
-- ----------------------------
DROP TABLE IF EXISTS `bs_article_tag`;
CREATE TABLE `bs_article_tag`  (
  `article_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `tag_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`article_id`, `tag_id`) USING BTREE,
  INDEX `idx_tag`(`tag_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章-标签关联' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_article_tag
-- ----------------------------

-- ----------------------------
-- Table structure for bs_brand_partner
-- ----------------------------
DROP TABLE IF EXISTS `bs_brand_partner`;
CREATE TABLE `bs_brand_partner`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '品牌合作方' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_brand_partner
-- ----------------------------

-- ----------------------------
-- Table structure for bs_cate
-- ----------------------------
DROP TABLE IF EXISTS `bs_cate`;
CREATE TABLE `bs_cate`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '路由 slug',
  `icon` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `bg_light` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '浅色主题分类页 Hero 背景',
  `bg_dark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '深色主题分类页 Hero 背景',
  `parent_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '父分类 ID，NULL 为顶级',
  `sort` int(11) NOT NULL DEFAULT 0,
  `article_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1 启用 0 隐藏',
  `show_on_home` tinyint(4) NOT NULL DEFAULT 1 COMMENT '是否在首页分类入口显示 1是 0否',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_parent`(`parent_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章分类（支持二级）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_cate
-- ----------------------------

-- ----------------------------
-- Table structure for bs_comment
-- ----------------------------
DROP TABLE IF EXISTS `bs_comment`;
CREATE TABLE `bs_comment`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `article_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `parent_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL COMMENT '父评论 ID，NULL 为顶层',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `site` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `browser` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `system` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `like_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved' COMMENT 'approved/pending/spam',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_article`(`article_id`) USING BTREE,
  INDEX `idx_parent`(`parent_id`) USING BTREE,
  INDEX `idx_status_time`(`status`, `create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_comment
-- ----------------------------

-- ----------------------------
-- Table structure for bs_config
-- ----------------------------
DROP TABLE IF EXISTS `bs_config`;
CREATE TABLE `bs_config`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '配置键：web_config/statis/about_me 等',
  `value` json NOT NULL COMMENT '配置值（JSON 对象或数组）',
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '站点配置（KV）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_config
-- ----------------------------
INSERT INTO `bs_config` VALUES ('11111111-1111-4111-8111-111111111111', 'watermark', '{\"mode\": \"tile\", \"text\": \"BITSPARK · 禁止转载\", \"type\": \"image\", \"color\": \"#ff0000\", \"image\": \"/image/watermark/196e3a85-b305-4ad1-9433-47a28acc4d7f.png\", \"enabled\": true, \"opacity\": 80, \"fontSize\": 20, \"position\": \"bottom-right\", \"imageWidth\": 160}', '2026-11-29 22:17:43');
INSERT INTO `bs_config` VALUES ('1357c5bf-b55e-5cb5-866f-f95691063bce', 'statis', '{\"runDays\": 1286, \"tagCount\": 20, \"cateCount\": 10, \"totalWords\": 286400, \"friendCount\": 24, \"articleCount\": 68, \"commentCount\": 426}', '2026-11-29 12:00:00');
INSERT INTO `bs_config` VALUES ('186aad12-4958-5cbf-a575-5718f8e5f456', 'typed_words', '[\"互联网从不缺乏天才, 而努力才是最终的入场券!\", \"有些梦虽然遥不可及，但并不是不可能实现!\", \"再渺小的星光，也有属于他的光芒!\"]', '2026-11-29 12:00:00');
INSERT INTO `bs_config` VALUES ('28a52c40-4b69-5cb7-a164-d3930e6cc2b9', 'interaction', '[{\"key\": \"commentReview\", \"type\": \"switch\", \"label\": \"评论先审后发\", \"value\": true}, {\"key\": \"messageReview\", \"type\": \"switch\", \"label\": \"留言先审后发\", \"value\": true}, {\"key\": \"linkReview\", \"type\": \"switch\", \"label\": \"友链先审后发\", \"value\": true}, {\"key\": \"antiSpam\", \"type\": \"switch\", \"label\": \"垃圾内容过滤\", \"value\": true}]', '2026-11-29 15:40:08');
INSERT INTO `bs_config` VALUES ('2b1197bb-023d-477e-92a7-3623de1564e6', 'baidu_sitemap', '{\"perPage\": 1000, \"includeCate\": true, \"includeTag\": false, \"includePages\": true}', '2026-11-30 16:50:40');
INSERT INTO `bs_config` VALUES ('635db22c-9f24-5ec9-8783-2a2cd30b4c98', 'web_config', '{\"bio\": \"写点代码，也写点生活。记录前端工程化、交互设计与踩过的坑。\", \"logo\": \"/image/logo/26bdfd67-410b-433c-9f51-1cd17bfa06e6.png\", \"name\": \"Sam\", \"role\": \"全栈开发者\", \"beian\": [{\"url\": \"https://beian.miit.gov.cn/\", \"type\": \"icp\", \"label\": \"豫ICP备2025137014号\", \"title\": \"工业和信息化部政务服务平台\"}, {\"url\": \"https://beian.mps.gov.cn/#/query/webSearch?code=41138102000380\", \"type\": \"police\", \"label\": \"豫公网安备41138102000380号\", \"title\": \"全国互联网安全管理服务平台\"}], \"email\": \"hi@bitspark.dev\", \"title\": \"孙栋梁的BLOG\", \"avatar\": \"/images/sam.png\", \"footer\": \"一个基于 Vue3 + Vite 构建的内容站点 · 页面内容均为静态虚拟数据，仅用于展示与学习。\", \"social\": [{\"url\": \"https://github.com/Juveniles-Full-Stack-Developer\", \"icon\": \"ri-github-line\", \"name\": \"GitHub\"}, {\"url\": \"https://gitee.com\", \"icon\": \"ri-tiktok-fill\", \"name\": \"Gitee\"}, {\"url\": \"https://blog.csdn.net\", \"icon\": \"csdn\", \"name\": \"CSDN\"}, {\"url\": \"https://juejin.cn\", \"icon\": \"juejin\", \"name\": \"掘金\"}, {\"url\": \"https://im.qq.com\", \"icon\": \"qq\", \"name\": \"QQ\"}, {\"url\": \"#\", \"icon\": \"weixin\", \"name\": \"微信\", \"type\": \"image\", \"image\": \"/uploads/social/c9b6a4ad-12f6-4c4e-bf2e-6bc165fff4ed.jpg\"}], \"favicon\": \"\", \"powered\": \"Powered by BitSpark\", \"siteUrl\": \"\", \"keywords\": \"\", \"location\": \"河南 · 中国\", \"logoDark\": \"/image/logo-dark/dad3d25c-03ca-43dc-9ef9-3bfb409f23cf.png\", \"subtitle\": \"让每一比特都迸发火花\", \"homeBgDark\": \"/image/home-bg/5e74e7d0-7c17-4b56-a0f2-4ced910a6197.jpg\", \"homeBgLight\": \"/image/home-bg/40df7022-7682-4479-9737-7b9be9d737a6.jpg\", \"seoDescription\": \"\"}', '2026-11-30 13:17:46');
INSERT INTO `bs_config` VALUES ('8d3adf9e-c98c-50af-b087-a925ce01c406', 'site_start_date', '\"2021-06-18T00:00\"', '2026-11-29 15:53:04');
INSERT INTO `bs_config` VALUES ('978fba2b-664d-56f3-8a02-6db2177724f0', 'profile', '{\"age\": \"26 岁\", \"bio\": \"写点代码，也写点生活。记录前端工程化、交互设计与踩过的坑。\", \"name\": \"Sam\", \"role\": \"全栈开发者\", \"tags\": [\"前端开发\", \"开源爱好者\", \"摄影\", \"咖啡\"], \"email\": \"cto@cvun.net\", \"phone\": \"159-9311-3751\", \"title\": \"前端开发工程师\", \"avatar\": \"/image/avatar/08360850-ae1c-47b8-b78c-508dd7a6d1b8.jpg\", \"github\": \"https://github.com/Juveniles-Full-Stack-Developer\", \"location\": \"中国·河南\", \"mbtiType\": \"ENFJ\", \"mbtiTitle\": \"主人公\", \"signature\": \"让每一比特都迸发火花\", \"homeLatitude\": 32.7, \"homeLongitude\": 112.13}', '2026-11-29 23:44:21');
INSERT INTO `bs_config` VALUES ('bc6f35ab-21a3-58cd-bbea-0a76a646d416', 'emoji_bag', '[\"😀\", \"😂\", \"🤔\", \"🔥\", \"✨\", \"🎉\", \"❤️\", \"💯\", \"👍\", \"🙏\"]', '2026-11-29 12:00:00');
INSERT INTO `bs_config` VALUES ('cfb378ac-68ea-5243-8fd6-a8063924b042', 'swiper', '[{\"id\": \"3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6\", \"url\": \"/article/3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6\", \"image\": \"https://picsum.photos/seed/swiper-0/1200/500\", \"title\": \"BitSpark 全新改版\"}, {\"id\": \"0c238415-adfe-50bc-b090-618a4b6f197f\", \"url\": \"/article/0c238415-adfe-50bc-b090-618a4b6f197f\", \"image\": \"https://picsum.photos/seed/swiper-1/1200/500\", \"title\": \"关于前端工程化的一些思考\"}, {\"id\": \"aea1690d-f474-55ef-a82b-418db7994dc9\", \"url\": \"/article/aea1690d-f474-55ef-a82b-418db7994dc9\", \"image\": \"https://picsum.photos/seed/swiper-2/1200/500\", \"title\": \"记录生活里的光\"}, {\"id\": \"f7798027-5575-59cc-841a-0691abcea977\", \"url\": \"/article/f7798027-5575-59cc-841a-0691abcea977\", \"image\": \"https://picsum.photos/seed/swiper-3/1200/500\", \"title\": \"开源项目合集\"}, {\"id\": \"b83c6d9e-bb42-5b68-944f-15c9683d85d4\", \"url\": \"/article/b83c6d9e-bb42-5b68-944f-15c9683d85d4\", \"image\": \"https://picsum.photos/seed/swiper-4/1200/500\", \"title\": \"2025 年度总结\"}]', '2026-11-29 12:00:00');
INSERT INTO `bs_config` VALUES ('e24fb8ae-a08f-5811-ae56-6c57b1dd7bf3', 'theme', '{\"dark\": true, \"grid\": true, \"radius\": 0, \"shadow\": false, \"primary\": \"#e63946\", \"pageSize\": 5, \"fullImage\": false, \"transition\": true, \"listPageSize\": 8, \"mobilePageSize\": 5}', '2026-11-29 20:10:08');
INSERT INTO `bs_config` VALUES ('e8bad4d6-8927-412e-bef0-ca830db98047', 'ai', '{\"model\": \"deepseek-chat\", \"apiKey\": \"\", \"baseUrl\": \"https://api.deepseek.com/v1\"}', '2026-11-29 20:10:08');

-- ----------------------------
-- Table structure for bs_echo
-- ----------------------------
DROP TABLE IF EXISTS `bs_echo`;
CREATE TABLE `bs_echo`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `article_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `article_title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tone` tinyint(4) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '回声（评论聚合）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_echo
-- ----------------------------

-- ----------------------------
-- Table structure for bs_equipment
-- ----------------------------
DROP TABLE IF EXISTS `bs_equipment`;
CREATE TABLE `bs_equipment`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `price` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `color` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `category` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `buy_time` date NULL DEFAULT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '装备清单' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_equipment
-- ----------------------------

-- ----------------------------
-- Table structure for bs_footprint
-- ----------------------------
DROP TABLE IF EXISTS `bs_footprint`;
CREATE TABLE `bs_footprint`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `address` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `longitude` decimal(10, 6) NOT NULL DEFAULT 0.000000,
  `latitude` decimal(10, 6) NOT NULL DEFAULT 0.000000,
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `images` json NULL COMMENT '图片 URL 数组',
  `create_time` date NULL DEFAULT NULL,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '足迹地图' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_footprint
-- ----------------------------

-- ----------------------------
-- Table structure for bs_link
-- ----------------------------
DROP TABLE IF EXISTS `bs_link`;
CREATE TABLE `bs_link`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `email` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `sort` int(11) NOT NULL DEFAULT 0,
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved' COMMENT '审核状态 approved/pending/spam',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '友链' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_link
-- ----------------------------

-- ----------------------------
-- Table structure for bs_milestone
-- ----------------------------
DROP TABLE IF EXISTS `bs_milestone`;
CREATE TABLE `bs_milestone`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NULL DEFAULT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `tag` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `color` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `images` json NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_date`(`date`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '里程碑' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_milestone
-- ----------------------------

-- ----------------------------
-- Table structure for bs_photo
-- ----------------------------
DROP TABLE IF EXISTS `bs_photo`;
CREATE TABLE `bs_photo`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `album_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(128) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `width` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `height` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_album`(`album_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '相册照片' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_photo
-- ----------------------------

-- ----------------------------
-- Table structure for bs_record
-- ----------------------------
DROP TABLE IF EXISTS `bs_record`;
CREATE TABLE `bs_record`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `images` json NULL COMMENT '图片 URL 数组',
  `mood` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `location` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `like_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `comment_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '闪念' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_record
-- ----------------------------

-- ----------------------------
-- Table structure for bs_record_comment
-- ----------------------------
DROP TABLE IF EXISTS `bs_record_comment`;
CREATE TABLE `bs_record_comment`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `record_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `nickname` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_record`(`record_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '闪念评论' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_record_comment
-- ----------------------------

-- ----------------------------
-- Table structure for bs_resume
-- ----------------------------
DROP TABLE IF EXISTS `bs_resume`;
CREATE TABLE `bs_resume`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `section` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'personal_info/advantages/skills/work/projects/education/links',
  `value` json NOT NULL,
  `sort` int(11) NOT NULL DEFAULT 0,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_section`(`section`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '简历分段内容' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_resume
-- ----------------------------

-- ----------------------------
-- Table structure for bs_rss
-- ----------------------------
DROP TABLE IF EXISTS `bs_rss`;
CREATE TABLE `bs_rss`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `link` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `author` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `source` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '鱼塘（RSS 聚合）' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_rss
-- ----------------------------

-- ----------------------------
-- Table structure for bs_sponsor_record
-- ----------------------------
DROP TABLE IF EXISTS `bs_sponsor_record`;
CREATE TABLE `bs_sponsor_record`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `amount` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `tier` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `time` date NULL DEFAULT NULL,
  `message` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_time`(`time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '赞助记录' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_sponsor_record
-- ----------------------------

-- ----------------------------
-- Table structure for bs_sponsor_tier
-- ----------------------------
DROP TABLE IF EXISTS `bs_sponsor_tier`;
CREATE TABLE `bs_sponsor_tier`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `amount` decimal(10, 2) NOT NULL DEFAULT 0.00,
  `color` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `icon` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `rights` json NULL COMMENT '权益列表',
  `is_hot` tinyint(1) NOT NULL DEFAULT 0,
  `sort` int(11) NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '赞助档位' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_sponsor_tier
-- ----------------------------

-- ----------------------------
-- Table structure for bs_tag
-- ----------------------------
DROP TABLE IF EXISTS `bs_tag`;
CREATE TABLE `bs_tag`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `article_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_name`(`name`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章标签' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_tag
-- ----------------------------

-- ----------------------------
-- Table structure for bs_traffic_stat
-- ----------------------------
DROP TABLE IF EXISTS `bs_traffic_stat`;
CREATE TABLE `bs_traffic_stat`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `stat_month` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '统计月份 YYYY-MM',
  `views` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '浏览量',
  `visits` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '访客数',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_stat_month`(`stat_month`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '站点月度访问统计' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_traffic_stat
-- ----------------------------

-- ----------------------------
-- Table structure for bs_wall
-- ----------------------------
DROP TABLE IF EXISTS `bs_wall`;
CREATE TABLE `bs_wall`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `name` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color` tinyint(4) NOT NULL DEFAULT 0 COMMENT '留言标记色索引',
  `site` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `address` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved' COMMENT '审核状态 approved/pending/spam',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_create_time`(`create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '留言墙' ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of bs_wall
-- ----------------------------

-- ----------------------------
-- Table structure for bs_payment_order
-- ----------------------------
DROP TABLE IF EXISTS `bs_payment_order`;
CREATE TABLE `bs_payment_order`  (
  `id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'UUID',
  `order_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '商户订单号',
  `article_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章 ID',
  `resource_key` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '文章资源 key',
  `visitor_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '购买访客 ID',
  `amount_cent` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '订单金额（分）',
  `channel` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT 'wechat/alipay',
  `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT 'pending/paid/closed',
  `qr_code` varchar(512) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '微信 code_url',
  `trade_no` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '第三方交易号',
  `paid_time` datetime NULL DEFAULT NULL COMMENT '支付完成时间',
  `expire_time` datetime NULL DEFAULT NULL COMMENT '订单过期时间',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uk_order_no`(`order_no`) USING BTREE,
  INDEX `idx_visitor_resource`(`visitor_id`, `resource_key`, `status`) USING BTREE,
  INDEX `idx_status_time`(`status`, `create_time`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci COMMENT = '文章资源支付订单' ROW_FORMAT = Dynamic;

SET FOREIGN_KEY_CHECKS = 1;
