<?php
declare (strict_types = 1);

namespace app\common;

use think\facade\Log;

/**
 * 微信支付 APIv3 普通商户服务（Native 扫码）
 *
 * 参考实现 / 非官方维护：依据微信支付官方文档的签名、验签与回调解密规则实现。
 * 请开发人员自行审查代码逻辑，上线前充分测试以确保其适用性与准确性。
 */
class WechatPay
{
    private string $mchid;
    private string $appid;
    private string $serialNo;
    private string $privateKey;
    private string $publicKey;
    private string $publicKeyId;
    private string $apiV3Key;
    private string $notifyUrl;
    private bool $sandbox = false;

    /** @param array<string,mixed> $config 已解密的支付配置 */
    public function __construct(array $config)
    {
        $this->mchid = trim((string) ($config['mchid'] ?? ''));
        $this->appid = trim((string) ($config['appid'] ?? ''));
        $this->serialNo = trim((string) ($config['serialNo'] ?? ''));
        $this->privateKey = (string) ($config['privateKey'] ?? '');
        $this->publicKey = (string) ($config['publicKey'] ?? '');
        $this->publicKeyId = trim((string) ($config['publicKeyId'] ?? ''));
        $this->apiV3Key = (string) ($config['apiV3Key'] ?? '');
        $this->notifyUrl = trim((string) ($config['notifyUrl'] ?? ''));
    }

    public function configured(): bool
    {
        return $this->mchid !== '' && $this->appid !== '' && $this->serialNo !== ''
            && $this->privateKey !== '' && $this->publicKey !== '' && $this->apiV3Key !== '';
    }

    /** Native 下单：返回 code_url */
    public function nativeOrder(string $orderNo, int $amountCent, string $description, string $clientIp): array
    {
        $body = [
            'appid' => $this->appid,
            'mchid' => $this->mchid,
            'description' => mb_substr($description, 0, 127),
            'out_trade_no' => $orderNo,
            'notify_url' => $this->notifyUrl,
            'amount' => [
                'total' => $amountCent,
                'currency' => 'CNY',
            ],
            'scene_info' => ['payer_client_ip' => $clientIp],
        ];
        $result = $this->request('POST', '/v3/pay/transactions/native', $body);
        $codeUrl = trim((string) ($result['code_url'] ?? ''));
        if ($codeUrl === '') {
            throw new \RuntimeException('微信支付未返回二维码链接');
        }
        return ['codeUrl' => $codeUrl];
    }

    /** 按商户订单号查单：返回 trade_state */
    public function queryOrder(string $orderNo): array
    {
        $path = '/v3/pay/transactions/out-trade-no/' . rawurlencode($orderNo) . '?mchid=' . rawurlencode($this->mchid);
        return $this->request('GET', $path, null);
    }

    /**
     * 验签：使用微信支付公钥验证应答或回调
     * @param array<string,string> $headers
     */
    public function verifySignature(array $headers, string $body): bool
    {
        $timestamp = trim((string) ($headers['Wechatpay-Timestamp'] ?? ''));
        $nonce = trim((string) ($headers['Wechatpay-Nonce'] ?? ''));
        $signature = trim((string) ($headers['Wechatpay-Signature'] ?? ''));
        $serial = trim((string) ($headers['Wechatpay-Serial'] ?? ''));
        if ($timestamp === '' || $nonce === '' || $signature === '' || $serial === '') {
            return false;
        }
        // 签名探测流量同样按正常流程验签，不做特殊放行
        $message = $timestamp . "\n" . $nonce . "\n" . $body . "\n";
        $key = openssl_pkey_get_public($this->publicKey);
        if ($key === false) {
            return false;
        }
        $decoded = base64_decode($signature, true);
        if ($decoded === false) {
            return false;
        }
        return openssl_verify($message, $decoded, $key, OPENSSL_ALGO_SHA256) === 1;
    }

    /** 解密回调 resource：AEAD_AES_256_GCM + APIv3 密钥 */
    public function decryptResource(array $resource): ?array
    {
        $algorithm = (string) ($resource['algorithm'] ?? '');
        $ciphertext = (string) ($resource['ciphertext'] ?? '');
        $nonce = (string) ($resource['nonce'] ?? '');
        $associatedData = (string) ($resource['associated_data'] ?? '');
        if ($algorithm !== 'AEAD_AES_256_GCM' || $ciphertext === '' || $nonce === '' || strlen($this->apiV3Key) !== 32) {
            return null;
        }
        $binary = base64_decode($ciphertext, true);
        if ($binary === false || strlen($binary) <= 16) {
            return null;
        }
        $plain = openssl_decrypt(
            substr($binary, 0, -16),
            'aes-256-gcm',
            $this->apiV3Key,
            OPENSSL_RAW_DATA,
            $nonce,
            substr($binary, -16),
            $associatedData
        );
        if ($plain === false) {
            return null;
        }
        $data = json_decode($plain, true);
        return is_array($data) ? $data : null;
    }

    /** 统一请求入口：签名 / 应答验签 / 超时 / Request-ID 日志 */
    private function request(string $method, string $path, ?array $body): array
    {
        $bodyText = $body === null ? '' : (string) json_encode($body, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        $timestamp = (string) time();
        $nonce = bin2hex(random_bytes(16));
        $message = $method . "\n" . $path . "\n" . $timestamp . "\n" . $nonce . "\n" . $bodyText . "\n";
        $key = openssl_pkey_get_private($this->privateKey);
        if ($key === false) {
            throw new \RuntimeException('微信支付商户私钥无效');
        }
        $signature = '';
        if (!openssl_sign($message, $signature, $key, OPENSSL_ALGO_SHA256)) {
            throw new \RuntimeException('微信支付请求签名失败');
        }
        $authorization = 'WECHATPAY2-SHA256-RSA2048 mchid="' . $this->mchid
            . '",nonce_str="' . $nonce . '",signature="' . base64_encode($signature)
            . '",timestamp="' . $timestamp . '",serial_no="' . $this->serialNo . '"';

        $headers = [
            'Authorization: ' . $authorization,
            'Accept: application/json',
            'Content-Type: application/json',
            'User-Agent: BitSpark-Payment/1.0',
        ];
        $ch = curl_init('https://api.mch.weixin.qq.com' . $path);
        curl_setopt_array($ch, [
            CURLOPT_CUSTOMREQUEST => $method,
            CURLOPT_HTTPHEADER => $headers,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_TIMEOUT => 20,
            CURLOPT_SSL_VERIFYPEER => true,
            CURLOPT_SSL_VERIFYHOST => 2,
        ]);
        if ($bodyText !== '') {
            curl_setopt($ch, CURLOPT_POSTFIELDS, $bodyText);
        }
        $requestId = '';
        $responseHeaders = [];
        curl_setopt($ch, CURLOPT_HEADERFUNCTION, function ($curl, string $header) use (&$requestId, &$responseHeaders): int {
            $lower = strtolower($header);
            if (strpos($lower, 'request-id:') === 0) {
                $requestId = trim(substr($header, 11));
            }
            if (strpos($lower, 'wechatpay-') === 0 && strpos($header, ':') !== false) {
                [$name, $value] = explode(':', $header, 2);
                // 头名称大小写不敏感，统一成验签方法使用的键名
                $normalized = 'Wechatpay-' . str_replace(' ', '', ucwords(str_replace('-', ' ', substr(strtolower(trim($name)), 10))));
                $responseHeaders[$normalized] = trim($value);
            }
            return strlen($header);
        });
        $response = curl_exec($ch);
        $status = (int) curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $error = curl_error($ch);
        curl_close($ch);

        $text = is_string($response) ? $response : '';
        Log::info('wxpay request | path=' . $path . ' | status=' . $status . ' | requestId=' . $requestId . ' | error=' . $error);
        if ($error !== '') {
            throw new \RuntimeException('微信支付接口网络异常');
        }
        // 验签失败即舍弃应答，不使用其中的业务数据
        if (!$this->verifySignature($responseHeaders, $text)) {
            throw new \RuntimeException('微信支付应答验签失败');
        }
        $data = json_decode($text, true);
        if (!is_array($data)) {
            throw new \RuntimeException('微信支付接口返回格式异常');
        }
        if ($status < 200 || $status >= 300) {
            $message = (string) ($data['message'] ?? '微信支付接口调用失败');
            throw new \RuntimeException($message);
        }
        return $data;
    }
}
