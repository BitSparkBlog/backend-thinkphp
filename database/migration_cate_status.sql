-- 已按旧 schema.sql 建库的项目执行本文件即可补上分类显示状态字段
-- 若字段已存在，跳过本文件
ALTER TABLE `bs_cate`
  ADD COLUMN `status` TINYINT NOT NULL DEFAULT 1 COMMENT '1 启用 0 隐藏' AFTER `article_count`;
