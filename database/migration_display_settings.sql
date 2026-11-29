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
