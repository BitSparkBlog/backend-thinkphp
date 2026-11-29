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
        } else {
            // 无 FreeType 时仅支持 ASCII 兜底；中文水印请按 README 配置字体与 PHP 环境
            $ascii = trim(preg_replace('/[^\x20-\x7E]+/', ' ', $text) ?? '');
            if ($ascii === '') {
                imagedestroy($canvas);
                return null;
            }
            imagestring($canvas, 5, 10, max(4, $height - 20), $ascii, $color);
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
