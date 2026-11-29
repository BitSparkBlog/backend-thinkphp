-- 友链审核状态由 0/1 升级为三态字符串，与评论/留言保持一致
ALTER TABLE `bs_link`
  MODIFY COLUMN `status` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'approved' COMMENT '审核状态 approved/pending/spam';
UPDATE `bs_link` SET `status` = IF(`status` = '1' OR `status` = 'approved', 'approved', 'pending') WHERE `status` IN ('0', '1');
