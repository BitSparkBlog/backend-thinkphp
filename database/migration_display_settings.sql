-- 为已导入旧种子数据的库补齐「显示设置」默认值
-- 幂等：仅补缺失的键，不覆盖已有配置
UPDATE `bs_config`
SET `value` = JSON_SET(
  `value`,
  '$.dark', COALESCE(JSON_EXTRACT(`value`, '$.dark'), FALSE),
  '$.transition', COALESCE(JSON_EXTRACT(`value`, '$.transition'), TRUE),
  '$.fullImage', COALESCE(JSON_EXTRACT(`value`, '$.fullImage'), FALSE),
  '$.pageSize', COALESCE(JSON_EXTRACT(`value`, '$.pageSize'), 5)
)
WHERE `name` = 'theme';

-- 修复：旧库无 transition 字段时，设置页曾误显示为关并写回 false，导致日月过渡动画被跳过。
-- 这里把误写的 false 恢复为默认开启；如需关闭动画，可在后台「显示设置」手动关闭并保存。
UPDATE `bs_config`
SET `value` = JSON_SET(`value`, '$.transition', TRUE)
WHERE `name` = 'theme'
  AND JSON_EXTRACT(`value`, '$.transition') = FALSE;

-- 补齐「网站设置」的站点地址（友链页本站信息使用），不覆盖已有值
UPDATE `bs_config`
SET `value` = JSON_SET(`value`, '$.siteUrl', COALESCE(JSON_EXTRACT(`value`, '$.siteUrl'), 'https://bitspark.dev'))
WHERE `name` = 'web_config';

-- 建站时间升级为「日期 + 分钟」：旧库缺行时补建；已有纯日期值补 00:00，不动已保存到分钟的时间
INSERT IGNORE INTO `bs_config` (`id`, `name`, `value`, `update_time`)
VALUES ('8d3adf9e-c98c-50af-b087-a925ce01c406', 'site_start_date', '"2021-06-18T00:00"', NOW());

UPDATE `bs_config`
SET `value` = JSON_QUOTE(CONCAT(JSON_UNQUOTE(`value`), 'T00:00'))
WHERE `name` = 'site_start_date'
  AND CHAR_LENGTH(JSON_UNQUOTE(`value`)) = 10;

-- 个人资料补「家的坐标」：沿用足迹地图原先的真实起点（河南南阳），不覆盖已配置的值
UPDATE `bs_config`
SET `value` = JSON_SET(
  `value`,
  '$.homeLongitude', COALESCE(JSON_EXTRACT(`value`, '$.homeLongitude'), 112.53),
  '$.homeLatitude', COALESCE(JSON_EXTRACT(`value`, '$.homeLatitude'), 32.99)
)
WHERE `name` = 'profile';
