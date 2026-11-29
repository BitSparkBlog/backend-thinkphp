-- 分类页深浅背景图字段迁移（旧库执行；已按最新 bitspark.sql 建库的可跳过）
ALTER TABLE `bs_cate`
  ADD COLUMN `bg_light` varchar(255) NOT NULL DEFAULT '' COMMENT '浅色主题分类页 Hero 背景' AFTER `description`,
  ADD COLUMN `bg_dark` varchar(255) NOT NULL DEFAULT '' COMMENT '深色主题分类页 Hero 背景' AFTER `bg_light`;
