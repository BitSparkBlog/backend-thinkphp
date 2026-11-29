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

-- 补齐「网站设置」的站点地址（友链页本站信息使用），不覆盖已有值
UPDATE `bs_config`
SET `value` = JSON_SET(`value`, '$.siteUrl', COALESCE(JSON_EXTRACT(`value`, '$.siteUrl'), 'https://bitspark.dev'))
WHERE `name` = 'web_config';
