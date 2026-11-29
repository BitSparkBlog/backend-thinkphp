-- 幂等补充图片水印默认配置；已存在同名配置时保留现有值。
-- 用法：mysql -u root -p bitspark < database/migration_watermark.sql

INSERT INTO `bs_config` (`id`, `name`, `value`)
VALUES (
  '11111111-1111-4111-8111-111111111111',
  'watermark',
  '{"enabled": false, "type": "text", "text": "BITSPARK · 禁止转载", "image": "", "imageWidth": 160, "mode": "tile", "position": "bottom-right", "fontSize": 20, "opacity": 18, "color": "#ffffff", "excludeDirs": ["favicon", "logo", "logo-dark", "avatar"]}'
)
ON DUPLICATE KEY UPDATE `id` = `id`;
