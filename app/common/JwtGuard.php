<?php
declare (strict_types = 1);

namespace app\common;

use think\facade\Db;

/**
 * 全站 JWT 编解码与验签：管理员与访客共用一套 HS256 逻辑。
 * 路由鉴权中间件与 API 控制器都走这里，避免规则漂移；
 * 单次请求内缓存验签结果，防止中间件与控制器重复查库。
 */
class JwtGuard
{
    /** token 有效期（秒） */
    public const TTL = 604800;

    private static array $adminCache = [];
    private static array $visitorCache = [];

    /**
     * 管理员 token：验签 + exp + 按当前库状态复核，停用/删除立即失效、角色变更同步生效。
     * 访客 token 一律拒绝，避免冒充后台。
     */
    public static function verifyAdmin(string $token): ?array
    {
        if (array_key_exists($token, self::$adminCache)) {
            return self::$adminCache[$token];
        }
        $claims = self::decode($token);
        if ($claims === null || ($claims['scope'] ?? '') === 'visitor') {
            self::$adminCache[$token] = null;
            return null;
        }
        $row = Db::name('admin_user')->where('id', (string) ($claims['sub'] ?? ''))->whereNull('delete_time')->find();
        if (!$row || (int) ($row['status'] ?? 0) !== 1) {
            self::$adminCache[$token] = null;
            return null;
        }
        $claims['role'] = (string) ($row['role'] ?? 'admin');
        self::$adminCache[$token] = $claims;
        return $claims;
    }

    /** 访客 token：必须 scope=visitor，后台 token 不可冒充访客档案 */
    public static function verifyVisitor(string $token): ?array
    {
        if (array_key_exists($token, self::$visitorCache)) {
            return self::$visitorCache[$token];
        }
        $claims = self::decode($token);
        if ($claims === null || ($claims['scope'] ?? '') !== 'visitor') {
            self::$visitorCache[$token] = null;
            return null;
        }
        self::$visitorCache[$token] = $claims;
        return $claims;
    }

    /** 签发 token：iat/exp 由调用方写入 claims */
    public static function issue(array $claims): string
    {
        $header = self::base64UrlEncode((string) json_encode(['typ' => 'JWT', 'alg' => 'HS256'], JSON_UNESCAPED_SLASHES));
        $payload = self::base64UrlEncode((string) json_encode($claims, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
        $signature = self::base64UrlEncode(hash_hmac('sha256', $header . '.' . $payload, self::secret(), true));
        return $header . '.' . $payload . '.' . $signature;
    }

    /** 验签 + 头部算法 + exp，通过返回 claims，不区分身份 */
    private static function decode(string $token): ?array
    {
        $parts = explode('.', $token);
        if (count($parts) !== 3) {
            return null;
        }
        [$header, $payload, $signature] = $parts;
        $expected = self::base64UrlEncode(hash_hmac('sha256', $header . '.' . $payload, self::secret(), true));
        if (!hash_equals($expected, $signature)) {
            return null;
        }
        $head = json_decode(self::base64UrlDecode($header), true);
        if (!is_array($head) || ($head['alg'] ?? '') !== 'HS256') {
            return null;
        }
        $claims = json_decode(self::base64UrlDecode($payload), true);
        if (!is_array($claims) || !isset($claims['exp']) || (int) $claims['exp'] < time()) {
            return null;
        }
        return $claims;
    }

    private static function secret(): string
    {
        return (string) env('JWT_SECRET', 'bitspark-dev-secret-change-me');
    }

    private static function base64UrlEncode(string $data): string
    {
        return rtrim(strtr(base64_encode($data), '+/', '-_'), '=');
    }

    private static function base64UrlDecode(string $data): string
    {
        $remainder = strlen($data) % 4;
        if ($remainder) {
            $data .= str_repeat('=', 4 - $remainder);
        }
        return (string) base64_decode(strtr($data, '-_', '+/'), true);
    }
}
