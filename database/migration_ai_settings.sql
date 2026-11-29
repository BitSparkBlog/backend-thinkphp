-- 后台「系统设置 → AI 编写」配置：API Key 以 AES-256-GCM 密文存储，接口地址 / 模型明文存储
-- 幂等：仅补缺失的配置行，不覆盖已保存的密钥
INSERT IGNORE INTO `bs_config` (`id`, `name`, `value`, `update_time`)
VALUES (
  '8b890125-bf1f-4d64-bb3e-ffbf19e25894',
  'ai',
  JSON_OBJECT('apiKey', '', 'baseUrl', 'https://api.deepseek.com/v1', 'model', 'deepseek-chat'),
  NOW()
);

-- 加密密钥由服务端 .env 的 JWT_SECRET 派生（域分离字符串 bitspark:ai:api-key:v1）。
-- 若更换 JWT_SECRET，原有密文将无法解密，请在后台重新填写一次 API Key。
