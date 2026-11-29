-- 留言管理审核状态：后台「留言管理」需要持久化 approved/pending/spam
ALTER TABLE `bs_wall`
  ADD COLUMN `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved' COMMENT '审核状态 approved/pending/spam' AFTER `address`;
