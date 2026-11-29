<?php
declare(strict_types=1);

namespace app\common;

/**
 * 图片水印渲染器：Web 请求与 CLI 兜底共用同一份实现。
 *
 * 不依赖 ThinkPHP 容器，便于在 CLI 脚本里直接 require。
 */
class WatermarkRenderer
{
    /** 中文字体候选：优先项目自带字体，其次常见系统字体 */
    public static function resolveFont(string $root): ?string
    {
        $candidates = [
            $root . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'fonts' . DIRECTORY_SEPARATOR . 'watermark.ttf',
            $root . DIRECTORY_SEPARATOR . 'storage' . DIRECTORY_SEPARATOR . 'fonts' . DIRECTORY_SEPARATOR . 'watermark.ttc',
            '/usr/share/fonts/truetype/wqy/wqy-microhei.ttc',
            '/usr/share/fonts/truetype/wqy/wqy-zenhei.ttc',
            '/usr/share/fonts/opentype/noto/NotoSansCJK-Regular.ttc',
            '/usr/share/fonts/truetype/noto/NotoSansCJK-Regular.ttc',
            'C:/Windows/Fonts/msyh.ttc',
            'C:/Windows/Fonts/simhei.ttf',
        ];
        foreach ($candidates as $font) {
            if (is_file($font) && is_readable($font)) {
                return $font;
            }
        }
        return null;
    }

    /** 生成水印图字节；GD / 字体不可用时返回 null，由调用方回退原图 */
    public static function render(string $original, string $ext, array $config, ?string $font): ?string
    {
        if (!function_exists('imagecreatetruecolor')) {
            return null;
        }
        $info = @getimagesize($original);
        if (!$info || empty($info[0]) || empty($info[1])) {
            return null;
        }
        $width = (int) $info[0];
        $height = (int) $info[1];

        $source = match ($ext) {
            'jpg', 'jpeg' => @imagecreatefromjpeg($original),
            'png' => @imagecreatefrompng($original),
            'webp' => @imagecreatefromwebp($original),
            'gif' => @imagecreatefromgif($original),
            default => false,
        };
        if (!$source) {
            return null;
        }

        $canvas = imagecreatetruecolor($width, $height);
        $hasAlpha = in_array($ext, ['png', 'webp'], true);
        if ($hasAlpha) {
            imagealphablending($canvas, false);
            imagesavealpha($canvas, true);
            imagefill($canvas, 0, 0, imagecolorallocatealpha($canvas, 0, 0, 0, 127));
        }
        imagecopy($canvas, $source, 0, 0, 0, 0, $width, $height);
        imagedestroy($source);
        if ($hasAlpha) {
            imagealphablending($canvas, true);
        }

        if (($config['type'] ?? 'text') === 'image' && !empty($config['imagePath'])) {
            self::drawImageWatermark($canvas, (string) $config['imagePath'], $config, $width, $height);
        } elseif (!self::drawText($canvas, $config, $font, $width, $height)) {
            imagedestroy($canvas);
            return null;
        }

        ob_start();
        match ($ext) {
            'jpg', 'jpeg' => imagejpeg($canvas, null, 90),
            'png' => imagepng($canvas, null, 6),
            'webp' => imagewebp($canvas, null, 85),
            'gif' => imagegif($canvas),
        };
        $bytes = ob_get_clean();
        imagedestroy($canvas);
        return is_string($bytes) && $bytes !== '' ? $bytes : null;
    }

    /**
     * 上传压缩：把 JPG / PNG 重编码为 WebP（默认质量 80），保留透明通道。
     * GD 不支持 WebP 或源图无法解码时返回 null，由调用方回退原样保存。
     */
    public static function toWebP(string $original, string $ext, int $quality = 80): ?string
    {
        if (!function_exists('imagewebp')) {
            return null;
        }
        $source = match (strtolower($ext)) {
            'jpg', 'jpeg' => @imagecreatefromjpeg($original),
            'png' => @imagecreatefrompng($original),
            default => false,
        };
        if (!$source) {
            return null;
        }

        $width = imagesx($source);
        $height = imagesy($source);
        if ($width <= 0 || $height <= 0) {
            imagedestroy($source);
            return null;
        }

        // JPEG 无 alpha；统一走真彩画布 + 全透明底，确保 PNG 透明通道不丢
        $canvas = imagecreatetruecolor($width, $height);
        imagealphablending($canvas, false);
        imagesavealpha($canvas, true);
        imagefill($canvas, 0, 0, imagecolorallocatealpha($canvas, 0, 0, 0, 127));
        imagecopy($canvas, $source, 0, 0, 0, 0, $width, $height);
        imagedestroy($source);

        ob_start();
        $ok = imagewebp($canvas, null, max(1, min(100, $quality)));
        $bytes = ob_get_clean();
        imagedestroy($canvas);
        return ($ok && is_string($bytes) && $bytes !== '') ? $bytes : null;
    }

    /** 文字水印：返回 false 表示无可用文字可绘制 */
    private static function drawText($canvas, array $config, ?string $font, int $width, int $height): bool
    {
        $hex = ltrim((string) $config['color'], '#');
        $color = imagecolorallocatealpha(
            $canvas,
            hexdec(substr($hex, 0, 2)),
            hexdec(substr($hex, 2, 2)),
            hexdec(substr($hex, 4, 2)),
            (int) round(127 * (1 - (int) $config['opacity'] / 100))
        );
        $text = (string) $config['text'];
        $size = max(10, min(72, (int) $config['fontSize']));

        if ($font && function_exists('imagettftext')) {
            if ($config['mode'] === 'tile') {
                self::drawTiled($canvas, $font, $text, $size, $color, $width, $height);
            } else {
                self::drawOnce($canvas, $font, $text, $size, $color, $width, $height, (string) $config['position']);
            }
            return true;
        }

        // 无 FreeType 时仅支持 ASCII 兜底；中文水印请按 README 配置字体与 PHP 环境
        $ascii = trim(preg_replace('/[^\x20-\x7E]+/', ' ', $text) ?? '');
        if ($ascii === '') {
            return false;
        }
        imagestring($canvas, 5, 10, max(4, $height - 20), $ascii, $color);
        return true;
    }

    /** 水印源图：支持与上传白名单一致的四种格式 */
    private static function loadWatermarkImage(string $path)
    {
        $ext = strtolower(pathinfo($path, PATHINFO_EXTENSION));
        return match ($ext) {
            'jpg', 'jpeg' => @imagecreatefromjpeg($path),
            'png' => @imagecreatefrompng($path),
            'webp' => @imagecreatefromwebp($path),
            'gif' => @imagecreatefromgif($path),
            default => false,
        };
    }

    /** 图片水印：等比缩放后按平铺或单处叠加，浓度复用文字水印的 opacity */
    private static function drawImageWatermark($canvas, string $path, array $config, int $width, int $height): void
    {
        $stamp = self::loadWatermarkImage($path);
        if (!$stamp) {
            return;
        }
        $sourceW = imagesx($stamp);
        $sourceH = imagesy($stamp);
        if ($sourceW <= 0 || $sourceH <= 0) {
            imagedestroy($stamp);
            return;
        }

        $targetW = max(16, min(600, (int) ($config['imageWidth'] ?? 160)));
        $targetW = min($targetW, max(16, $width));
        $targetH = max(1, (int) round($sourceH * $targetW / $sourceW));
        $resized = imagecreatetruecolor($targetW, $targetH);
        imagealphablending($resized, false);
        imagesavealpha($resized, true);
        imagefill($resized, 0, 0, imagecolorallocatealpha($resized, 0, 0, 0, 127));
        imagecopyresampled($resized, $stamp, 0, 0, 0, 0, $targetW, $targetH, $sourceW, $sourceH);
        imagedestroy($stamp);
        self::applyOpacity($resized, max(5, min(100, (int) ($config['opacity'] ?? 18))));

        if (($config['mode'] ?? 'tile') === 'tile') {
            $stepX = max($targetW + 48, 80);
            $stepY = max($targetH + 48, 80);
            $row = 0;
            for ($y = -$stepY; $y < $height + $stepY; $y += $stepY, $row++) {
                $offset = $row % 2 ? (int) ($stepX / 2) : 0;
                for ($x = -$stepX; $x < $width + $stepX; $x += $stepX) {
                    imagecopy($canvas, $resized, (int) ($x + $offset), (int) $y, 0, 0, $targetW, $targetH);
                }
            }
        } else {
            $pad = 12;
            switch ((string) ($config['position'] ?? 'bottom-right')) {
                case 'top-left':
                    $x = $pad;
                    $y = $pad;
                    break;
                case 'top-right':
                    $x = $width - $targetW - $pad;
                    $y = $pad;
                    break;
                case 'center':
                    $x = ($width - $targetW) / 2;
                    $y = ($height - $targetH) / 2;
                    break;
                case 'bottom-left':
                    $x = $pad;
                    $y = $height - $targetH - $pad;
                    break;
                default:
                    $x = $width - $targetW - $pad;
                    $y = $height - $targetH - $pad;
            }
            imagecopy(
                $canvas,
                $resized,
                (int) max(-$targetW, min($width, $x)),
                (int) max(-$targetH, min($height, $y)),
                0, 0, $targetW, $targetH
            );
        }
        imagedestroy($resized);
    }

    /** 整体降低水印图透明度：仅调整 alpha 通道，保留原始 RGB */
    private static function applyOpacity($image, int $opacity): void
    {
        if ($opacity >= 100) {
            return;
        }
        $width = imagesx($image);
        $height = imagesy($image);
        for ($y = 0; $y < $height; $y++) {
            for ($x = 0; $x < $width; $x++) {
                $rgba = imagecolorat($image, $x, $y);
                $alpha = ($rgba >> 24) & 0x7F;
                if ($alpha === 127) {
                    continue;
                }
                $next = (int) round(127 - (127 - $alpha) * $opacity / 100);
                imagesetpixel($image, $x, $y, ($next << 24) | ($rgba & 0x00FFFFFF));
            }
        }
    }

    private static function drawTiled($canvas, string $font, string $text, int $size, int $color, int $width, int $height): void
    {
        $angle = -30;
        $box = @imagettfbbox($size, $angle, $font, $text);
        if (!$box) {
            return;
        }
        $tw = max($box[0], $box[2], $box[4], $box[6]) - min($box[0], $box[2], $box[4], $box[6]);
        $th = max($box[1], $box[3], $box[5], $box[7]) - min($box[1], $box[3], $box[5], $box[7]);
        $stepX = max(80, $tw + 60);
        $stepY = max(60, $th + 50);
        $row = 0;
        for ($y = -$stepY; $y < $height + $stepY; $y += $stepY, $row++) {
            $offset = $row % 2 ? (int) ($stepX / 2) : 0;
            for ($x = -$stepX; $x < $width + $stepX; $x += $stepX) {
                @imagettftext($canvas, $size, $angle, (int) ($x + $offset), (int) $y, $color, $font, $text);
            }
        }
    }

    private static function drawOnce($canvas, string $font, string $text, int $size, int $color, int $width, int $height, string $position): void
    {
        $box = @imagettfbbox($size, 0, $font, $text);
        if (!$box) {
            return;
        }
        $tw = max($box[0], $box[2], $box[4], $box[6]) - min($box[0], $box[2], $box[4], $box[6]);
        $th = max($box[1], $box[3], $box[5], $box[7]) - min($box[1], $box[3], $box[5], $box[7]);
        $pad = 12;
        switch ($position) {
            case 'top-left':
                $x = $pad;
                $y = $th + $pad;
                break;
            case 'top-right':
                $x = $width - $tw - $pad;
                $y = $th + $pad;
                break;
            case 'center':
                $x = ($width - $tw) / 2;
                $y = ($height + $th) / 2;
                break;
            case 'bottom-left':
                $x = $pad;
                $y = $height - $pad;
                break;
            default:
                $x = $width - $tw - $pad;
                $y = $height - $pad;
        }
        @imagettftext(
            $canvas,
            $size,
            0,
            (int) max(-$tw, min($width, $x)),
            (int) max($th, min($height, $y)),
            $color,
            $font,
            $text
        );
    }
}
