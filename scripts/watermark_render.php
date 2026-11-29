<?php
declare(strict_types=1);

/**
 * CLI 水印渲染兜底：Web SAPI 未编译 GD/FreeType 时由 PHP CLI 生成水印图。
 * 用法：php watermark_render.php <原图> <输出图> <配置JSON文件> <项目根目录>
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

$ext = strtolower(pathinfo($original, PATHINFO_EXTENSION));
$font = WatermarkRenderer::resolveFont($root);
$bytes = WatermarkRenderer::render($original, $ext, $config, $font);
if ($bytes === null) {
    fwrite(STDERR, "render failed\n");
    exit(2);
}

if (file_put_contents($output, $bytes) === false) {
    fwrite(STDERR, "write failed\n");
    exit(3);
}

echo $output;
