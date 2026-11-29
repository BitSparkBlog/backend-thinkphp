<?php
declare(strict_types=1);

/**
 * CLI 兜底：Web SAPI 未编译 GD/FreeType 时，由 PHP CLI 生成水印图或转换 WebP。
 * 用法：php watermark_render.php <原图> <输出图> <配置JSON文件> <项目根目录>
 * 配置含 __webp=true 时执行 WebP 转换（仅需 GD），否则按水印配置渲染。
 */

require __DIR__ . '/../app/common/WatermarkRenderer.php';

use app\common\WatermarkRenderer;

if ($argc < 5) {
    fwrite(STDERR, "missing arguments\n");
    exit(1);
}

[$script, $original, $output, $configFile, $root] = $argv;

$config = json_decode((string) file_get_contents($configFile), true);
if (!is_array($config)) {
    fwrite(STDERR, "invalid config\n");
    exit(1);
}

// WebP 转换的源常是 PHP 上传临时文件（如 phpAB12CD.tmp），后缀不可信，
// 由调用方通过 __webpExt 显式传入真实格式；水印路径仍按原图文件名判断
if (!empty($config['__webp'])) {
    $ext = strtolower((string) ($config['__webpExt'] ?? 'png'));
    $bytes = WatermarkRenderer::toWebP($original, $ext, (int) ($config['__webpQuality'] ?? 80));
} else {
    $ext = strtolower(pathinfo($original, PATHINFO_EXTENSION));
    $font = WatermarkRenderer::resolveFont($root);
    $bytes = WatermarkRenderer::render($original, $ext, $config, $font);
}
if ($bytes === null) {
    fwrite(STDERR, "render failed\n");
    exit(2);
}

if (file_put_contents($output, $bytes) === false) {
    fwrite(STDERR, "write failed\n");
    exit(3);
}

echo $output;
