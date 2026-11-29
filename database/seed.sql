-- ============================================================
-- BitSpark 博客种子数据
-- 导入方式：mysql -u bitspark -p bitspark < database/seed.sql
-- 使用 INSERT IGNORE，重复导入不会因主键/唯一键冲突中断
-- ============================================================

SET NAMES utf8mb4;

INSERT IGNORE INTO `bs_admin_user` (`id`, `username`, `password`, `nickname`, `avatar`, `role`, `status`, `last_login`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 'admin', '$2y$10$m9ytV/0aztZksNmIixYdC.zUplOb9FjWdCv5n.HKCKHVuzFZuDTXO', '超级管理员', '/images/sam.png', 'superadmin', 1, NULL, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, 'editor', '$2y$10$m9ytV/0aztZksNmIixYdC.zUplOb9FjWdCv5n.HKCKHVuzFZuDTXO', '内容编辑', '/images/sam.png', 'editor', 1, NULL, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_cate` (`id`, `name`, `url`, `icon`, `description`, `parent_id`, `sort`, `article_count`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '前端开发', 'frontend', 'code', 'Vue / React / 工程化', 0, 1, 18, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, '后端技术', 'backend', 'server', 'PHP / Node / 数据库', 0, 2, 12, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (3, '算法与数据结构', 'algorithm', 'brain', '刷题笔记与题解', 0, 3, 9, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (4, 'UI 设计', 'design', 'palette', '界面设计与交互', 0, 4, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (5, '生活随笔', 'life', 'coffee', '记录生活中的小确幸', 0, 5, 11, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (6, '运维部署', 'devops', 'rocket', 'Docker / Nginx / CI', 0, 6, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (7, '学习笔记', 'notes', 'book', '各类学习资料整理', 0, 7, 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (71, '计算机网络', 'network', '', '', 7, 1, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (72, '操作系统', 'os', '', '', 7, 2, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (73, '数据库原理', 'db', '', '', 7, 3, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_tag` (`id`, `name`, `color`, `article_count`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 'Vue3', '#42b883', 14, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, 'TypeScript', '#3178c6', 12, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (3, 'Vite', '#646cff', 9, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (4, 'React', '#61dafb', 8, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (5, 'TailwindCSS', '#38bdf8', 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (6, 'Node.js', '#68a063', 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (7, 'FastAPI', '#009688', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (8, 'PHP', '#777bb4', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (9, 'Docker', '#2496ed', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (10, 'Nginx', '#009639', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (11, 'MySQL', '#00758f', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (12, '算法', '#f59e0b', 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (13, '性能优化', '#ef4444', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (14, '源码阅读', '#8b5cf6', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (15, 'Design', '#ec4899', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (16, 'Sass', '#cf649a', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (17, 'Pinia', '#ffd859', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (18, 'Git', '#f05032', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (19, 'UniApp', '#2b9939', 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (20, '随笔', '#0ea5e9', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_article` (`id`, `title`, `abstract`, `content`, `cover`, `author`, `status`, `type`, `is_top`, `is_encrypt`, `password`, `read_count`, `like_count`, `share_count`, `comment_count`, `config`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 'Vue3 组合式 API 完全指南：从 setup 到逻辑复用', '组合式 API 是 Vue3 最核心的变化。本文从 setup 语法糖、响应式原理、生命周期到自定义 Hook 的抽取，系统梳理组合式 API 的实践路径。', '> 本文收录于「前端开发」分类，涉及 Vue3、TypeScript、Vite 等技术点。

## 背景

组合式 API 是 Vue3 最核心的变化。本文从 setup 语法糖、响应式原理、生命周期到自定义 Hook 的抽取，系统梳理组合式 API 的实践路径。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 1 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-1/900/560', '比特君', 'published', 'default', 1, 0, '', 437, 65, 11, 20, '{"top":true,"status":"published","cover":"https://picsum.photos/seed/cover-1/900/560","type":"default"}', '2025-06-17 10:00:00', '2025-06-15 10:00:00', NULL),
  (2, 'Vite 插件开发实战：写一个自动生成路由的插件', '约定式路由能大幅减少样板代码。本文基于 Vite 的插件钩子，实现一个扫描 pages 目录自动生成路由表的插件。', '> 本文收录于「前端开发」分类，涉及 Vite、Node.js、源码阅读 等技术点。

## 背景

约定式路由能大幅减少样板代码。本文基于 Vite 的插件钩子，实现一个扫描 pages 目录自动生成路由表的插件。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 2 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-2/900/560', '比特君', 'published', 'default', 1, 0, '', 574, 118, 18, 37, '{"top":true,"status":"published","cover":"https://picsum.photos/seed/cover-2/900/560","type":"default"}', '2025-06-08 10:00:00', '2025-06-07 10:00:00', NULL),
  (3, 'TailwindCSS v4 迁移笔记：从配置式到 CSS-first', 'v4 用 @theme 取代了 tailwind.config.js，自定义工具类与 dark variant 的写法都发生了变化。', '> 本文收录于「前端开发」分类，涉及 TailwindCSS、Sass、Vite 等技术点。

## 背景

v4 用 @theme 取代了 tailwind.config.js，自定义工具类与 dark variant 的写法都发生了变化。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 3 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-3/900/560', '比特君', 'published', 'default', 0, 0, '', 711, 171, 25, 8, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-3/900/560","type":"default"}', '2025-05-30 10:00:00', '2025-05-30 10:00:00', NULL),
  (4, 'Pinia 状态管理的五种设计模式', '从基础 Store 到组合式 Store、持久化、模块拆分，总结在实际项目中提炼出来的五种状态组织方式。', '> 本文收录于「前端开发」分类，涉及 Vue3、Pinia、TypeScript 等技术点。

## 背景

从基础 Store 到组合式 Store、持久化、模块拆分，总结在实际项目中提炼出来的五种状态组织方式。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 4 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-4/900/560', '比特君', 'published', 'default', 0, 0, '', 848, 224, 32, 25, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-4/900/560","type":"default"}', '2025-05-21 10:00:00', '2025-05-22 10:00:00', NULL),
  (5, '手写一个 Masonry 瀑布流组件', 'React-masonry-css 很好用，但自己实现一遍才能理解高度分配与响应式列数的取舍。', '> 本文收录于「前端开发」分类，涉及 Vue3、性能优化、Design 等技术点。

## 背景

React-masonry-css 很好用，但自己实现一遍才能理解高度分配与响应式列数的取舍。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 5 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-5/900/560', '比特君', 'published', 'default', 0, 0, '', 985, 57, 39, 42, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-5/900/560","type":"default"}', '2025-05-12 10:00:00', '2025-05-14 10:00:00', NULL),
  (6, 'React 18 并发特性在真实项目中的落地', 'useTransition 与 useDeferredValue 到底该在什么场景用？本文用一次长列表搜索优化的经历来说明。', '> 本文收录于「前端开发」分类，涉及 React、性能优化 等技术点。

## 背景

useTransition 与 useDeferredValue 到底该在什么场景用？本文用一次长列表搜索优化的经历来说明。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 6 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-6/900/560', '比特君', 'published', 'default', 0, 0, '', 1122, 110, 6, 13, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-6/900/560","type":"default"}', '2025-05-03 10:00:00', '2025-05-01 10:00:00', NULL),
  (7, '从 0 到 1 实现一个 Markdown 渲染器', 'markdown-it、highlight.js、KaTeX 的组合与踩坑记录，包含代码块复制、行号、折叠等增强。', '> 本文收录于「前端开发」分类，涉及 TypeScript、源码阅读、TailwindCSS 等技术点。

## 背景

markdown-it、highlight.js、KaTeX 的组合与踩坑记录，包含代码块复制、行号、折叠等增强。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 7 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-7/900/560', '比特君', 'published', 'default', 0, 0, '', 1259, 163, 13, 30, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-7/900/560","type":"default"}', '2025-04-24 10:00:00', '2025-04-23 10:00:00', NULL),
  (8, 'CSS 现代布局：Grid 与 Flex 的边界在哪里', '很多人把 Grid 当成 Flex 的替代品，其实两者解决的是不同维度的问题。', '> 本文收录于「前端开发」分类，涉及 Design、Sass 等技术点。

## 背景

很多人把 Grid 当成 Flex 的替代品，其实两者解决的是不同维度的问题。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 8 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-8/900/560', '比特君', 'published', 'default', 0, 0, '', 1396, 216, 20, 47, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-8/900/560","type":"default"}', '2025-04-15 10:00:00', '2025-04-15 10:00:00', NULL),
  (9, '前端性能优化清单：从 FCP 到 INP', '整理了一份可执行的前端性能优化清单，每一项都标注了预期收益与实施成本。', '> 本文收录于「前端开发」分类，涉及 性能优化、Vite、TypeScript 等技术点。

## 背景

整理了一份可执行的前端性能优化清单，每一项都标注了预期收益与实施成本。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 9 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-9/900/560', '比特君', 'published', 'default', 0, 0, '', 1533, 49, 27, 18, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-9/900/560","type":"default"}', '2025-04-06 10:00:00', '2025-04-07 10:00:00', NULL),
  (10, 'TypeScript 类型体操入门：从 Partial 到递归类型', '类型编程并不神秘，掌握条件类型、映射类型、infer 三件套就能写出绝大多数工具类型。', '> 本文收录于「前端开发」分类，涉及 TypeScript、源码阅读 等技术点。

## 背景

类型编程并不神秘，掌握条件类型、映射类型、infer 三件套就能写出绝大多数工具类型。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 10 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-10/900/560', '比特君', 'published', 'default', 0, 0, '', 1670, 102, 34, 35, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-10/900/560","type":"default"}', '2025-03-28 10:00:00', '2025-03-30 10:00:00', NULL),
  (11, 'UniApp-X 开发跨端应用的体验与坑', '一套代码同时跑 H5、小程序与 App，听起来很美好，实际开发中要注意很多平台差异。', '> 本文收录于「前端开发」分类，涉及 UniApp、Vue3 等技术点。

## 背景

一套代码同时跑 H5、小程序与 App，听起来很美好，实际开发中要注意很多平台差异。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 11 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-11/900/560', '比特君', 'no_home', 'default', 0, 0, '', 1807, 155, 41, 6, '{"top":false,"status":"no_home","cover":"https://picsum.photos/seed/cover-11/900/560","type":"default"}', '2025-03-19 10:00:00', '2025-03-17 10:00:00', NULL),
  (12, 'CSS 变量驱动的暗色模式实现方案', '用 CSS 自定义属性 + class 切换，实现零闪烁、支持系统偏好跟随的暗色模式。', '> 本文收录于「前端开发」分类，涉及 Design、Sass、TailwindCSS 等技术点。

## 背景

用 CSS 自定义属性 + class 切换，实现零闪烁、支持系统偏好跟随的暗色模式。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 12 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-12/900/560', '比特君', 'published', 'default', 0, 0, '', 1944, 208, 8, 23, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-12/900/560","type":"default"}', '2025-03-10 10:00:00', '2025-03-09 10:00:00', NULL),
  (13, 'FastAPI 快速上手：从依赖注入到后台任务', 'FastAPI 的依赖注入系统非常好用，本文结合一个真实的接口服务示例讲解它的设计思想。', '> 本文收录于「后端技术」分类，涉及 FastAPI、Node.js 等技术点。

## 背景

FastAPI 的依赖注入系统非常好用，本文结合一个真实的接口服务示例讲解它的设计思想。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 13 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-13/900/560', '比特君', 'published', 'default', 0, 0, '', 2081, 41, 15, 40, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-13/900/560","type":"default"}', '2025-03-01 10:00:00', '2025-03-01 10:00:00', NULL),
  (14, 'PHP 接口安全审计实战：从请求分析到修复', '记录一次对第三方 PHP 项目的安全审计过程，包括越权、SQL 注入、文件上传等常见问题。', '> 本文收录于「后端技术」分类，涉及 PHP、MySQL 等技术点。

## 背景

记录一次对第三方 PHP 项目的安全审计过程，包括越权、SQL 注入、文件上传等常见问题。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 14 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-14/900/560', '比特君', 'published', 'default', 0, 0, '', 2218, 94, 22, 11, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-14/900/560","type":"default"}', '2025-02-20 10:00:00', '2025-02-21 10:00:00', NULL),
  (15, 'MySQL 索引优化：为什么你的查询没走索引', '通过 EXPLAIN 分析执行计划，总结出十种最常见导致索引失效的写法。', '> 本文收录于「后端技术」分类，涉及 MySQL、性能优化 等技术点。

## 背景

通过 EXPLAIN 分析执行计划，总结出十种最常见导致索引失效的写法。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 15 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-15/900/560', '比特君', 'published', 'default', 0, 0, '', 2355, 147, 29, 28, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-15/900/560","type":"default"}', '2025-02-11 10:00:00', '2025-02-13 10:00:00', NULL),
  (16, 'Node.js 流式处理大文件的最佳实践', '用 Stream 处理 GB 级文件，避免把内存吃满。包含背压处理与管道组合的技巧。', '> 本文收录于「后端技术」分类，涉及 Node.js、性能优化 等技术点。

## 背景

用 Stream 处理 GB 级文件，避免把内存吃满。包含背压处理与管道组合的技巧。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 16 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-16/900/560', '比特君', 'published', 'default', 0, 0, '', 2492, 200, 36, 45, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-16/900/560","type":"default"}', '2025-02-02 10:00:00', '2025-01-31 10:00:00', NULL),
  (17, '设计一个高可用的短链接服务', '从发号器、哈希算法到缓存穿透，拆解短链接系统的完整设计思路。', '> 本文收录于「后端技术」分类，涉及 MySQL、Node.js、Docker 等技术点。

## 背景

从发号器、哈希算法到缓存穿透，拆解短链接系统的完整设计思路。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 17 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-17/900/560', '比特君', 'published', 'default', 0, 0, '', 2629, 33, 43, 16, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-17/900/560","type":"default"}', '2025-01-24 10:00:00', '2025-01-23 10:00:00', NULL),
  (18, 'Docker 多阶段构建：把镜像从 1.2G 压到 80M', '一次 Node 项目镜像瘦身的完整记录，包含依赖分层、构建缓存与 .dockerignore 技巧。', '> 本文收录于「运维部署」分类，涉及 Docker、性能优化 等技术点。

## 背景

一次 Node 项目镜像瘦身的完整记录，包含依赖分层、构建缓存与 .dockerignore 技巧。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 18 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-18/900/560', '比特君', 'published', 'default', 0, 0, '', 2766, 86, 10, 33, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-18/900/560","type":"default"}', '2025-01-15 10:00:00', '2025-01-15 10:00:00', NULL),
  (19, 'Nginx 反向代理配置速查手册', '整理了一份常用的 Nginx 配置片段，涵盖负载均衡、HTTPS、跨域、静态资源缓存。', '> 本文收录于「运维部署」分类，涉及 Nginx、Docker 等技术点。

## 背景

整理了一份常用的 Nginx 配置片段，涵盖负载均衡、HTTPS、跨域、静态资源缓存。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 19 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-19/900/560', '比特君', 'published', 'default', 0, 0, '', 2903, 139, 17, 4, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-19/900/560","type":"default"}', '2025-01-06 10:00:00', '2025-01-07 10:00:00', NULL),
  (20, 'GitHub Actions 自动化部署全流程', '从代码提交到服务器自动更新，用 Actions 串起构建、测试与部署的完整链路。', '> 本文收录于「运维部署」分类，涉及 Git、Docker、Nginx 等技术点。

## 背景

从代码提交到服务器自动更新，用 Actions 串起构建、测试与部署的完整链路。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 20 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-20/900/560', '比特君', 'published', 'default', 0, 0, '', 3040, 192, 24, 21, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-20/900/560","type":"default"}', '2024-12-28 10:00:00', '2024-12-30 10:00:00', NULL),
  (21, '二叉树的四种遍历方式与常见变体', '前中后序与层序遍历的递归/迭代实现，以及它们的应用场景。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

## 背景

前中后序与层序遍历的递归/迭代实现，以及它们的应用场景。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 21 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-21/900/560', '比特君', 'published', 'default', 0, 0, '', 3177, 25, 31, 38, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-21/900/560","type":"default"}', '2024-12-19 10:00:00', '2024-12-17 10:00:00', NULL),
  (22, '动态规划入门：从背包问题到状态压缩', '把 DP 拆成「状态定义 + 转移方程 + 边界」三步，很多题目就不再可怕。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

## 背景

把 DP 拆成「状态定义 + 转移方程 + 边界」三步，很多题目就不再可怕。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 22 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-22/900/560', '比特君', 'no_home', 'default', 0, 0, '', 3314, 78, 38, 9, '{"top":false,"status":"no_home","cover":"https://picsum.photos/seed/cover-22/900/560","type":"default"}', '2024-12-10 10:00:00', '2024-12-09 10:00:00', NULL),
  (23, '并查集：解决连通性问题的利器', '路径压缩与按秩合并让并查集接近 O(1)，本文给出模板与四道典型例题。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

## 背景

路径压缩与按秩合并让并查集接近 O(1)，本文给出模板与四道典型例题。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 23 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-23/900/560', '比特君', 'published', 'default', 0, 0, '', 3451, 131, 5, 26, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-23/900/560","type":"default"}', '2024-12-01 10:00:00', '2024-12-01 10:00:00', NULL),
  (24, '滑动窗口技巧总结', '子数组/子串类问题的统一解法，配合两道硬题讲清窗口何时收缩。', '> 本文收录于「算法与数据结构」分类，涉及 算法、源码阅读 等技术点。

## 背景

子数组/子串类问题的统一解法，配合两道硬题讲清窗口何时收缩。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 24 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-24/900/560', '比特君', 'published', 'default', 0, 0, '', 3588, 184, 12, 43, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-24/900/560","type":"default"}', '2024-11-22 10:00:00', '2024-11-23 10:00:00', NULL),
  (25, '计算机网络：TCP 三次握手到底在确认什么', '从序列号同步的角度理解三次握手，以及为什么不是两次或四次。', '> 本文收录于「学习笔记」分类，涉及 算法 等技术点。

## 背景

从序列号同步的角度理解三次握手，以及为什么不是两次或四次。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 25 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-25/900/560', '比特君', 'published', 'default', 0, 0, '', 3725, 17, 19, 14, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-25/900/560","type":"default"}', '2024-11-13 10:00:00', '2024-11-15 10:00:00', NULL),
  (26, '操作系统：进程与线程的本质区别', '从资源分配与调度单位两个维度，讲清楚进程和线程到底差在哪里。', '> 本文收录于「学习笔记」分类，涉及 算法 等技术点。

## 背景

从资源分配与调度单位两个维度，讲清楚进程和线程到底差在哪里。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 26 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-26/900/560', '比特君', 'published', 'default', 0, 0, '', 3862, 70, 26, 31, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-26/900/560","type":"default"}', '2024-11-04 10:00:00', '2024-11-02 10:00:00', NULL),
  (27, '数据库原理：事务隔离级别与幻读', '四种隔离级别各自的并发问题，以及 MySQL 是如何用间隙锁解决幻读的。', '> 本文收录于「学习笔记」分类，涉及 MySQL、算法 等技术点。

## 背景

四种隔离级别各自的并发问题，以及 MySQL 是如何用间隙锁解决幻读的。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 27 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-27/900/560', '比特君', 'published', 'default', 0, 0, '', 3999, 123, 33, 48, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-27/900/560","type":"default"}', '2024-10-26 10:00:00', '2024-10-25 10:00:00', NULL),
  (28, '写给自己的一封信：关于坚持这件事', '坚持写作三年，我最大的感受是：真正难的不是开始，而是把一件事重复做下去。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

## 背景

坚持写作三年，我最大的感受是：真正难的不是开始，而是把一件事重复做下去。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 28 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-28/900/560', '比特君', 'published', 'default', 0, 0, '', 4136, 176, 40, 19, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-28/900/560","type":"default"}', '2024-10-17 10:00:00', '2024-10-17 10:00:00', NULL),
  (29, '城市漫步：在旧书店度过的一个下午', '偶然走进一家开了二十年的旧书店，闻着纸墨的味道，时间好像慢了下来。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

## 背景

偶然走进一家开了二十年的旧书店，闻着纸墨的味道，时间好像慢了下来。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 29 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-29/900/560', '比特君', 'published', 'default', 0, 0, '', 4273, 229, 7, 36, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-29/900/560","type":"default"}', '2024-10-08 10:00:00', '2024-10-09 10:00:00', NULL),
  (30, '我的 2024 年终总结', '换了一份工作、上线了两个开源项目、读了 18 本书。记录一下这一年的得与失。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

## 背景

换了一份工作、上线了两个开源项目、读了 18 本书。记录一下这一年的得与失。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 30 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-30/900/560', '比特君', 'published', 'default', 0, 0, '', 4410, 62, 14, 7, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-30/900/560","type":"default"}', '2024-09-29 10:00:00', '2024-10-01 10:00:00', NULL),
  (31, '深夜食堂：一个人也要好好吃饭', '加班回来给自己煮一碗面，是成年人最简单的治愈方式。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

## 背景

加班回来给自己煮一碗面，是成年人最简单的治愈方式。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 31 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-31/900/560', '比特君', 'published', 'default', 0, 0, '', 347, 115, 21, 24, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-31/900/560","type":"default"}', '2024-09-20 10:00:00', '2024-09-18 10:00:00', NULL),
  (32, '关于「专注」这件小事', '信息过载的时代，能把注意力完整地交给一件事，本身就是一种稀缺能力。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

## 背景

信息过载的时代，能把注意力完整地交给一件事，本身就是一种稀缺能力。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 32 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-32/900/560', '比特君', 'published', 'default', 0, 0, '', 484, 168, 28, 41, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-32/900/560","type":"default"}', '2024-09-11 10:00:00', '2024-09-10 10:00:00', NULL),
  (33, '设计系统入门：从颜色开始建立秩序', '一个可维护的设计系统，一定是从有限的设计令牌开始的。', '> 本文收录于「UI 设计」分类，涉及 Design、TailwindCSS 等技术点。

## 背景

一个可维护的设计系统，一定是从有限的设计令牌开始的。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 33 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-33/900/560', '比特君', 'no_home', 'default', 0, 0, '', 621, 221, 35, 12, '{"top":false,"status":"no_home","cover":"https://picsum.photos/seed/cover-33/900/560","type":"default"}', '2024-09-02 10:00:00', '2024-09-02 10:00:00', NULL),
  (34, '界面中的留白：less is more', '留白不是浪费空间，而是给视线留出呼吸的余地。', '> 本文收录于「UI 设计」分类，涉及 Design 等技术点。

## 背景

留白不是浪费空间，而是给视线留出呼吸的余地。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 34 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-34/900/560', '比特君', 'published', 'default', 0, 0, '', 758, 54, 42, 29, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-34/900/560","type":"default"}', '2024-08-24 10:00:00', '2024-08-25 10:00:00', NULL),
  (35, '暗色模式配色的一些经验', '暗色模式不是把白色换成黑色那么简单，需要重新建立层级与对比。', '> 本文收录于「UI 设计」分类，涉及 Design、Sass 等技术点。

## 背景

暗色模式不是把白色换成黑色那么简单，需要重新建立层级与对比。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 35 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-35/900/560', '比特君', 'published', 'default', 0, 0, '', 895, 107, 9, 46, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-35/900/560","type":"default"}', '2024-08-15 10:00:00', '2024-08-17 10:00:00', NULL),
  (36, '动效设计：让交互有温度的 8 个原则', '好的动效是「感觉不到它的存在」，却让整个产品变得顺畅。', '> 本文收录于「UI 设计」分类，涉及 Design、性能优化 等技术点。

## 背景

好的动效是「感觉不到它的存在」，却让整个产品变得顺畅。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 36 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-36/900/560', '比特君', 'published', 'default', 0, 0, '', 1032, 160, 16, 17, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-36/900/560","type":"default"}', '2024-08-06 10:00:00', '2024-08-04 10:00:00', NULL),
  (37, '微交互：按钮反馈如何做到恰到好处', '从 hover、active、ripple 到爱心粒子，聊聊按钮反馈的层次设计。', '> 本文收录于「UI 设计」分类，涉及 Design、Vue3 等技术点。

## 背景

从 hover、active、ripple 到爱心粒子，聊聊按钮反馈的层次设计。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 37 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-37/900/560', '比特君', 'published', 'default', 0, 0, '', 1169, 213, 23, 34, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-37/900/560","type":"default"}', '2024-07-28 10:00:00', '2024-07-27 10:00:00', NULL),
  (38, 'Vue3 源码阅读：响应式系统是如何工作的', '从 reactive、effect、track、trigger 四个核心函数入手，拆解 Vue3 的响应式实现。', '> 本文收录于「前端开发」分类，涉及 Vue3、源码阅读、TypeScript 等技术点。

## 背景

从 reactive、effect、track、trigger 四个核心函数入手，拆解 Vue3 的响应式实现。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 38 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-38/900/560', '比特君', 'published', 'default', 0, 0, '', 1306, 46, 30, 5, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-38/900/560","type":"default"}', '2024-07-19 10:00:00', '2024-07-19 10:00:00', NULL),
  (39, '从 Webpack 到 Vite：构建工具演进史', '为什么 Vite 在开发环境能这么快？ESM、esbuild 与按需编译是关键。', '> 本文收录于「前端开发」分类，涉及 Vite、源码阅读、性能优化 等技术点。

## 背景

为什么 Vite 在开发环境能这么快？ESM、esbuild 与按需编译是关键。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 39 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-39/900/560', '比特君', 'published', 'default', 0, 0, '', 1443, 99, 37, 22, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-39/900/560","type":"default"}', '2024-07-10 10:00:00', '2024-07-11 10:00:00', NULL),
  (40, '一次线上白屏问题的排查记录', '发布后部分用户白屏，最终定位到是一个 CSS 属性在低版本内核下解析失败。', '> 本文收录于「运维部署」分类，涉及 性能优化、Nginx 等技术点。

## 背景

发布后部分用户白屏，最终定位到是一个 CSS 属性在低版本内核下解析失败。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 40 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-40/900/560', '比特君', 'published', 'default', 0, 0, '', 1580, 152, 4, 39, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-40/900/560","type":"default"}', '2024-07-01 10:00:00', '2024-07-03 10:00:00', NULL),
  (41, '写给前端新人的学习路线', '不要一上来就追新框架，先把 HTML/CSS/JS 三大件打牢才是正解。', '> 本文收录于「前端开发」分类，涉及 Vue3、TypeScript、随笔 等技术点。

## 背景

不要一上来就追新框架，先把 HTML/CSS/JS 三大件打牢才是正解。

在日常开发中，我们经常会遇到类似问题。下面结合具体场景把思路梳理一遍。

## 核心思路

1. **明确输入与输出**：先定义边界，再考虑实现细节。
2. **寻找最小可行方案**：先让它跑起来，再逐步优化。
3. **沉淀可复用能力**：把验证过的做法整理成模板或工具。

## 代码实现

```ts
interface Options {
  cache?: boolean;
  retry?: number;
}

export function createTask(options: Options = {}) {
  const { cache = true, retry = 3 } = options;
  let attempt = 0;
  return async function run<T>(fn: () => Promise<T>): Promise<T> {
    while (attempt < retry) {
      try {
        return await fn();
      } catch (err) {
        attempt += 1;
        if (attempt >= retry) throw err;
      }
    }
    throw new Error("unreachable");
  };
}
```

## 注意事项

> 边界情况、超长文本与并发失败重试需要单独处理。

## 小结

这是第 41 篇记录，欢迎在评论区交流更好的思路。
', 'https://picsum.photos/seed/cover-41/900/560', '比特君', 'published', 'default', 0, 0, '', 1717, 205, 11, 10, '{"top":false,"status":"published","cover":"https://picsum.photos/seed/cover-41/900/560","type":"default"}', '2024-06-22 10:00:00', '2024-06-20 10:00:00', NULL);

INSERT IGNORE INTO `bs_article_cate` (`article_id`, `cate_id`) VALUES
  (1, 1),
  (2, 1),
  (3, 1),
  (4, 1),
  (5, 1),
  (6, 1),
  (7, 1),
  (8, 1),
  (9, 1),
  (10, 1),
  (11, 1),
  (12, 1),
  (13, 2),
  (14, 2),
  (15, 2),
  (16, 2),
  (17, 2),
  (18, 6),
  (19, 6),
  (20, 6),
  (21, 3),
  (22, 3),
  (23, 3),
  (24, 3),
  (25, 7),
  (26, 7),
  (27, 7),
  (28, 5),
  (29, 5),
  (30, 5),
  (31, 5),
  (32, 5),
  (33, 4),
  (34, 4),
  (35, 4),
  (36, 4),
  (37, 4),
  (38, 1),
  (39, 1),
  (40, 6),
  (41, 1);

INSERT IGNORE INTO `bs_article_tag` (`article_id`, `tag_id`) VALUES
  (1, 1),
  (1, 2),
  (1, 3),
  (2, 3),
  (2, 6),
  (2, 14),
  (3, 5),
  (3, 16),
  (3, 3),
  (4, 1),
  (4, 17),
  (4, 2),
  (5, 1),
  (5, 13),
  (5, 15),
  (6, 4),
  (6, 13),
  (7, 2),
  (7, 14),
  (7, 5),
  (8, 15),
  (8, 16),
  (9, 13),
  (9, 3),
  (9, 2),
  (10, 2),
  (10, 14),
  (11, 19),
  (11, 1),
  (12, 15),
  (12, 16),
  (12, 5),
  (13, 7),
  (13, 6),
  (14, 8),
  (14, 11),
  (15, 11),
  (15, 13),
  (16, 6),
  (16, 13),
  (17, 11),
  (17, 6),
  (17, 9),
  (18, 9),
  (18, 13),
  (19, 10),
  (19, 9),
  (20, 18),
  (20, 9),
  (20, 10),
  (21, 12),
  (22, 12),
  (23, 12),
  (24, 12),
  (24, 14),
  (25, 12),
  (26, 12),
  (27, 11),
  (27, 12),
  (28, 20),
  (29, 20),
  (30, 20),
  (31, 20),
  (32, 20),
  (33, 15),
  (33, 5),
  (34, 15),
  (35, 15),
  (35, 16),
  (36, 15),
  (36, 13),
  (37, 15),
  (37, 1),
  (38, 1),
  (38, 14),
  (38, 2),
  (39, 3),
  (39, 14),
  (39, 13),
  (40, 13),
  (40, 10),
  (41, 1),
  (41, 2),
  (41, 20);

INSERT IGNORE INTO `bs_comment` (`id`, `article_id`, `parent_id`, `nickname`, `avatar`, `email`, `site`, `address`, `browser`, `system`, `content`, `like_count`, `status`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 1, 0, '林深见鹿', 'https://picsum.photos/seed/avatar-c-1/80/80', 'user1@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '写得太清楚了，收藏慢慢看！', 7, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  (101, 1, 1, '晚风', 'https://picsum.photos/seed/avatar-c-1-1/80/80', 'user101@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  (102, 1, 1, '云端漫步', 'https://picsum.photos/seed/avatar-c-1-2/80/80', 'user102@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  (2, 2, 0, '一只前端猫', 'https://picsum.photos/seed/avatar-c-2/80/80', 'user2@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '正好在做类似的东西，感谢分享～', 14, 'approved', '2025-06-14 09:00:00', '2025-06-14 09:00:00', NULL),
  (3, 3, 0, 'CodeRunner', 'https://picsum.photos/seed/avatar-c-3/80/80', 'user3@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '这块我之前踩过坑，确实是这样。', 21, 'approved', '2025-06-11 09:00:00', '2025-06-11 09:00:00', NULL),
  (4, 4, 0, '晚风', 'https://picsum.photos/seed/avatar-c-4/80/80', 'user4@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '图挂了？？可以重新上传一下吗', 28, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  (401, 4, 4, '云端漫步', 'https://picsum.photos/seed/avatar-c-4-1/80/80', 'user401@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  (402, 4, 4, 'Sonder', 'https://picsum.photos/seed/avatar-c-4-2/80/80', 'user402@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  (5, 5, 0, '半糖不加冰', 'https://picsum.photos/seed/avatar-c-5/80/80', 'user5@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '学到了，谢谢博主。', 5, 'approved', '2025-06-05 09:00:00', '2025-06-05 09:00:00', NULL),
  (6, 6, 0, '夜行者', 'https://picsum.photos/seed/avatar-c-6/80/80', 'user6@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '期待后续的进阶篇。', 12, 'pending', '2025-06-02 09:00:00', '2025-06-02 09:00:00', NULL),
  (7, 7, 0, '云端漫步', 'https://picsum.photos/seed/avatar-c-7/80/80', 'user7@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '代码可以直接跑吗，我这边报了个小错。', 19, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  (701, 7, 7, 'Sonder', 'https://picsum.photos/seed/avatar-c-7-1/80/80', 'user701@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  (702, 7, 7, '林深见鹿', 'https://picsum.photos/seed/avatar-c-7-2/80/80', 'user702@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  (8, 8, 0, '小满', 'https://picsum.photos/seed/avatar-c-8/80/80', 'user8@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '讲得比官方文档还明白。', 26, 'approved', '2025-05-27 09:00:00', '2025-05-27 09:00:00', NULL),
  (9, 9, 0, 'Echo', 'https://picsum.photos/seed/avatar-c-9/80/80', 'user9@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '有个疑问：并发场景下会不会有问题？', 3, 'approved', '2025-05-24 09:00:00', '2025-05-24 09:00:00', NULL),
  (10, 10, 0, 'Sonder', 'https://picsum.photos/seed/avatar-c-10/80/80', 'user10@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '已 star，持续关注。', 10, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  (1001, 10, 10, '林深见鹿', 'https://picsum.photos/seed/avatar-c-10-1/80/80', 'user1001@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  (1002, 10, 10, '晚风', 'https://picsum.photos/seed/avatar-c-10-2/80/80', 'user1002@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  (11, 1, 0, '拾光者', 'https://picsum.photos/seed/avatar-c-11/80/80', 'user11@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '第一段就把我困惑点说清楚了，牛。', 17, 'approved', '2025-05-18 09:00:00', '2025-05-18 09:00:00', NULL),
  (12, 2, 0, '青柠', 'https://picsum.photos/seed/avatar-c-12/80/80', 'user12@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '过来复习一遍，又 get 到新东西。', 24, 'approved', '2025-05-15 09:00:00', '2025-05-15 09:00:00', NULL);

INSERT IGNORE INTO `bs_wall` (`id`, `name`, `avatar`, `content`, `color`, `site`, `address`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 'CodeRunner', 'https://picsum.photos/seed/wall-avatar-0/100/100', '第一次来，博客做得很漂亮，收藏了～', 0, '', '四川 成都', '2025-06-18 12:00:00', '2025-06-18 12:00:00', NULL),
  (2, '晚风', 'https://picsum.photos/seed/wall-avatar-1/100/100', '路过留个脚印，欢迎回访！', 1, '', '江苏 南京', '2025-06-14 12:00:00', '2025-06-14 12:00:00', NULL),
  (3, '半糖不加冰', 'https://picsum.photos/seed/wall-avatar-2/100/100', '博主的文章质量很高，学到了很多。', 2, '', '湖北 武汉', '2025-06-10 12:00:00', '2025-06-10 12:00:00', NULL),
  (4, '夜行者', 'https://picsum.photos/seed/wall-avatar-3/100/100', '祝站点越办越好 🎉', 3, '', '陕西 西安', '2025-06-06 12:00:00', '2025-06-06 12:00:00', NULL),
  (5, '云端漫步', 'https://picsum.photos/seed/wall-avatar-4/100/100', 'UI 设计好好看，是用的什么主题呀？', 4, '', '四川 成都', '2025-06-02 12:00:00', '2025-06-02 12:00:00', NULL),
  (6, '小满', 'https://picsum.photos/seed/wall-avatar-5/100/100', '交换友链吗？我的站是 xxx.com', 0, '', '江苏 南京', '2025-05-29 12:00:00', '2025-05-29 12:00:00', NULL),
  (7, 'Echo', 'https://picsum.photos/seed/wall-avatar-6/100/100', '想起一句诗：人间忽晚，山河已秋。', 1, '', '湖北 武汉', '2025-05-25 12:00:00', '2025-05-25 12:00:00', NULL),
  (8, 'Sonder', 'https://picsum.photos/seed/wall-avatar-7/100/100', '加油！坚持写作不容易。', 2, '', '陕西 西安', '2025-05-21 12:00:00', '2025-05-21 12:00:00', NULL),
  (9, '拾光者', 'https://picsum.photos/seed/wall-avatar-8/100/100', '这个留言墙的效果好有意思。', 3, '', '四川 成都', '2025-05-17 12:00:00', '2025-05-17 12:00:00', NULL),
  (10, '青柠', 'https://picsum.photos/seed/wall-avatar-9/100/100', '打卡签到 ✅', 4, '', '江苏 南京', '2025-05-13 12:00:00', '2025-05-13 12:00:00', NULL),
  (11, '林深见鹿', 'https://picsum.photos/seed/wall-avatar-10/100/100', '找了很久终于找到这里了。', 0, '', '湖北 武汉', '2025-05-09 12:00:00', '2025-05-09 12:00:00', NULL),
  (12, '一只前端猫', 'https://picsum.photos/seed/wall-avatar-11/100/100', '希望常更新呀～', 1, '', '陕西 西安', '2025-05-05 12:00:00', '2025-05-05 12:00:00', NULL),
  (13, 'CodeRunner', 'https://picsum.photos/seed/wall-avatar-12/100/100', '页面加载速度很快，赞。', 2, '', '四川 成都', '2025-05-01 12:00:00', '2025-05-01 12:00:00', NULL),
  (14, '晚风', 'https://picsum.photos/seed/wall-avatar-13/100/100', '从掘金过来的，关注了。', 3, '', '江苏 南京', '2025-04-27 12:00:00', '2025-04-27 12:00:00', NULL),
  (15, '半糖不加冰', 'https://picsum.photos/seed/wall-avatar-14/100/100', '祝一切顺遂。', 4, '', '湖北 武汉', '2025-04-23 12:00:00', '2025-04-23 12:00:00', NULL),
  (16, '夜行者', 'https://picsum.photos/seed/wall-avatar-15/100/100', '第一次来，博客做得很漂亮，收藏了～', 0, '', '陕西 西安', '2025-04-19 12:00:00', '2025-04-19 12:00:00', NULL),
  (17, '云端漫步', 'https://picsum.photos/seed/wall-avatar-16/100/100', '路过留个脚印，欢迎回访！', 1, '', '四川 成都', '2025-04-15 12:00:00', '2025-04-15 12:00:00', NULL),
  (18, '小满', 'https://picsum.photos/seed/wall-avatar-17/100/100', '博主的文章质量很高，学到了很多。', 2, '', '江苏 南京', '2025-04-11 12:00:00', '2025-04-11 12:00:00', NULL);

INSERT IGNORE INTO `bs_echo` (`id`, `nickname`, `avatar`, `content`, `article_id`, `article_title`, `tone`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '林深见鹿', 'https://picsum.photos/seed/echo-0/100/100', '写得太清楚了，收藏慢慢看！ 顺便问下源码在哪里能看到？', 1, '科技爱好者周刊：第 300 期', 0, '2025-06-20 15:00:00', '2025-06-20 15:00:00', NULL),
  (2, '一只前端猫', 'https://picsum.photos/seed/echo-1/100/100', '正好在做类似的东西，感谢分享～', 2, '如何优雅地管理前端依赖', 1, '2025-06-19 15:00:00', '2025-06-19 15:00:00', NULL),
  (3, 'CodeRunner', 'https://picsum.photos/seed/echo-2/100/100', '这块我之前踩过坑，确实是这样。 顺便问下源码在哪里能看到？', 3, 'Rust 在 WebAssembly 中的实践', 2, '2025-06-18 15:00:00', '2025-06-18 15:00:00', NULL),
  (4, '晚风', 'https://picsum.photos/seed/echo-3/100/100', '图挂了？？可以重新上传一下吗', 4, '一次 React 状态管理的重构思考', 3, '2025-06-17 15:00:00', '2025-06-17 15:00:00', NULL),
  (5, '半糖不加冰', 'https://picsum.photos/seed/echo-4/100/100', '学到了，谢谢博主。 顺便问下源码在哪里能看到？', 5, '为什么你的 CI 越来越慢', 0, '2025-06-16 15:00:00', '2025-06-16 15:00:00', NULL),
  (6, '夜行者', 'https://picsum.photos/seed/echo-5/100/100', '期待后续的进阶篇。', 6, '从零搭建一个设计系统', 1, '2025-06-15 15:00:00', '2025-06-15 15:00:00', NULL),
  (7, '云端漫步', 'https://picsum.photos/seed/echo-6/100/100', '代码可以直接跑吗，我这边报了个小错。 顺便问下源码在哪里能看到？', 7, '分布式系统中的一致性模型', 2, '2025-06-14 15:00:00', '2025-06-14 15:00:00', NULL),
  (8, '小满', 'https://picsum.photos/seed/echo-7/100/100', '讲得比官方文档还明白。', 8, '写给程序员的效率工具清单', 3, '2025-06-13 15:00:00', '2025-06-13 15:00:00', NULL),
  (9, 'Echo', 'https://picsum.photos/seed/echo-8/100/100', '有个疑问：并发场景下会不会有问题？ 顺便问下源码在哪里能看到？', 9, '前端监控体系搭建指南', 0, '2025-06-12 15:00:00', '2025-06-12 15:00:00', NULL),
  (10, 'Sonder', 'https://picsum.photos/seed/echo-9/100/100', '已 star，持续关注。', 10, '大型项目中的 TypeScript 最佳实践', 1, '2025-06-11 15:00:00', '2025-06-11 15:00:00', NULL),
  (11, '拾光者', 'https://picsum.photos/seed/echo-10/100/100', '第一段就把我困惑点说清楚了，牛。 顺便问下源码在哪里能看到？', 11, 'Vite 6 新特性一览', 2, '2025-06-10 15:00:00', '2025-06-10 15:00:00', NULL),
  (12, '青柠', 'https://picsum.photos/seed/echo-11/100/100', '过来复习一遍，又 get 到新东西。', 12, '如何做好 Code Review', 3, '2025-06-09 15:00:00', '2025-06-09 15:00:00', NULL),
  (13, '林深见鹿', 'https://picsum.photos/seed/echo-12/100/100', '写得太清楚了，收藏慢慢看！ 顺便问下源码在哪里能看到？', 13, '科技爱好者周刊：第 300 期', 0, '2025-06-08 15:00:00', '2025-06-08 15:00:00', NULL),
  (14, '一只前端猫', 'https://picsum.photos/seed/echo-13/100/100', '正好在做类似的东西，感谢分享～', 14, '如何优雅地管理前端依赖', 1, '2025-06-07 15:00:00', '2025-06-07 15:00:00', NULL),
  (15, 'CodeRunner', 'https://picsum.photos/seed/echo-14/100/100', '这块我之前踩过坑，确实是这样。 顺便问下源码在哪里能看到？', 15, 'Rust 在 WebAssembly 中的实践', 2, '2025-06-06 15:00:00', '2025-06-06 15:00:00', NULL),
  (16, '晚风', 'https://picsum.photos/seed/echo-15/100/100', '图挂了？？可以重新上传一下吗', 16, '一次 React 状态管理的重构思考', 3, '2025-06-05 15:00:00', '2025-06-05 15:00:00', NULL),
  (17, '半糖不加冰', 'https://picsum.photos/seed/echo-16/100/100', '学到了，谢谢博主。 顺便问下源码在哪里能看到？', 17, '为什么你的 CI 越来越慢', 0, '2025-06-04 15:00:00', '2025-06-04 15:00:00', NULL),
  (18, '夜行者', 'https://picsum.photos/seed/echo-17/100/100', '期待后续的进阶篇。', 18, '从零搭建一个设计系统', 1, '2025-06-03 15:00:00', '2025-06-03 15:00:00', NULL),
  (19, '云端漫步', 'https://picsum.photos/seed/echo-18/100/100', '代码可以直接跑吗，我这边报了个小错。 顺便问下源码在哪里能看到？', 19, '分布式系统中的一致性模型', 2, '2025-06-02 15:00:00', '2025-06-02 15:00:00', NULL),
  (20, '小满', 'https://picsum.photos/seed/echo-19/100/100', '讲得比官方文档还明白。', 20, '写给程序员的效率工具清单', 3, '2025-06-01 15:00:00', '2025-06-01 15:00:00', NULL);

INSERT IGNORE INTO `bs_record` (`id`, `content`, `images`, `mood`, `location`, `like_count`, `comment_count`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '今天终于把这个 bug 解决了，原来是个类型断言写得不对……', '[]', '😀', '广东 深圳', 0, 0, '2025-06-19 20:00:00', '2025-06-19 20:00:00', NULL),
  (2, '周末去爬山，山顶的风好大，但风景值得。', '["https://picsum.photos/seed/record-1-0/800/800"]', '🤔', '云南 大理', 11, 1, '2025-06-14 20:00:00', '2025-06-14 20:00:00', NULL),
  (3, '新买的键盘到了，手感不错，写代码的欲望都变强了。', '["https://picsum.photos/seed/record-2-0/800/800","https://picsum.photos/seed/record-2-1/800/800"]', '😴', '浙江 杭州', 22, 2, '2025-06-09 20:00:00', '2025-06-09 20:00:00', NULL),
  (4, '凌晨三点，代码终于跑通了，睡了睡了。', '["https://picsum.photos/seed/record-3-0/800/800","https://picsum.photos/seed/record-3-1/800/800","https://picsum.photos/seed/record-3-2/800/800"]', '🎉', '', 33, 3, '2025-06-04 20:00:00', '2025-06-04 20:00:00', NULL),
  (5, '突然发现，坚持写博客已经第三年了。', '["https://picsum.photos/seed/record-4-0/800/800","https://picsum.photos/seed/record-4-1/800/800","https://picsum.photos/seed/record-4-2/800/800","https://picsum.photos/seed/record-4-3/800/800"]', '☕️', '北京', 44, 0, '2025-05-30 20:00:00', '2025-05-30 20:00:00', NULL),
  (6, '下班路上看到很好看的晚霞，随手拍了几张。', '["https://picsum.photos/seed/record-5-0/800/800","https://picsum.photos/seed/record-5-1/800/800","https://picsum.photos/seed/record-5-2/800/800","https://picsum.photos/seed/record-5-3/800/800","https://picsum.photos/seed/record-5-4/800/800","https://picsum.photos/seed/record-5-5/800/800","https://picsum.photos/seed/record-5-6/800/800","https://picsum.photos/seed/record-5-7/800/800","https://picsum.photos/seed/record-5-8/800/800"]', '🌧', '西藏 拉萨', 55, 1, '2025-05-25 20:00:00', '2025-05-25 20:00:00', NULL),
  (7, '今天给自己放了个假，什么都不做的一天。', '[]', '😀', '广东 深圳', 6, 2, '2025-05-20 20:00:00', '2025-05-20 20:00:00', NULL),
  (8, '重构了一天的老代码，心情复杂。', '["https://picsum.photos/seed/record-7-0/800/800"]', '🤔', '云南 大理', 17, 3, '2025-05-15 20:00:00', '2025-05-15 20:00:00', NULL),
  (9, '咖啡续命中，今天要上线。', '["https://picsum.photos/seed/record-8-0/800/800","https://picsum.photos/seed/record-8-1/800/800"]', '😴', '浙江 杭州', 28, 0, '2025-05-10 20:00:00', '2025-05-10 20:00:00', NULL),
  (10, '发现一个好的开源库，记录一下。', '["https://picsum.photos/seed/record-9-0/800/800","https://picsum.photos/seed/record-9-1/800/800","https://picsum.photos/seed/record-9-2/800/800"]', '🎉', '', 39, 1, '2025-05-05 20:00:00', '2025-05-05 20:00:00', NULL),
  (11, '下雨了，适合待在屋里看书。', '["https://picsum.photos/seed/record-10-0/800/800","https://picsum.photos/seed/record-10-1/800/800","https://picsum.photos/seed/record-10-2/800/800","https://picsum.photos/seed/record-10-3/800/800"]', '☕️', '北京', 50, 2, '2025-04-30 20:00:00', '2025-04-30 20:00:00', NULL),
  (12, '断更一天，明天补上。', '["https://picsum.photos/seed/record-11-0/800/800","https://picsum.photos/seed/record-11-1/800/800","https://picsum.photos/seed/record-11-2/800/800","https://picsum.photos/seed/record-11-3/800/800","https://picsum.photos/seed/record-11-4/800/800","https://picsum.photos/seed/record-11-5/800/800","https://picsum.photos/seed/record-11-6/800/800","https://picsum.photos/seed/record-11-7/800/800","https://picsum.photos/seed/record-11-8/800/800"]', '🌧', '西藏 拉萨', 1, 3, '2025-04-25 20:00:00', '2025-04-25 20:00:00', NULL),
  (13, '今天终于把这个 bug 解决了，原来是个类型断言写得不对……', '[]', '😀', '广东 深圳', 12, 0, '2025-04-20 20:00:00', '2025-04-20 20:00:00', NULL),
  (14, '周末去爬山，山顶的风好大，但风景值得。', '["https://picsum.photos/seed/record-13-0/800/800"]', '🤔', '云南 大理', 23, 1, '2025-04-15 20:00:00', '2025-04-15 20:00:00', NULL);

INSERT IGNORE INTO `bs_record_comment` (`id`, `record_id`, `nickname`, `avatar`, `content`, `create_time`, `delete_time`) VALUES
  (1, 2, '一只前端猫', 'https://picsum.photos/seed/r-avatar-1-0/80/80', '同感！', '2025-06-14 20:00:00', NULL),
  (2, 3, 'CodeRunner', 'https://picsum.photos/seed/r-avatar-2-0/80/80', '同感！', '2025-06-09 20:00:00', NULL),
  (3, 3, '晚风', 'https://picsum.photos/seed/r-avatar-2-1/80/80', '太厉害了', '2025-06-09 20:00:00', NULL),
  (4, 4, '晚风', 'https://picsum.photos/seed/r-avatar-3-0/80/80', '同感！', '2025-06-04 20:00:00', NULL),
  (5, 4, '半糖不加冰', 'https://picsum.photos/seed/r-avatar-3-1/80/80', '太厉害了', '2025-06-04 20:00:00', NULL),
  (6, 4, '夜行者', 'https://picsum.photos/seed/r-avatar-3-2/80/80', '羡慕', '2025-06-04 20:00:00', NULL),
  (7, 6, '夜行者', 'https://picsum.photos/seed/r-avatar-5-0/80/80', '同感！', '2025-05-25 20:00:00', NULL),
  (8, 7, '云端漫步', 'https://picsum.photos/seed/r-avatar-6-0/80/80', '同感！', '2025-05-20 20:00:00', NULL),
  (9, 7, '小满', 'https://picsum.photos/seed/r-avatar-6-1/80/80', '太厉害了', '2025-05-20 20:00:00', NULL),
  (10, 8, '小满', 'https://picsum.photos/seed/r-avatar-7-0/80/80', '同感！', '2025-05-15 20:00:00', NULL),
  (11, 8, 'Echo', 'https://picsum.photos/seed/r-avatar-7-1/80/80', '太厉害了', '2025-05-15 20:00:00', NULL),
  (12, 8, 'Sonder', 'https://picsum.photos/seed/r-avatar-7-2/80/80', '羡慕', '2025-05-15 20:00:00', NULL),
  (13, 10, 'Sonder', 'https://picsum.photos/seed/r-avatar-9-0/80/80', '同感！', '2025-05-05 20:00:00', NULL),
  (14, 11, '拾光者', 'https://picsum.photos/seed/r-avatar-10-0/80/80', '同感！', '2025-04-30 20:00:00', NULL),
  (15, 11, '青柠', 'https://picsum.photos/seed/r-avatar-10-1/80/80', '太厉害了', '2025-04-30 20:00:00', NULL),
  (16, 12, '青柠', 'https://picsum.photos/seed/r-avatar-11-0/80/80', '同感！', '2025-04-25 20:00:00', NULL),
  (17, 12, '林深见鹿', 'https://picsum.photos/seed/r-avatar-11-1/80/80', '太厉害了', '2025-04-25 20:00:00', NULL),
  (18, 12, '一只前端猫', 'https://picsum.photos/seed/r-avatar-11-2/80/80', '羡慕', '2025-04-25 20:00:00', NULL),
  (19, 14, '一只前端猫', 'https://picsum.photos/seed/r-avatar-13-0/80/80', '同感！', '2025-04-15 20:00:00', NULL);

INSERT IGNORE INTO `bs_album` (`id`, `name`, `cover`, `description`, `photo_count`, `sort`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '山川湖海', 'https://picsum.photos/seed/album-1/800/600', '走过的山与水', 9, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, '城市夜景', 'https://picsum.photos/seed/album-2/800/600', '灯火里的城市', 12, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (3, '日常碎片', 'https://picsum.photos/seed/album-3/800/600', '生活里的随手拍', 16, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (4, '美食日记', 'https://picsum.photos/seed/album-4/800/600', '一个人也要好好吃饭', 8, 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (5, '书与咖啡', 'https://picsum.photos/seed/album-5/800/600', '安静的午后', 6, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (6, '沿途风景', 'https://picsum.photos/seed/album-6/800/600', '旅行途中', 20, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_photo` (`id`, `album_id`, `url`, `title`, `description`, `width`, `height`, `sort`, `create_time`, `delete_time`) VALUES
  (1, 1, 'https://picsum.photos/seed/photo-1-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (2, 1, 'https://picsum.photos/seed/photo-1-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (3, 1, 'https://picsum.photos/seed/photo-1-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (4, 1, 'https://picsum.photos/seed/photo-1-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (5, 1, 'https://picsum.photos/seed/photo-1-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (6, 1, 'https://picsum.photos/seed/photo-1-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (7, 1, 'https://picsum.photos/seed/photo-1-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  (8, 1, 'https://picsum.photos/seed/photo-1-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  (9, 1, 'https://picsum.photos/seed/photo-1-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  (10, 2, 'https://picsum.photos/seed/photo-2-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (11, 2, 'https://picsum.photos/seed/photo-2-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (12, 2, 'https://picsum.photos/seed/photo-2-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (13, 2, 'https://picsum.photos/seed/photo-2-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (14, 2, 'https://picsum.photos/seed/photo-2-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (15, 2, 'https://picsum.photos/seed/photo-2-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (16, 2, 'https://picsum.photos/seed/photo-2-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  (17, 2, 'https://picsum.photos/seed/photo-2-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  (18, 2, 'https://picsum.photos/seed/photo-2-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  (19, 2, 'https://picsum.photos/seed/photo-2-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  (20, 2, 'https://picsum.photos/seed/photo-2-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  (21, 2, 'https://picsum.photos/seed/photo-2-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  (22, 3, 'https://picsum.photos/seed/photo-3-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (23, 3, 'https://picsum.photos/seed/photo-3-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (24, 3, 'https://picsum.photos/seed/photo-3-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (25, 3, 'https://picsum.photos/seed/photo-3-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (26, 3, 'https://picsum.photos/seed/photo-3-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (27, 3, 'https://picsum.photos/seed/photo-3-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (28, 3, 'https://picsum.photos/seed/photo-3-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  (29, 3, 'https://picsum.photos/seed/photo-3-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  (30, 3, 'https://picsum.photos/seed/photo-3-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  (31, 3, 'https://picsum.photos/seed/photo-3-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  (32, 3, 'https://picsum.photos/seed/photo-3-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  (33, 3, 'https://picsum.photos/seed/photo-3-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  (34, 3, 'https://picsum.photos/seed/photo-3-13/800/600', '照片 13', '', 800, 600, 13, '2026-11-29 12:00:00', NULL),
  (35, 3, 'https://picsum.photos/seed/photo-3-14/800/600', '照片 14', '', 800, 600, 14, '2026-11-29 12:00:00', NULL),
  (36, 3, 'https://picsum.photos/seed/photo-3-15/800/600', '照片 15', '', 800, 600, 15, '2026-11-29 12:00:00', NULL),
  (37, 3, 'https://picsum.photos/seed/photo-3-16/800/600', '照片 16', '', 800, 600, 16, '2026-11-29 12:00:00', NULL),
  (38, 4, 'https://picsum.photos/seed/photo-4-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (39, 4, 'https://picsum.photos/seed/photo-4-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (40, 4, 'https://picsum.photos/seed/photo-4-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (41, 4, 'https://picsum.photos/seed/photo-4-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (42, 4, 'https://picsum.photos/seed/photo-4-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (43, 4, 'https://picsum.photos/seed/photo-4-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (44, 4, 'https://picsum.photos/seed/photo-4-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  (45, 4, 'https://picsum.photos/seed/photo-4-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  (46, 5, 'https://picsum.photos/seed/photo-5-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (47, 5, 'https://picsum.photos/seed/photo-5-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (48, 5, 'https://picsum.photos/seed/photo-5-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (49, 5, 'https://picsum.photos/seed/photo-5-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (50, 5, 'https://picsum.photos/seed/photo-5-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (51, 5, 'https://picsum.photos/seed/photo-5-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (52, 6, 'https://picsum.photos/seed/photo-6-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  (53, 6, 'https://picsum.photos/seed/photo-6-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  (54, 6, 'https://picsum.photos/seed/photo-6-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  (55, 6, 'https://picsum.photos/seed/photo-6-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  (56, 6, 'https://picsum.photos/seed/photo-6-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  (57, 6, 'https://picsum.photos/seed/photo-6-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  (58, 6, 'https://picsum.photos/seed/photo-6-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  (59, 6, 'https://picsum.photos/seed/photo-6-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  (60, 6, 'https://picsum.photos/seed/photo-6-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  (61, 6, 'https://picsum.photos/seed/photo-6-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  (62, 6, 'https://picsum.photos/seed/photo-6-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  (63, 6, 'https://picsum.photos/seed/photo-6-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  (64, 6, 'https://picsum.photos/seed/photo-6-13/800/600', '照片 13', '', 800, 600, 13, '2026-11-29 12:00:00', NULL),
  (65, 6, 'https://picsum.photos/seed/photo-6-14/800/600', '照片 14', '', 800, 600, 14, '2026-11-29 12:00:00', NULL),
  (66, 6, 'https://picsum.photos/seed/photo-6-15/800/600', '照片 15', '', 800, 600, 15, '2026-11-29 12:00:00', NULL),
  (67, 6, 'https://picsum.photos/seed/photo-6-16/800/600', '照片 16', '', 800, 600, 16, '2026-11-29 12:00:00', NULL),
  (68, 6, 'https://picsum.photos/seed/photo-6-17/800/600', '照片 17', '', 800, 600, 17, '2026-11-29 12:00:00', NULL),
  (69, 6, 'https://picsum.photos/seed/photo-6-18/800/600', '照片 18', '', 800, 600, 18, '2026-11-29 12:00:00', NULL),
  (70, 6, 'https://picsum.photos/seed/photo-6-19/800/600', '照片 19', '', 800, 600, 19, '2026-11-29 12:00:00', NULL),
  (71, 6, 'https://picsum.photos/seed/photo-6-20/800/600', '照片 20', '', 800, 600, 20, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_link` (`id`, `name`, `url`, `avatar`, `description`, `email`, `sort`, `status`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, 'BitSpark 官方', 'https://bitspark.dev', 'https://picsum.photos/seed/fx-1/200/200', '一个热爱技术的开发者', 'friend1@example.com', 1, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, '南屿博客', 'https://example.com', 'https://picsum.photos/seed/fx-2/200/200', '记录技术与生活', 'friend2@example.com', 2, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (3, '青柠的小站', 'https://example.com', 'https://picsum.photos/seed/fx-3/200/200', '前端 / 设计 / 咖啡', 'friend3@example.com', 3, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (4, '拾光笔记', 'https://example.com', 'https://picsum.photos/seed/fx-4/200/200', '把时间捡起来', 'friend4@example.com', 4, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (5, 'Sonder', 'https://example.com', 'https://picsum.photos/seed/fx-5/200/200', '独立开发者', 'friend5@example.com', 5, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (6, '晚风轻语', 'https://example.com', 'https://picsum.photos/seed/fx-6/200/200', '随笔与摄影', 'friend6@example.com', 6, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (7, 'CodeRunner', 'https://example.com', 'https://picsum.photos/seed/fx-7/200/200', '全栈成长记', 'friend7@example.com', 7, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (8, '夜行者日志', 'https://example.com', 'https://picsum.photos/seed/fx-8/200/200', '深夜写代码的人', 'friend8@example.com', 8, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (9, '云端漫步', 'https://example.com', 'https://picsum.photos/seed/fx-9/200/200', '云原生 / DevOps', 'friend9@example.com', 9, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (10, '小满未满', 'https://example.com', 'https://picsum.photos/seed/fx-10/200/200', '刚刚好的人生', 'friend10@example.com', 10, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (11, '半糖', 'https://example.com', 'https://picsum.photos/seed/fx-11/200/200', '设计美学', 'friend11@example.com', 11, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (12, '林深见鹿', 'https://example.com', 'https://picsum.photos/seed/fx-12/200/200', '前端 / 摄影', 'friend12@example.com', 12, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_sponsor_tier` (`id`, `name`, `price`, `amount`, `color`, `icon`, `desc`, `rights`, `is_hot`, `sort`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '一杯奶茶', '¥ 9.9', 9.9, '#e63946', 'mug-hot', '请我喝杯奶茶吧', '["感谢名单展示","专属徽章"]', 0, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (2, '一顿午饭', '¥ 29.9', 29.9, '#33a474', 'utensils', '让我吃饱继续写', '["感谢名单展示","专属徽章","文章末尾署名"]', 0, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (3, '一本书', '¥ 59', 59, '#88619a', 'book', '知识就是力量', '["感谢名单展示","专属徽章","文章末尾署名"]', 0, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (4, '一杯好咖啡', '¥ 99', 99, '#e4ae3a', 'coffee', '灵感来源', '["感谢名单展示","专属徽章","文章末尾署名","优先答疑"]', 1, 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (5, '一顿大餐', '¥ 199', 199, '#f25e62', 'drumstick-bite', '豪华版支持', '["全部权益","首页特别鸣谢"]', 0, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (6, '月度赞助', '¥ 399', 399, '#4298b4', 'heart', '成为长期伙伴', '["全部权益","首页特别鸣谢","友链优先展示"]', 0, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  (7, '定制赞助', '任意金额', 999, '#f59e0b', 'crown', '随心支持', '["全部权益","深度交流"]', 0, 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_sponsor_record` (`id`, `name`, `avatar`, `amount`, `tier`, `time`, `message`, `create_time`, `delete_time`) VALUES
  (1, '林深见鹿', 'https://picsum.photos/seed/sp-1/100/100', 99, '一杯好咖啡', '2025-06-12', '继续加油！', '2026-11-29 12:00:00', NULL),
  (2, 'CodeRunner', 'https://picsum.photos/seed/sp-2/100/100', 29.9, '一顿午饭', '2025-06-08', '文章很有帮助', '2026-11-29 12:00:00', NULL),
  (3, '晚风', 'https://picsum.photos/seed/sp-3/100/100', 199, '一顿大餐', '2025-05-30', '', '2026-11-29 12:00:00', NULL),
  (4, '匿名用户', 'https://picsum.photos/seed/sp-4/100/100', 9.9, '一杯奶茶', '2025-05-22', '支持！', '2026-11-29 12:00:00', NULL),
  (5, 'Sonder', 'https://picsum.photos/seed/sp-5/100/100', 59, '一本书', '2025-05-14', '感谢分享', '2026-11-29 12:00:00', NULL),
  (6, '青柠的小站', 'https://picsum.photos/seed/sp-6/100/100', 399, '月度赞助', '2025-05-01', '长期支持', '2026-11-29 12:00:00', NULL),
  (7, '夜行者', 'https://picsum.photos/seed/sp-7/100/100', 99, '一杯好咖啡', '2025-04-25', '', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_brand_partner` (`id`, `name`, `logo`, `url`, `sort`, `create_time`, `delete_time`) VALUES
  (1, 'NovaMind', '/images/sponsors/novamind.svg', '#', 1, '2026-11-29 12:00:00', NULL),
  (2, 'Prompt Harbor', '/images/sponsors/prompt-harbor.svg', '#', 2, '2026-11-29 12:00:00', NULL),
  (3, 'Xingyu Cloud', '/images/sponsors/xingyu-cloud.svg', '#', 3, '2026-11-29 12:00:00', NULL),
  (4, 'Beian Data', '/images/sponsors/beian-data.svg', '#', 4, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_footprint` (`id`, `title`, `description`, `address`, `longitude`, `latitude`, `cover`, `images`, `create_time`, `update_time`, `delete_time`) VALUES
  (1, '洱海边的日落', '在双廊住了一周，每天看海发呆。', '云南 大理', 100.267, 25.606, 'https://picsum.photos/seed/fp-1/900/600', '["https://picsum.photos/seed/fp-1-a/900/600"]', '2025-04-18', '2026-11-29 12:00:00', NULL),
  (2, '外滩夜色', '人很多，但霓虹确实震撼。', '上海 黄浦', 121.49, 31.239, 'https://picsum.photos/seed/fp-2/900/600', '["https://picsum.photos/seed/fp-2-a/900/600"]', '2025-03-09', '2026-11-29 12:00:00', NULL),
  (3, '西湖春行', '断桥残雪没看到，倒是人山人海。', '浙江 杭州', 120.155, 30.248, 'https://picsum.photos/seed/fp-3/900/600', '["https://picsum.photos/seed/fp-3-a/900/600"]', '2025-03-24', '2026-11-29 12:00:00', NULL),
  (4, '布达拉宫前的清晨', '高原的日出比想象中更亮。', '西藏 拉萨', 91.117, 29.657, 'https://picsum.photos/seed/fp-4/900/600', '["https://picsum.photos/seed/fp-4-a/900/600"]', '2024-10-02', '2026-11-29 12:00:00', NULL),
  (5, '洪崖洞的魔幻夜景', '导航在这里彻底失灵。', '重庆 渝中', 106.579, 29.562, 'https://picsum.photos/seed/fp-5/900/600', '["https://picsum.photos/seed/fp-5-a/900/600"]', '2024-09-14', '2026-11-29 12:00:00', NULL),
  (6, '鼓浪屿的慢时光', '海风、老别墅，还有猫。', '福建 厦门', 118.067, 24.447, 'https://picsum.photos/seed/fp-6/900/600', '["https://picsum.photos/seed/fp-6-a/900/600"]', '2024-07-21', '2026-11-29 12:00:00', NULL),
  (7, '雪后的故宫', '红墙白雪，人少的时候最好看。', '北京 东城', 116.397, 39.918, 'https://picsum.photos/seed/fp-7/900/600', '["https://picsum.photos/seed/fp-7-a/900/600"]', '2024-01-07', '2026-11-29 12:00:00', NULL),
  (8, '海边的小城', '凌晨四点的海，只有浪声。', '山东 青岛', 120.383, 36.067, 'https://picsum.photos/seed/fp-8/900/600', '["https://picsum.photos/seed/fp-8-a/900/600"]', '2023-08-15', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_milestone` (`id`, `title`, `date`, `description`, `tag`, `icon`, `color`, `images`, `sort`, `create_time`, `delete_time`) VALUES
  (1, '写下第一行代码', '2018-09-01', '大学第一门编程课，用 C 语言打印了一句 Hello World。', '起点', 'flag', '#e63946', '[]', 1, '2026-11-29 12:00:00', NULL),
  (2, '第一次做个人网站', '2019-05-20', '用 HTML + CSS 手写了一个静态简历页，虽然很丑但很开心。', '成长', 'laptop-code', '#33a474', '[]', 2, '2026-11-29 12:00:00', NULL),
  (3, '拿到第一个实习 offer', '2020-07-15', '正式踏入职场，开始接触真实的项目协作流程。', '职场', 'briefcase', '#e4ae3a', '[]', 3, '2026-11-29 12:00:00', NULL),
  (4, '开源第一个项目', '2021-03-08', '把自用的工具库开源到 GitHub，收获了第一批 star。', '开源', 'code-branch', '#88619a', '[]', 4, '2026-11-29 12:00:00', NULL),
  (5, '博客上线', '2021-06-18', '搭建了自己的博客，开始坚持写作。', '写作', 'pen-fancy', '#f25e62', '[]', 5, '2026-11-29 12:00:00', NULL),
  (6, '第一篇文章被推荐', '2021-11-02', '一篇关于性能优化的文章上了技术社区首页。', '写作', 'fire', '#f59e0b', '[]', 6, '2026-11-29 12:00:00', NULL),
  (7, '晋升为高级工程师', '2022-09-30', '从执行者变成了能独立带项目的角色。', '职场', 'arrow-up', '#4298b4', '[]', 7, '2026-11-29 12:00:00', NULL),
  (8, '博客改版为 BitSpark', '2023-04-12', '重构了整个前台，采用了全新的设计语言。', '里程碑', 'rocket', '#e63946', '[]', 8, '2026-11-29 12:00:00', NULL),
  (9, '开始写技术专栏', '2024-01-20', '系统性地输出 Vue3 源码解析系列。', '写作', 'book-open', '#88619a', '[]', 9, '2026-11-29 12:00:00', NULL),
  (10, '累计 500 篇原创', '2025-05-06', '从量变到质变，写作已经成为习惯。', '里程碑', 'trophy', '#f25e62', '[]', 10, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_equipment` (`id`, `name`, `description`, `price`, `cover`, `color`, `category`, `buy_time`, `sort`, `create_time`, `delete_time`) VALUES
  (1, 'MacBook Pro 14 M3 Pro', '主力开发机，编译飞快', 16999, 'https://picsum.photos/seed/eq-1/600/400', '#4b5563', '电脑', '2024-03-15', 1, '2026-11-29 12:00:00', NULL),
  (2, 'HHKB Professional HYBRID', '静电容键盘，手感上瘾', 2280, 'https://picsum.photos/seed/eq-2/600/400', '#e5e7eb', '外设', '2023-11-02', 2, '2026-11-29 12:00:00', NULL),
  (3, 'Logitech MX Master 3S', '无线鼠标，多设备切换方便', 699, 'https://picsum.photos/seed/eq-3/600/400', '#374151', '外设', '2023-09-18', 3, '2026-11-29 12:00:00', NULL),
  (4, 'Dell U2723QE 4K 显示器', '27 寸 4K，颜色准', 3499, 'https://picsum.photos/seed/eq-4/600/400', '#1f2937', '显示', '2023-06-05', 4, '2026-11-29 12:00:00', NULL),
  (5, 'Sony WH-1000XM5', '降噪神器，专注利器', 2399, 'https://picsum.photos/seed/eq-5/600/400', '#111827', '音频', '2023-02-11', 5, '2026-11-29 12:00:00', NULL),
  (6, 'iPad Air 5', '看文档、做笔记', 4399, 'https://picsum.photos/seed/eq-6/600/400', '#60a5fa', '平板', '2022-12-20', 6, '2026-11-29 12:00:00', NULL),
  (7, 'Herman Miller 椅子', '久坐不累的投资', 8900, 'https://picsum.photos/seed/eq-7/600/400', '#6b7280', '家具', '2022-08-08', 7, '2026-11-29 12:00:00', NULL),
  (8, 'BenQ ScreenBar', '屏幕挂灯，夜间护眼', 899, 'https://picsum.photos/seed/eq-8/600/400', '#f59e0b', '照明', '2022-05-19', 8, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_rss` (`id`, `title`, `link`, `author`, `avatar`, `cover`, `description`, `source`, `create_time`, `delete_time`) VALUES
  (1, '科技爱好者周刊：第 300 期', 'https://example.com/post/1', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-0/100/100', 'https://picsum.photos/seed/rss-cover-0/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-06-19 08:00:00', NULL),
  (2, '如何优雅地管理前端依赖', 'https://example.com/post/2', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-1/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-06-17 08:00:00', NULL),
  (3, 'Rust 在 WebAssembly 中的实践', 'https://example.com/post/3', 'V2EX', 'https://picsum.photos/seed/rss-2/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-06-15 08:00:00', NULL),
  (4, '一次 React 状态管理的重构思考', 'https://example.com/post/4', '掘金前端', 'https://picsum.photos/seed/rss-3/100/100', 'https://picsum.photos/seed/rss-cover-3/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-06-13 08:00:00', NULL),
  (5, '为什么你的 CI 越来越慢', 'https://example.com/post/5', 'InfoQ 中文', 'https://picsum.photos/seed/rss-4/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-06-11 08:00:00', NULL),
  (6, '从零搭建一个设计系统', 'https://example.com/post/6', '少数派', 'https://picsum.photos/seed/rss-5/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-06-09 08:00:00', NULL),
  (7, '分布式系统中的一致性模型', 'https://example.com/post/7', '奇舞周刊', 'https://picsum.photos/seed/rss-6/100/100', 'https://picsum.photos/seed/rss-cover-6/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-06-07 08:00:00', NULL),
  (8, '写给程序员的效率工具清单', 'https://example.com/post/8', 'web.dev', 'https://picsum.photos/seed/rss-7/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-06-05 08:00:00', NULL),
  (9, '前端监控体系搭建指南', 'https://example.com/post/9', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-8/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-06-03 08:00:00', NULL),
  (10, '大型项目中的 TypeScript 最佳实践', 'https://example.com/post/10', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-9/100/100', 'https://picsum.photos/seed/rss-cover-9/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-06-01 08:00:00', NULL),
  (11, 'Vite 6 新特性一览', 'https://example.com/post/11', 'V2EX', 'https://picsum.photos/seed/rss-10/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-05-30 08:00:00', NULL),
  (12, '如何做好 Code Review', 'https://example.com/post/12', '掘金前端', 'https://picsum.photos/seed/rss-11/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-05-28 08:00:00', NULL),
  (13, '科技爱好者周刊：第 300 期', 'https://example.com/post/13', 'InfoQ 中文', 'https://picsum.photos/seed/rss-12/100/100', 'https://picsum.photos/seed/rss-cover-12/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-05-26 08:00:00', NULL),
  (14, '如何优雅地管理前端依赖', 'https://example.com/post/14', '少数派', 'https://picsum.photos/seed/rss-13/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-05-24 08:00:00', NULL),
  (15, 'Rust 在 WebAssembly 中的实践', 'https://example.com/post/15', '奇舞周刊', 'https://picsum.photos/seed/rss-14/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-05-22 08:00:00', NULL),
  (16, '一次 React 状态管理的重构思考', 'https://example.com/post/16', 'web.dev', 'https://picsum.photos/seed/rss-15/100/100', 'https://picsum.photos/seed/rss-cover-15/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-05-20 08:00:00', NULL),
  (17, '为什么你的 CI 越来越慢', 'https://example.com/post/17', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-16/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-05-18 08:00:00', NULL),
  (18, '从零搭建一个设计系统', 'https://example.com/post/18', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-17/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-05-16 08:00:00', NULL),
  (19, '分布式系统中的一致性模型', 'https://example.com/post/19', 'V2EX', 'https://picsum.photos/seed/rss-18/100/100', 'https://picsum.photos/seed/rss-cover-18/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-05-14 08:00:00', NULL),
  (20, '写给程序员的效率工具清单', 'https://example.com/post/20', '掘金前端', 'https://picsum.photos/seed/rss-19/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-05-12 08:00:00', NULL),
  (21, '前端监控体系搭建指南', 'https://example.com/post/21', 'InfoQ 中文', 'https://picsum.photos/seed/rss-20/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-05-10 08:00:00', NULL),
  (22, '大型项目中的 TypeScript 最佳实践', 'https://example.com/post/22', '少数派', 'https://picsum.photos/seed/rss-21/100/100', 'https://picsum.photos/seed/rss-cover-21/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-05-08 08:00:00', NULL),
  (23, 'Vite 6 新特性一览', 'https://example.com/post/23', '奇舞周刊', 'https://picsum.photos/seed/rss-22/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-05-06 08:00:00', NULL),
  (24, '如何做好 Code Review', 'https://example.com/post/24', 'web.dev', 'https://picsum.photos/seed/rss-23/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-05-04 08:00:00', NULL);

INSERT IGNORE INTO `bs_config` (`id`, `name`, `value`, `update_time`) VALUES
  (1, 'web_config', '{"name":"Sam","title":"孙栋梁的BLOG","subtitle":"让每一比特都迸发火花","logo":"/images/logo-black.png","logoDark":"/images/logo-white.png","avatar":"/images/sam.png","role":"全栈开发者","location":"河南 · 中国","email":"hi@bitspark.dev","bio":"写点代码，也写点生活。记录前端工程化、交互设计与踩过的坑。","footer":"BitSpark · 一个基于 Vue3 + Vite 构建的内容站点 · 页面内容均为静态虚拟数据，仅用于展示与学习。","powered":"Powered by BitSpark","social":[{"name":"GitHub","url":"https://github.com","icon":"github"},{"name":"Gitee","url":"https://gitee.com","icon":"gitee"},{"name":"CSDN","url":"https://blog.csdn.net","icon":"csdn"},{"name":"掘金","url":"https://juejin.cn","icon":"juejin"},{"name":"QQ","url":"https://im.qq.com","icon":"qq"},{"name":"微信","url":"#","icon":"weixin"}],"beian":[{"type":"icp","label":"豫ICP备2025137014号","url":"https://beian.miit.gov.cn/","title":"工业和信息化部政务服务平台"},{"type":"police","label":"豫公网安备41138102000380号","url":"https://beian.mps.gov.cn/#/query/webSearch?code=41138102000380","title":"全国互联网安全管理服务平台"}]}', '2026-11-29 12:00:00'),
  (2, 'statis', '{"articleCount":68,"commentCount":426,"cateCount":10,"friendCount":24,"tagCount":20,"totalWords":286400,"runDays":1286}', '2026-11-29 12:00:00'),
  (3, 'swiper', '[{"id":1,"title":"BitSpark 全新改版","image":"https://picsum.photos/seed/swiper-0/1200/500","url":"/article/1"},{"id":2,"title":"关于前端工程化的一些思考","image":"https://picsum.photos/seed/swiper-1/1200/500","url":"/article/2"},{"id":3,"title":"记录生活里的光","image":"https://picsum.photos/seed/swiper-2/1200/500","url":"/article/3"},{"id":4,"title":"开源项目合集","image":"https://picsum.photos/seed/swiper-3/1200/500","url":"/article/4"},{"id":5,"title":"2025 年度总结","image":"https://picsum.photos/seed/swiper-4/1200/500","url":"/article/5"}]', '2026-11-29 12:00:00'),
  (4, 'typed_words', '["互联网从不缺乏天才, 而努力才是最终的入场券!","有些梦虽然遥不可及，但并不是不可能实现!","再渺小的星光，也有属于他的光芒!"]', '2026-11-29 12:00:00'),
  (5, 'emoji_bag', '["😀","😂","🤔","🔥","✨","🎉","❤️","💯","👍","🙏"]', '2026-11-29 12:00:00'),
  (6, 'site_start_date', '"2021-06-18"', '2026-11-29 12:00:00'),
  (7, 'theme', '{"primary":"#e63946","radius":0,"shadow":false,"grid":true}', '2026-11-29 12:00:00');

INSERT IGNORE INTO `bs_about_section` (`id`, `section`, `title`, `value`, `sort`, `update_time`) VALUES
  (1, 'info_one', '个人信息', '{"name":"比特君","avatar":"/images/sam.png","bg":"https://picsum.photos/seed/my-bg/1400/500","signature":"让每一比特都迸发火花","tags":["前端开发","开源爱好者","摄影","咖啡"],"social":[{"name":"GitHub","icon":"github","url":"https://github.com"},{"name":"Gitee","icon":"gitee","url":"https://gitee.com"},{"name":"CSDN","icon":"csdn","url":"https://blog.csdn.net"},{"name":"掘金","icon":"juejin","url":"https://juejin.cn"},{"name":"QQ","icon":"qq","url":"#"},{"name":"微信","icon":"weixin","url":"#"}]}', 1, '2026-11-29 12:00:00'),
  (2, 'info_two', '关于我', '{"title":"关于我","paragraphs":["你好，我是比特君，一名前端开发工程师，目前主要使用 Vue3 / React 生态进行开发。","我喜欢把复杂的问题拆解成简单的模块，也喜欢把学到的东西写下来分享出去。BitSpark 就是我的一个小天地。","工作之外，我喜欢摄影、爬山和看闲书。相信「长期主义」，也相信日拱一卒的力量。"],"stats":[{"label":"代码年限","value":6,"suffix":"年"},{"label":"开源项目","value":12,"suffix":"个"},{"label":"原创文章","value":68,"suffix":"篇"},{"label":"旅行足迹","value":23,"suffix":"城"}]}', 2, '2026-11-29 12:00:00'),
  (3, 'character', '性格特征', '[{"name":"外向","value":78,"color":"#4298b4"},{"name":"直觉","value":72,"color":"#e4ae3a"},{"name":"情感","value":85,"color":"#33a474"},{"name":"判断","value":68,"color":"#88619a"},{"name":"自信","value":80,"color":"#f25e62"}]', 3, '2026-11-29 12:00:00'),
  (4, 'mbti', 'MBTI', '{"type":"ENFJ","title":"主人公","desc":"富有魅力且鼓舞人心的领导者，善于倾听、凝聚他人，热心而不知疲倦。","image":"/images/ENFJ.png"}', 4, '2026-11-29 12:00:00'),
  (5, 'goals', '目标', '[{"id":1,"title":"读完 30 本书","desc":"保持每月 2-3 本的节奏","progress":65,"color":"#e63946"},{"id":2,"title":"开源项目破千 star","desc":"持续维护已有项目","progress":42,"color":"#33a474"},{"id":3,"title":"跑一次半程马拉松","desc":"每周训练三次","progress":30,"color":"#e4ae3a"},{"id":4,"title":"写 100 篇原创文章","desc":"已完成 68 篇","progress":68,"color":"#88619a"}]', 5, '2026-11-29 12:00:00'),
  (6, 'technology', '技术栈', '[{"name":"Vue","icon":"vuejs"},{"name":"React","icon":"react"},{"name":"TypeScript","icon":"js"},{"name":"JavaScript","icon":"js"},{"name":"Node.js","icon":"node-js"},{"name":"Vite","icon":"vite"},{"name":"Webpack","icon":"webpack"},{"name":"HTML5","icon":"html5"},{"name":"CSS3","icon":"css3-alt"},{"name":"Sass","icon":"sass"},{"name":"Tailwind","icon":"wind"},{"name":"Git","icon":"git-alt"},{"name":"Docker","icon":"docker"},{"name":"MySQL","icon":"database"},{"name":"Python","icon":"python"},{"name":"Figma","icon":"figma"},{"name":"Linux","icon":"linux"},{"name":"Nginx","icon":"server"}]', 6, '2026-11-29 12:00:00'),
  (7, 'projects', '项目展示', '{"categories":["全部","Web 应用","开源工具","移动端"],"items":[{"id":1,"name":"BitSpark","category":"Web 应用","desc":"现代化个人内容站点","cover":"https://picsum.photos/seed/proj-1/700/460","tags":["Vue3","Vite","Node"],"url":"#"},{"id":2,"name":"BitSpark Admin","category":"Web 应用","desc":"BitSpark 管理后台","cover":"https://picsum.photos/seed/proj-2/700/460","tags":["Vue3","Vite","Element Plus"],"url":"#"},{"id":3,"name":"Vue Masonry","category":"开源工具","desc":"轻量瀑布流组件","cover":"https://picsum.photos/seed/proj-3/700/460","tags":["Vue3","TypeScript"],"url":"#"},{"id":4,"name":"JARVIS OS","category":"移动端","desc":"语音助手 App","cover":"https://picsum.photos/seed/proj-4/700/460","tags":["UniApp-X","FastAPI"],"url":"#"},{"id":5,"name":"Code Snippets","category":"开源工具","desc":"代码片段管理器","cover":"https://picsum.photos/seed/proj-5/700/460","tags":["Electron","Vue3"],"url":"#"},{"id":6,"name":"Portfolio","category":"Web 应用","desc":"个人作品集站点","cover":"https://picsum.photos/seed/proj-6/700/460","tags":["Vue3","GSAP"],"url":"#"}]}', 7, '2026-11-29 12:00:00'),
  (8, 'map_markers', '地图标记', '[{"name":"深圳","value":[114.057,22.543],"desc":"目前在深圳工作生活"},{"name":"杭州","value":[120.155,30.248],"desc":"大学所在的城市"},{"name":"成都","value":[104.066,30.572],"desc":"去过很多次的城市"},{"name":"大理","value":[100.267,25.606],"desc":"最想再去一次的地方"}]', 8, '2026-11-29 12:00:00');

INSERT IGNORE INTO `bs_resume` (`id`, `section`, `value`, `sort`, `update_time`) VALUES
  (1, 'personal_info', '{"name":"比特君","title":"前端开发工程师","age":"26 岁","location":"广东 深圳","avatar":"/images/sam.png","contact":{"phone":"138-0000-0000","email":"hello@bitspark.dev","github":"https://github.com/bitspark"}}', 1, '2026-11-29 12:00:00'),
  (2, 'advantages', '["4 年前端开发经验，熟悉主流框架与工程化体系","有从 0 到 1 独立搭建中后台系统的完整经验","注重代码质量，主导过团队代码规范与组件库建设","良好的沟通与协作能力，能承担跨团队的技术方案设计"]', 2, '2026-11-29 12:00:00'),
  (3, 'skills', '["Vue3(95%)","React(85%)","TypeScript(90%)","Vite(90%)","TailwindCSS(88%)","Node.js(75%)","Pinia(85%)","Sass(80%)","FastAPI(70%)","MySQL(72%)","Docker(68%)","Git(88%)"]', 3, '2026-11-29 12:00:00'),
  (4, 'work', '[{"company":"某科技有限公司","position":"高级前端开发工程师","period":"2022.09 - 至今","responsibilities":["负责公司核心中后台系统的前端架构设计与迭代维护","主导前端工程化改造，构建耗时从 6 分钟降至 40 秒","沉淀内部组件库与 Hooks 集合，覆盖 80% 业务场景","参与技术评审与 Code Review，带教 2 名初级工程师"]},{"company":"某互联网公司","position":"前端开发工程师","period":"2020.07 - 2022.08","responsibilities":["负责电商 C 端页面的开发与性能优化，LCP 提升 42%","搭建活动页可视化搭建平台，运营自助率提升至 90%","配合后端完成接口联调与埋点数据上报体系"]}]', 4, '2026-11-29 12:00:00'),
  (5, 'projects', '[{"name":"BitSpark 内容站点","role":"项目负责人 / 全栈开发","period":"2023.04 - 至今","description":["一个现代化的个人博客系统，包含前台展示、管理后台与服务端 API 三部分。","前台支持文章、相册、留言墙、闪念、足迹、里程碑等丰富内容形态。"],"techStack":{"frontend":"Vue3 / Vite / TypeScript","backend":"PHP / MySQL","deployment":"Docker / Nginx"},"highlights":["自定义 Markdown 渲染管线","基于 CSS 变量的暗色模式"],"challenges":["首屏渲染性能优化"],"achievements":["累计 500+ star"],"repositories":[{"name":"GitHub","url":"https://github.com/bitspark"}]},{"name":"企业级中后台管理平台","role":"前端负责人","period":"2022.10 - 2024.06","description":["面向 B 端的综合管理平台，覆盖权限、审批、报表等十余个业务模块。"],"techStack":{"frontend":"Vue3 / Vite / Pinia / Element Plus","backend":"Java / Spring Boot","deployment":"Docker / K8s"},"highlights":["基于 RBAC 的动态权限路由","统一的可配置化表单引擎"],"challenges":["复杂表单的性能问题"],"achievements":["支撑日均 3 万+ 请求","获得公司年度优秀项目奖"],"repositories":[]}]', 5, '2026-11-29 12:00:00'),
  (6, 'education', '{"school":"某某大学","major":"计算机科学与技术","degree":"本科","period":"2016.09 - 2020.06","achievements":["连续三年获得校级奖学金","担任计算机协会技术部部长","ACM 校赛二等奖"]}', 6, '2026-11-29 12:00:00'),
  (7, 'links', '{"github":"https://github.com/bitspark","csdn":"https://blog.csdn.net","blog":"https://bitspark.dev"}', 7, '2026-11-29 12:00:00');

