<?php

namespace app\common;

use think\facade\Db;

/**
 * 文章静态 HTML 渲染。
 *
 * SPA 的 index.html 只有空的 #app，搜索引擎（尤其百度）不执行 JS 时抓不到正文。
 * 这里在服务端把文章标题、SEO 元信息和正文填进同一个壳：
 * - 浏览器：Vue 挂载时接管 #app，用户看到的仍是完整交互页面；
 * - 爬虫/社交抓取：不执行 JS，直接拿到语义化正文。
 * 两边内容一致，不属于 cloaking。
 */
class ArticleHtml
{
    /** 用站点配置覆盖 index.html 里的静态 title/description/keywords */
    public static function applySiteMeta(string $html): string
    {
        $web = self::config('web_config');
        $profile = self::config('profile');
        $title = (string) ($web['title'] ?? 'BitSpark');
        $subtitle = (string) ($web['subtitle'] ?? '');
        $fullTitle = implode(' · ', array_filter([$title, $subtitle], 'strlen'));

        $html = self::replaceTitle($html, $fullTitle !== '' ? $fullTitle : 'BitSpark');
        $html = self::replaceMeta($html, 'description', (string) ($web['seoDescription'] ?? ''));
        return self::replaceMeta($html, 'keywords', (string) ($web['keywords'] ?? ''));
    }

    /**
     * 生成注入文章内容的完整页面。
     * 文章不存在、草稿/审核中或加密时返回 null，调用方回退到普通 SPA 壳。
     */
    public static function page(string $id, string $shell): ?string
    {
        if (!preg_match('/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i', $id)) {
            return null;
        }

        $row = Db::name('article')->where('id', $id)->whereNull('delete_time')->find();
        if (!$row) {
            return null;
        }
        $row = is_array($row) ? $row : $row->toArray();
        if (!in_array((string) ($row['status'] ?? ''), ['published', 'no_home'], true)) {
            return null;
        }
        if (!empty($row['is_encrypt'])) {
            return null;
        }

        $config = json_decode((string) ($row['config'] ?? ''), true);
        $config = is_array($config) ? $config : [];
        $web = self::config('web_config');

        $title = trim((string) ($row['title'] ?? ''));
        $siteTitle = (string) ($web['title'] ?? 'BitSpark');
        $subtitle = (string) ($web['subtitle'] ?? '');
        $fullTitle = implode(' · ', array_filter([$title, $siteTitle, $subtitle], 'strlen'));

        $description = trim((string) ($config['seoDescription'] ?? ''));
        if ($description === '') {
            $description = trim((string) ($row['abstract'] ?? ''));
        }
        if ($description === '') {
            $description = mb_substr(self::plain((string) ($row['content'] ?? '')), 0, 160);
        }
        $keywords = trim((string) ($config['keywords'] ?? ''));
        if ($keywords === '') {
            $keywords = (string) ($web['keywords'] ?? '');
        }

        $scheme = (!empty($_SERVER['HTTPS']) && strtolower((string) $_SERVER['HTTPS']) !== 'off') ? 'https' : 'http';
        $host = (string) ($_SERVER['HTTP_HOST'] ?? 'localhost');
        $canonical = $scheme . '://' . $host . '/article/' . $id;
        $cover = self::safeUrl((string) ($row['cover'] ?? ''));
        $coverAbsolute = $cover !== '' ? self::absolute($cover, $scheme, $host) : '';
        $body = self::toHtml((string) ($row['content'] ?? ''));
        $author = trim((string) ($row['author'] ?? ''));

        $html = self::replaceTitle($shell, $fullTitle !== '' ? $fullTitle : 'BitSpark');
        $html = self::replaceMeta($html, 'description', $description);
        $html = self::replaceMeta($html, 'keywords', $keywords);

        $structured = [
            '@context' => 'https://schema.org',
            '@type' => 'Article',
            'headline' => $title,
            'description' => $description,
            'datePublished' => (string) ($row['create_time'] ?? ''),
            'dateModified' => (string) ($row['update_time'] ?? $row['create_time'] ?? ''),
            'author' => ['@type' => 'Person', 'name' => $author !== '' ? $author : $siteTitle],
            'mainEntityOfPage' => ['@type' => 'WebPage', '@id' => $canonical],
        ];
        if ($coverAbsolute !== '') {
            $structured['image'] = $coverAbsolute;
        }

        $headExtra = implode("\n", [
            '    <link rel="canonical" href="' . self::esc($canonical) . '" />',
            '    <meta property="og:type" content="article" />',
            '    <meta property="og:title" content="' . self::esc($fullTitle) . '" />',
            '    <meta property="og:description" content="' . self::esc($description) . '" />',
            $coverAbsolute !== '' ? '    <meta property="og:image" content="' . self::esc($coverAbsolute) . '" />' : '',
            '    <meta name="twitter:card" content="summary_large_image" />',
            '    <script type="application/ld+json">' . json_encode(
                $structured,
                JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES | JSON_HEX_TAG | JSON_HEX_AMP
            ) . '</script>',
            '    <style>' . self::previewStyle() . '</style>',
        ]);
        $html = str_replace('</head>', $headExtra . "\n  </head>", $html);

        $article = '<article class="seo-article">'
            . '<h1>' . self::esc($title) . '</h1>'
            . '<p class="seo-article__meta">'
            . self::esc($author !== '' ? 'BY ' . $author . ' · ' : '')
            . self::esc((string) ($row['create_time'] ?? ''))
            . '</p>'
            . ($coverAbsolute !== '' ? '<img class="seo-article__cover" src="' . self::esc($coverAbsolute) . '" alt="' . self::esc($title) . '" />' : '')
            . '<div class="seo-article__content">' . $body . '</div>'
            . '</article>';

        return str_replace('<div id="app"></div>', '<div id="app">' . $article . '</div>', $html);
    }

    /** Markdown 转语义化 HTML，覆盖博客正文常用语法 */
    public static function toHtml(string $markdown): string
    {
        $lines = preg_split('/\r\n|\r|\n/', $markdown) ?: [];
        $count = count($lines);
        $out = [];
        $i = 0;

        while ($i < $count) {
            $line = $lines[$i];

            // 围栏代码块
            if (preg_match('/^\s*```([^`]*)\s*$/', $line, $match)) {
                $lang = strtolower(trim($match[1]));
                $code = [];
                $i++;
                while ($i < $count && !preg_match('/^\s*```\s*$/', $lines[$i])) {
                    $code[] = $lines[$i];
                    $i++;
                }
                $i++;
                $class = $lang !== '' && preg_match('/^[a-z0-9+#-]{1,20}$/', $lang)
                    ? ' class="language-' . $lang . '"' : '';
                $out[] = '<pre><code' . $class . '>' . self::esc(implode("\n", $code)) . '</code></pre>';
                continue;
            }

            // 空行
            if (trim($line) === '') {
                $i++;
                continue;
            }

            // ATX 标题
            if (preg_match('/^(#{1,6})\s+(.*)$/', $line, $match)) {
                $level = strlen($match[1]);
                $out[] = '<h' . $level . '>' . self::inline(trim($match[2])) . '</h' . $level . '>';
                $i++;
                continue;
            }

            // 水平线
            if (preg_match('/^\s*(?:-{3,}|\*{3,}|_{3,})\s*$/', $line)) {
                $out[] = '<hr />';
                $i++;
                continue;
            }

            // 引用（递归处理内部段落）
            if (preg_match('/^\s*>\s?(.*)$/', $line, $match)) {
                $quote = [];
                while ($i < $count && preg_match('/^\s*>\s?(.*)$/', $lines[$i], $quoted)) {
                    $quote[] = $quoted[1];
                    $i++;
                }
                $out[] = '<blockquote>' . self::toHtml(implode("\n", $quote)) . '</blockquote>';
                continue;
            }

            // 表格
            if (strpos($line, '|') !== false && $i + 1 < $count
                && preg_match('/^\s*\|?[\s:|-]+\|[\s:|-]*$/', $lines[$i + 1])) {
                $headers = self::cells($line);
                $i += 2;
                $rows = [];
                while ($i < $count && strpos($lines[$i], '|') !== false && trim($lines[$i]) !== '') {
                    $rows[] = self::cells($lines[$i]);
                    $i++;
                }
                $thead = '';
                foreach ($headers as $cell) {
                    $thead .= '<th>' . self::inline($cell) . '</th>';
                }
                $tbody = '';
                foreach ($rows as $row) {
                    $cells = '';
                    foreach ($row as $cell) {
                        $cells .= '<td>' . self::inline($cell) . '</td>';
                    }
                    $tbody .= '<tr>' . $cells . '</tr>';
                }
                $out[] = '<table><thead><tr>' . $thead . '</tr></thead><tbody>' . $tbody . '</tbody></table>';
                continue;
            }

            // 列表
            if (preg_match('/^\s*([-*+]|\d+[.)])\s+(.*)$/', $line, $match)) {
                $ordered = (bool) preg_match('/^\d/', $match[1]);
                $items = [];
                while ($i < $count && preg_match('/^\s*([-*+]|\d+[.)])\s+(.*)$/', $lines[$i], $listed)) {
                    $content = $listed[2];
                    if (preg_match('/^\[([ xX])\]\s+(.*)$/', $content, $task)) {
                        $checked = strtolower($task[1]) === 'x' ? ' checked' : '';
                        $content = '<input type="checkbox" disabled' . $checked . ' /> ' . self::inline($task[2]);
                    } else {
                        $content = self::inline($content);
                    }
                    $items[] = '<li>' . $content . '</li>';
                    $i++;
                }
                $tag = $ordered ? 'ol' : 'ul';
                $out[] = '<' . $tag . '>' . implode('', $items) . '</' . $tag . '>';
                continue;
            }

            // 普通段落：合并连续的文本行
            $paragraph = [$line];
            $i++;
            while ($i < $count && trim($lines[$i]) !== '' && !self::isBlockStart($lines[$i])) {
                $paragraph[] = $lines[$i];
                $i++;
            }
            $out[] = '<p>' . nl2br(self::inline(implode("\n", $paragraph))) . '</p>';
        }

        return implode("\n", $out);
    }

    private static function isBlockStart(string $line): bool
    {
        return (bool) preg_match('/^\s*(#{1,6}\s|```|>\s|([-*+]|\d+[.)])\s|(-{3,}|\*{3,}|_{3,})\s*$|\|)/', $line);
    }

    /** @return string[] */
    private static function cells(string $line): array
    {
        $line = trim($line);
        $line = preg_replace('/^\||\|$/', '', $line) ?? $line;
        return array_map(fn($cell) => trim($cell), explode('|', $line));
    }

    /** 行内标记：先转义，再用占位符隔离代码/图片/链接，最后处理强调 */
    private static function inline(string $text): string
    {
        $text = self::esc($text);
        $stash = [];
        $keep = function (string $html) use (&$stash): string {
            // 占位符不能含下划线/星号，否则会被后面的强调正则误伤
            $key = '@@BSPINLINE' . count($stash) . '@@';
            $stash[$key] = $html;
            return $key;
        };

        $text = preg_replace_callback('/`([^`]+)`/', function ($m) use ($keep) {
            return $keep('<code>' . $m[1] . '</code>');
        }, $text) ?? $text;

        $text = preg_replace_callback('/!\[([^\]]*)\]\(([^\s]+)(?:\s+["\'][^"\']*["\'])?\)/', function ($m) use ($keep) {
            $url = self::safeUrl(html_entity_decode($m[2], ENT_QUOTES, 'UTF-8'));
            return $url === '' ? $m[1] : $keep(
                '<img src="' . self::esc($url) . '" alt="' . $m[1] . '" loading="lazy" />'
            );
        }, $text) ?? $text;

        $text = preg_replace_callback('/\[([^\]]+)\]\(([^\s]+)(?:\s+["\'][^"\']*["\'])?\)/', function ($m) use ($keep) {
            $url = self::safeUrl(html_entity_decode($m[2], ENT_QUOTES, 'UTF-8'));
            return $url === '' ? $m[1] : $keep(
                '<a href="' . self::esc($url) . '" rel="nofollow">' . $m[1] . '</a>'
            );
        }, $text) ?? $text;

        $text = preg_replace('/~~(.+?)~~/s', '<del>$1</del>', $text) ?? $text;
        $text = preg_replace('/\*\*(.+?)\*\*/s', '<strong>$1</strong>', $text) ?? $text;
        $text = preg_replace('/__(.+?)__/s', '<strong>$1</strong>', $text) ?? $text;
        $text = preg_replace('/(?<!\*)\*(?!\*)(.+?)(?<!\*)\*(?!\*)/s', '<em>$1</em>', $text) ?? $text;
        $text = preg_replace('/(?<!_)_(?!_)(.+?)(?<!_)_(?!_)/s', '<em>$1</em>', $text) ?? $text;

        return strtr($text, $stash);
    }

    /** 描述回退用的纯文本 */
    private static function plain(string $content): string
    {
        $plain = preg_replace('/!?\[([^\]]*)\]\([^)]*\)/', '$1', $content) ?? '';
        $plain = preg_replace('/[#*`>~_|\[\]()-]/u', '', $plain) ?? '';
        $plain = strip_tags($plain);
        return trim(preg_replace('/\s+/u', ' ', $plain) ?? '');
    }

    /** 只放行站内路径与常规 http(s) 外链，阻断 javascript:/data: 等危险协议 */
    private static function safeUrl(string $url): string
    {
        $url = trim($url);
        if ($url === '' || preg_match('/^(javascript|data|vbscript):/i', $url)) {
            return '';
        }
        if (preg_match('#^https?://#i', $url)) {
            return $url;
        }
        if (strpos($url, '/') === 0 && strpos($url, '//') !== 0) {
            return $url;
        }
        return '';
    }

    private static function absolute(string $url, string $scheme, string $host): string
    {
        return strpos($url, '/') === 0 ? $scheme . '://' . $host . $url : $url;
    }

    private static function replaceTitle(string $html, string $title): string
    {
        $replaced = preg_replace_callback(
            '/<title\b[^>]*>.*?<\/title>/is',
            fn() => '<title>' . self::esc($title) . '</title>',
            $html,
            1
        );
        if ($replaced !== null && $replaced !== $html) {
            return $replaced;
        }
        return str_replace('</head>', '<title>' . self::esc($title) . '</title>' . "\n  </head>", $html);
    }

    private static function replaceMeta(string $html, string $name, string $content): string
    {
        $tag = '<meta name="' . self::esc($name) . '" content="' . self::esc($content) . '" />';
        $pattern = '/<meta\b[^>]*\bname=["\']' . preg_quote($name, '/') . '["\'][^>]*>/i';
        if (preg_match($pattern, $html)) {
            return preg_replace_callback($pattern, fn() => $tag, $html, 1) ?? $html;
        }
        return str_replace('</head>', '    ' . $tag . "\n  </head>", $html);
    }

    private static function config(string $name): array
    {
        $value = Db::name('config')->where('name', $name)->value('value');
        $decoded = is_string($value) ? json_decode($value, true) : null;
        return is_array($decoded) ? $decoded : [];
    }

    private static function esc(string $value): string
    {
        return htmlspecialchars($value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }

    /** 爬虫看到的静态正文样式：跟随站点明暗主题，保持 HUD 硬边风格 */
    private static function previewStyle(): string
    {
        return '.seo-article{max-width:860px;margin:0 auto;padding:40px 20px 96px;'
            . 'font-family:-apple-system,BlinkMacSystemFont,"Segoe UI","PingFang SC","Microsoft YaHei",sans-serif;'
            . 'font-size:16px;line-height:1.9;color:var(--color-foreground)}'
            . '.seo-article h1{font-size:30px;line-height:1.4;border-left:4px solid var(--color-primary);padding-left:16px;margin:0 0 16px}'
            . '.seo-article h2{font-size:22px;margin:36px 0 14px;border-bottom:1px solid var(--color-border);padding-bottom:8px}'
            . '.seo-article h3,.seo-article h4{font-size:18px;margin:28px 0 10px}'
            . '.seo-article__meta{font-size:12px;letter-spacing:.08em;color:var(--color-gray-400);margin:0 0 28px}'
            . '.seo-article__cover{max-width:100%;height:auto;display:block;margin-bottom:28px}'
            . '.seo-article img{max-width:100%;height:auto}'
            . '.seo-article pre{overflow:auto;border:1px solid var(--color-border);padding:16px;line-height:1.6}'
            . '.seo-article code{font-family:Consolas,Monaco,monospace;font-size:.9em}'
            . '.seo-article blockquote{border-left:3px solid var(--color-primary);margin:20px 0;padding:4px 16px;background:var(--color-surface)}'
            . '.seo-article table{border-collapse:collapse;width:100%}'
            . '.seo-article th,.seo-article td{border:1px solid var(--color-border);padding:8px 12px;text-align:left}'
            . '.seo-article a{color:var(--color-primary)}'
            . '.seo-article hr{border:0;border-top:1px solid var(--color-border);margin:32px 0}';
    }
}
