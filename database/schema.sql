-- ============================================================
-- BitSpark 博客数据库结构
-- MySQL 5.7+ / utf8mb4 / InnoDB
-- 表前缀 bs_，字段命名 snake_case
-- ============================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- 1. 用户与权限
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_admin_user`;
CREATE TABLE `bs_admin_user` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username`    VARCHAR(64)  NOT NULL COMMENT '登录账号',
  `password`    VARCHAR(255) NOT NULL COMMENT '密码哈希',
  `nickname`    VARCHAR(64)  NOT NULL DEFAULT '' COMMENT '显示昵称',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `role`        VARCHAR(32)  NOT NULL DEFAULT 'admin' COMMENT '角色：superadmin/admin/editor',
  `status`      TINYINT(1)   NOT NULL DEFAULT 1 COMMENT '1启用 0禁用',
  `last_login`  DATETIME     DEFAULT NULL,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='后台管理员';

-- ------------------------------------------------------------
-- 2. 文章 / 分类 / 标签
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_article`;
CREATE TABLE `bs_article` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`         VARCHAR(255) NOT NULL,
  `abstract`      VARCHAR(500) NOT NULL DEFAULT '' COMMENT '摘要',
  `content`       LONGTEXT     COMMENT '正文 Markdown',
  `cover`         VARCHAR(255) NOT NULL DEFAULT '',
  `author`        VARCHAR(64)  NOT NULL DEFAULT '',
  `status`        VARCHAR(16)  NOT NULL DEFAULT 'published' COMMENT 'published/draft/review/no_home',
  `type`          VARCHAR(16)  NOT NULL DEFAULT 'default',
  `is_top`        TINYINT(1)   NOT NULL DEFAULT 0,
  `is_encrypt`    TINYINT(1)   NOT NULL DEFAULT 0,
  `password`      VARCHAR(64)  NOT NULL DEFAULT '' COMMENT '文章访问密码',
  `read_count`    INT UNSIGNED NOT NULL DEFAULT 0,
  `like_count`    INT UNSIGNED NOT NULL DEFAULT 0,
  `share_count`   INT UNSIGNED NOT NULL DEFAULT 0,
  `comment_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `config`        JSON         COMMENT '扩展配置：top/cover/status 等',
  `create_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`   DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_status_time` (`status`, `create_time`),
  KEY `idx_top` (`is_top`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章';

DROP TABLE IF EXISTS `bs_cate`;
CREATE TABLE `bs_cate` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`         VARCHAR(64)  NOT NULL,
  `url`          VARCHAR(64)  NOT NULL DEFAULT '' COMMENT '路由 slug',
  `icon`         VARCHAR(64)  NOT NULL DEFAULT '',
  `description`  VARCHAR(255) NOT NULL DEFAULT '',
  `parent_id`    INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '父分类 ID，0 为顶级',
  `sort`         INT          NOT NULL DEFAULT 0,
  `article_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `create_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`  DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_parent` (`parent_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章分类（支持二级）';

DROP TABLE IF EXISTS `bs_tag`;
CREATE TABLE `bs_tag` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`         VARCHAR(64)  NOT NULL,
  `color`        VARCHAR(16)  NOT NULL DEFAULT '',
  `article_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `create_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`  DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章标签';

DROP TABLE IF EXISTS `bs_article_cate`;
CREATE TABLE `bs_article_cate` (
  `article_id` INT UNSIGNED NOT NULL,
  `cate_id`    INT UNSIGNED NOT NULL,
  PRIMARY KEY (`article_id`, `cate_id`),
  KEY `idx_cate` (`cate_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章-分类关联';

DROP TABLE IF EXISTS `bs_article_tag`;
CREATE TABLE `bs_article_tag` (
  `article_id` INT UNSIGNED NOT NULL,
  `tag_id`     INT UNSIGNED NOT NULL,
  PRIMARY KEY (`article_id`, `tag_id`),
  KEY `idx_tag` (`tag_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章-标签关联';

-- ------------------------------------------------------------
-- 3. 评论 / 留言 / 回声
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_comment`;
CREATE TABLE `bs_comment` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `article_id`  INT UNSIGNED NOT NULL DEFAULT 0,
  `parent_id`   INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '父评论 ID，0 为顶层',
  `nickname`    VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `email`       VARCHAR(128) NOT NULL DEFAULT '',
  `site`        VARCHAR(255) NOT NULL DEFAULT '',
  `address`     VARCHAR(64)  NOT NULL DEFAULT '',
  `browser`     VARCHAR(64)  NOT NULL DEFAULT '',
  `system`      VARCHAR(64)  NOT NULL DEFAULT '',
  `content`     TEXT         NOT NULL,
  `like_count`  INT UNSIGNED NOT NULL DEFAULT 0,
  `status`      VARCHAR(16)  NOT NULL DEFAULT 'approved' COMMENT 'approved/pending/spam',
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_article` (`article_id`),
  KEY `idx_parent` (`parent_id`),
  KEY `idx_status_time` (`status`, `create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='文章评论';

DROP TABLE IF EXISTS `bs_wall`;
CREATE TABLE `bs_wall` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `content`     VARCHAR(500) NOT NULL,
  `color`       TINYINT      NOT NULL DEFAULT 0 COMMENT '留言标记色索引',
  `site`        VARCHAR(255) NOT NULL DEFAULT '',
  `address`     VARCHAR(64)  NOT NULL DEFAULT '',
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='留言墙';

DROP TABLE IF EXISTS `bs_echo`;
CREATE TABLE `bs_echo` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nickname`      VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`        VARCHAR(255) NOT NULL DEFAULT '',
  `content`       VARCHAR(500) NOT NULL,
  `article_id`    INT UNSIGNED NOT NULL DEFAULT 0,
  `article_title` VARCHAR(255) NOT NULL DEFAULT '',
  `tone`          TINYINT      NOT NULL DEFAULT 0,
  `create_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`   DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='回声（评论聚合）';

-- ------------------------------------------------------------
-- 4. 闪念
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_record`;
CREATE TABLE `bs_record` (
  `id`            INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `content`       TEXT         NOT NULL,
  `images`        JSON         COMMENT '图片 URL 数组',
  `mood`          VARCHAR(32)  NOT NULL DEFAULT '',
  `location`      VARCHAR(64)  NOT NULL DEFAULT '',
  `like_count`    INT UNSIGNED NOT NULL DEFAULT 0,
  `comment_count` INT UNSIGNED NOT NULL DEFAULT 0,
  `create_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`   DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`   DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='闪念';

DROP TABLE IF EXISTS `bs_record_comment`;
CREATE TABLE `bs_record_comment` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `record_id`   INT UNSIGNED NOT NULL,
  `nickname`    VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `content`     VARCHAR(500) NOT NULL,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_record` (`record_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='闪念评论';

-- ------------------------------------------------------------
-- 5. 相册
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_album`;
CREATE TABLE `bs_album` (
  `id`           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`         VARCHAR(128) NOT NULL,
  `cover`        VARCHAR(255) NOT NULL DEFAULT '',
  `description`  VARCHAR(500) NOT NULL DEFAULT '',
  `photo_count`  INT UNSIGNED NOT NULL DEFAULT 0,
  `sort`         INT          NOT NULL DEFAULT 0,
  `create_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time`  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time`  DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='相册';

DROP TABLE IF EXISTS `bs_photo`;
CREATE TABLE `bs_photo` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `album_id`    INT UNSIGNED NOT NULL,
  `url`         VARCHAR(255) NOT NULL,
  `title`       VARCHAR(128) NOT NULL DEFAULT '',
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `width`       INT UNSIGNED NOT NULL DEFAULT 0,
  `height`      INT UNSIGNED NOT NULL DEFAULT 0,
  `sort`        INT          NOT NULL DEFAULT 0,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_album` (`album_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='相册照片';

-- ------------------------------------------------------------
-- 6. 友链 / 赞助 / 品牌
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_link`;
CREATE TABLE `bs_link` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(128) NOT NULL,
  `url`         VARCHAR(255) NOT NULL,
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `email`       VARCHAR(128) NOT NULL DEFAULT '',
  `sort`        INT          NOT NULL DEFAULT 0,
  `status`      TINYINT(1)   NOT NULL DEFAULT 1,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='友链';

DROP TABLE IF EXISTS `bs_sponsor_tier`;
CREATE TABLE `bs_sponsor_tier` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(64)  NOT NULL,
  `price`       VARCHAR(32)  NOT NULL DEFAULT '',
  `amount`      DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `color`       VARCHAR(16)  NOT NULL DEFAULT '',
  `icon`        VARCHAR(64)  NOT NULL DEFAULT '',
  `desc`        VARCHAR(255) NOT NULL DEFAULT '',
  `rights`      JSON         COMMENT '权益列表',
  `is_hot`      TINYINT(1)   NOT NULL DEFAULT 0,
  `sort`        INT          NOT NULL DEFAULT 0,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='赞助档位';

DROP TABLE IF EXISTS `bs_sponsor_record`;
CREATE TABLE `bs_sponsor_record` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `amount`      DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `tier`        VARCHAR(64)  NOT NULL DEFAULT '',
  `time`        DATE         DEFAULT NULL,
  `message`     VARCHAR(500) NOT NULL DEFAULT '',
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_time` (`time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='赞助记录';

DROP TABLE IF EXISTS `bs_brand_partner`;
CREATE TABLE `bs_brand_partner` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(128) NOT NULL,
  `logo`        VARCHAR(255) NOT NULL DEFAULT '',
  `url`         VARCHAR(255) NOT NULL DEFAULT '',
  `sort`        INT          NOT NULL DEFAULT 0,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='品牌合作方';

-- ------------------------------------------------------------
-- 7. 足迹 / 里程碑 / 装备 / 鱼塘
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_footprint`;
CREATE TABLE `bs_footprint` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`       VARCHAR(128) NOT NULL,
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `address`     VARCHAR(128) NOT NULL DEFAULT '',
  `longitude`   DECIMAL(10,6) NOT NULL DEFAULT 0.000000,
  `latitude`    DECIMAL(10,6) NOT NULL DEFAULT 0.000000,
  `cover`       VARCHAR(255) NOT NULL DEFAULT '',
  `images`      JSON         COMMENT '图片 URL 数组',
  `create_time` DATE         DEFAULT NULL,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='足迹地图';

DROP TABLE IF EXISTS `bs_milestone`;
CREATE TABLE `bs_milestone` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`       VARCHAR(128) NOT NULL,
  `date`        DATE         DEFAULT NULL,
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `tag`         VARCHAR(64)  NOT NULL DEFAULT '',
  `icon`        VARCHAR(64)  NOT NULL DEFAULT '',
  `color`       VARCHAR(16)  NOT NULL DEFAULT '',
  `images`      JSON,
  `sort`        INT          NOT NULL DEFAULT 0,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_date` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='里程碑';

DROP TABLE IF EXISTS `bs_equipment`;
CREATE TABLE `bs_equipment` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(128) NOT NULL,
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `price`       DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  `cover`       VARCHAR(255) NOT NULL DEFAULT '',
  `color`       VARCHAR(16)  NOT NULL DEFAULT '',
  `category`    VARCHAR(64)  NOT NULL DEFAULT '',
  `buy_time`    DATE         DEFAULT NULL,
  `sort`        INT          NOT NULL DEFAULT 0,
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='装备清单';

DROP TABLE IF EXISTS `bs_rss`;
CREATE TABLE `bs_rss` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title`       VARCHAR(255) NOT NULL,
  `link`        VARCHAR(500) NOT NULL DEFAULT '',
  `author`      VARCHAR(64)  NOT NULL DEFAULT '',
  `avatar`      VARCHAR(255) NOT NULL DEFAULT '',
  `cover`       VARCHAR(255) NOT NULL DEFAULT '',
  `description` VARCHAR(500) NOT NULL DEFAULT '',
  `source`      VARCHAR(64)  NOT NULL DEFAULT '',
  `create_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delete_time` DATETIME     DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='鱼塘（RSS 聚合）';

-- ------------------------------------------------------------
-- 8. 站点配置 / 关于我 / 简历
-- ------------------------------------------------------------
DROP TABLE IF EXISTS `bs_config`;
CREATE TABLE `bs_config` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name`        VARCHAR(64)  NOT NULL COMMENT '配置键：web_config/statis/about_me 等',
  `value`       JSON         NOT NULL COMMENT '配置值（JSON 对象或数组）',
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='站点配置（KV）';

DROP TABLE IF EXISTS `bs_about_section`;
CREATE TABLE `bs_about_section` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `section`     VARCHAR(64)  NOT NULL COMMENT '段落键：info_one/info_two/character/mbti/goals/technology/projects/map_markers',
  `title`       VARCHAR(128) NOT NULL DEFAULT '',
  `value`       JSON         NOT NULL COMMENT '段落内容',
  `sort`        INT          NOT NULL DEFAULT 0,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_section` (`section`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='关于我分段内容';

DROP TABLE IF EXISTS `bs_resume`;
CREATE TABLE `bs_resume` (
  `id`          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `section`     VARCHAR(64)  NOT NULL COMMENT 'personal_info/advantages/skills/work/projects/education/links',
  `value`       JSON         NOT NULL,
  `sort`        INT          NOT NULL DEFAULT 0,
  `update_time` DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_section` (`section`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='简历分段内容';

SET FOREIGN_KEY_CHECKS = 1;
