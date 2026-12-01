<?php
declare (strict_types = 1);

namespace app\middleware;

use app\common\JwtGuard;
use Closure;
use think\Request;
use think\Response;

/**
 * 后台写接口统一 JWT 鉴权：token 缺失/无效/过期一律 401。
 * 校验复用 JwtGuard，控制器内 verifyToken 命中同一请求缓存，不重复查库。
 */
class JwtAuth
{
    public function handle(Request $request, Closure $next): Response
    {
        $auth = (string) $request->header('Authorization', '');
        if (!str_starts_with($auth, 'Bearer ') || JwtGuard::verifyAdmin(substr($auth, 7)) === null) {
            return json(['code' => 401, 'message' => '未授权，请先登录', 'data' => null], 401);
        }
        return $next($request);
    }
}
