-- ============================================================
-- BitSpark 博客种子数据
-- 导入方式：mysql -u bitspark -p bitspark < database/seed.sql
-- 使用 INSERT IGNORE，重复导入不会因主键/唯一键冲突中断
-- ============================================================

SET NAMES utf8mb4;

INSERT IGNORE INTO `bs_admin_user` (`id`, `username`, `password`, `nickname`, `avatar`, `role`, `status`, `last_login`, `create_time`, `update_time`, `delete_time`) VALUES
  ('64beb391-5962-5d57-90f2-803cce13c947', 'admin', '$2y$10$m9ytV/0aztZksNmIixYdC.zUplOb9FjWdCv5n.HKCKHVuzFZuDTXO', '超级管理员', '/images/sam.png', 'superadmin', 1, NULL, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('df0c4da7-d6d5-5f7f-a7b5-7e479f36b0fb', 'editor', '$2y$10$m9ytV/0aztZksNmIixYdC.zUplOb9FjWdCv5n.HKCKHVuzFZuDTXO', '内容编辑', '/images/sam.png', 'editor', 1, NULL, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_cate` (`id`, `name`, `url`, `icon`, `description`, `parent_id`, `sort`, `article_count`, `create_time`, `update_time`, `delete_time`) VALUES
  ('b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7', '前端开发', 'frontend', 'code', 'Vue / React / 工程化', NULL, 1, 18, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('ddd8729c-acf0-552d-a8e2-afb5bc08492d', '后端技术', 'backend', 'server', 'PHP / Node / 数据库', NULL, 2, 12, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('5fc4977a-9aa3-5793-a171-6622584057b9', '算法与数据结构', 'algorithm', 'brain', '刷题笔记与题解', NULL, 3, 9, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('eff70f0f-242d-5b35-901c-675e8e2ac557', 'UI 设计', 'design', 'palette', '界面设计与交互', NULL, 4, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('8398c72d-48e9-5f51-b947-415e48745425', '生活随笔', 'life', 'coffee', '记录生活中的小确幸', NULL, 5, 11, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('3e71b695-524c-50cb-b3a1-824a05c42505', '运维部署', 'devops', 'rocket', 'Docker / Nginx / CI', NULL, 6, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('62eae466-9add-5c05-9f64-bf42f31c91f2', '学习笔记', 'notes', 'book', '各类学习资料整理', NULL, 7, 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('48fe3050-c9f8-5ba3-ba00-d1b5f9767a1f', '计算机网络', 'network', '', '', '62eae466-9add-5c05-9f64-bf42f31c91f2', 1, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('e42e462a-cd5f-5d85-b5d0-ac9201ae3680', '操作系统', 'os', '', '', '62eae466-9add-5c05-9f64-bf42f31c91f2', 2, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('db636750-5337-58a2-b99e-cb80f5102d92', '数据库原理', 'db', '', '', '62eae466-9add-5c05-9f64-bf42f31c91f2', 3, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_tag` (`id`, `name`, `color`, `article_count`, `create_time`, `update_time`, `delete_time`) VALUES
  ('d8341694-d983-5e21-80d8-a0b45cce16d3', 'Vue3', '#42b883', 14, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('23978f67-c1e4-588a-b21d-8791b144203b', 'TypeScript', '#3178c6', 12, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('0941bc31-5119-5b36-9a2a-ffc593538892', 'Vite', '#646cff', 9, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('c3d7e258-3f8d-5f2a-b5a7-c49eea299925', 'React', '#61dafb', 8, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('baa1bf31-967c-5e03-87c6-fda9ef658854', 'TailwindCSS', '#38bdf8', 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('35fbd35b-4423-5ea8-b317-ce6869676ca1', 'Node.js', '#68a063', 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('2f4434d6-0497-5528-a338-988f57045e19', 'FastAPI', '#009688', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('2268ca5a-03c7-5adb-96fe-8e7a11a8a46d', 'PHP', '#777bb4', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('5dace52a-4f14-5cc9-b019-8d6ec3f2ad28', 'Docker', '#2496ed', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('26a43a43-9a4a-5e7d-8f22-6cce28241d4c', 'Nginx', '#009639', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('93a2127f-fc4b-5dd0-a6fb-64d508f0ebe1', 'MySQL', '#00758f', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('db567471-a49a-5edb-923a-50b515a51075', '算法', '#f59e0b', 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('edfac75b-c805-5bc0-9f62-5b1f145c8a27', '性能优化', '#ef4444', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd', '源码阅读', '#8b5cf6', 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('86841137-9464-5c8e-bad9-21c57cd60431', 'Design', '#ec4899', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('54f114eb-de8f-5bbb-8aef-4c86e50aba43', 'Sass', '#cf649a', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('daf8dc23-c51c-5eb7-b60a-2d3acd3e65fe', 'Pinia', '#ffd859', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('c71f48f9-2dd9-543e-b480-0c7a647ab1db', 'Git', '#f05032', 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('2d5cd729-698f-524d-8a1c-342386fb2779', 'UniApp', '#2b9939', 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('15c0221b-2102-59fa-91d3-270e2f888a96', '随笔', '#0ea5e9', 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_article` (`id`, `title`, `abstract`, `content`, `cover`, `author`, `status`, `type`, `is_top`, `is_encrypt`, `password`, `read_count`, `like_count`, `share_count`, `comment_count`, `config`, `create_time`, `update_time`, `delete_time`) VALUES
  ('3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', 'Vue3 组合式 API 完全指南：从 setup 到逻辑复用', '组合式 API 是 Vue3 最核心的变化。本文从 setup 语法糖、响应式原理、生命周期到自定义 Hook 的抽取，系统梳理组合式 API 的实践路径。', '> 本文收录于「前端开发」分类，涉及 Vue3、TypeScript、Vite 等技术点。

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
  ('0c238415-adfe-50bc-b090-618a4b6f197f', 'Vite 插件开发实战：写一个自动生成路由的插件', '约定式路由能大幅减少样板代码。本文基于 Vite 的插件钩子，实现一个扫描 pages 目录自动生成路由表的插件。', '> 本文收录于「前端开发」分类，涉及 Vite、Node.js、源码阅读 等技术点。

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
  ('aea1690d-f474-55ef-a82b-418db7994dc9', 'TailwindCSS v4 迁移笔记：从配置式到 CSS-first', 'v4 用 @theme 取代了 tailwind.config.js，自定义工具类与 dark variant 的写法都发生了变化。', '> 本文收录于「前端开发」分类，涉及 TailwindCSS、Sass、Vite 等技术点。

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
  ('f7798027-5575-59cc-841a-0691abcea977', 'Pinia 状态管理的五种设计模式', '从基础 Store 到组合式 Store、持久化、模块拆分，总结在实际项目中提炼出来的五种状态组织方式。', '> 本文收录于「前端开发」分类，涉及 Vue3、Pinia、TypeScript 等技术点。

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
  ('b83c6d9e-bb42-5b68-944f-15c9683d85d4', '手写一个 Masonry 瀑布流组件', 'React-masonry-css 很好用，但自己实现一遍才能理解高度分配与响应式列数的取舍。', '> 本文收录于「前端开发」分类，涉及 Vue3、性能优化、Design 等技术点。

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
  ('4900be3c-6ab8-560e-8d91-bd5fd98375ec', 'React 18 并发特性在真实项目中的落地', 'useTransition 与 useDeferredValue 到底该在什么场景用？本文用一次长列表搜索优化的经历来说明。', '> 本文收录于「前端开发」分类，涉及 React、性能优化 等技术点。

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
  ('c603f7eb-5693-5345-9f59-0032d3b42e58', '从 0 到 1 实现一个 Markdown 渲染器', 'markdown-it、highlight.js、KaTeX 的组合与踩坑记录，包含代码块复制、行号、折叠等增强。', '> 本文收录于「前端开发」分类，涉及 TypeScript、源码阅读、TailwindCSS 等技术点。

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
  ('58a8b079-40c6-59f8-9d26-c08f110657dd', 'CSS 现代布局：Grid 与 Flex 的边界在哪里', '很多人把 Grid 当成 Flex 的替代品，其实两者解决的是不同维度的问题。', '> 本文收录于「前端开发」分类，涉及 Design、Sass 等技术点。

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
  ('fc61a251-6a87-597e-921c-21e01e1507ed', '前端性能优化清单：从 FCP 到 INP', '整理了一份可执行的前端性能优化清单，每一项都标注了预期收益与实施成本。', '> 本文收录于「前端开发」分类，涉及 性能优化、Vite、TypeScript 等技术点。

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
  ('cb2ae327-56a3-566b-a789-05d596fa9b5b', 'TypeScript 类型体操入门：从 Partial 到递归类型', '类型编程并不神秘，掌握条件类型、映射类型、infer 三件套就能写出绝大多数工具类型。', '> 本文收录于「前端开发」分类，涉及 TypeScript、源码阅读 等技术点。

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
  ('d7fe3863-c730-5eb1-9d3b-657230085938', 'UniApp-X 开发跨端应用的体验与坑', '一套代码同时跑 H5、小程序与 App，听起来很美好，实际开发中要注意很多平台差异。', '> 本文收录于「前端开发」分类，涉及 UniApp、Vue3 等技术点。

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
  ('9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', 'CSS 变量驱动的暗色模式实现方案', '用 CSS 自定义属性 + class 切换，实现零闪烁、支持系统偏好跟随的暗色模式。', '> 本文收录于「前端开发」分类，涉及 Design、Sass、TailwindCSS 等技术点。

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
  ('1916dd8b-6f16-5692-ab75-10c447be1063', 'FastAPI 快速上手：从依赖注入到后台任务', 'FastAPI 的依赖注入系统非常好用，本文结合一个真实的接口服务示例讲解它的设计思想。', '> 本文收录于「后端技术」分类，涉及 FastAPI、Node.js 等技术点。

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
  ('57883e28-75f3-588e-9fae-c3a1eb993f17', 'PHP 接口安全审计实战：从请求分析到修复', '记录一次对第三方 PHP 项目的安全审计过程，包括越权、SQL 注入、文件上传等常见问题。', '> 本文收录于「后端技术」分类，涉及 PHP、MySQL 等技术点。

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
  ('ef74a580-a90c-505b-a550-c1b420e9e5b4', 'MySQL 索引优化：为什么你的查询没走索引', '通过 EXPLAIN 分析执行计划，总结出十种最常见导致索引失效的写法。', '> 本文收录于「后端技术」分类，涉及 MySQL、性能优化 等技术点。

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
  ('ba8f5347-f3d5-5eaa-841b-c489ea1964a2', 'Node.js 流式处理大文件的最佳实践', '用 Stream 处理 GB 级文件，避免把内存吃满。包含背压处理与管道组合的技巧。', '> 本文收录于「后端技术」分类，涉及 Node.js、性能优化 等技术点。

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
  ('2516482f-d25c-5ee7-ba9e-63593b3e2491', '设计一个高可用的短链接服务', '从发号器、哈希算法到缓存穿透，拆解短链接系统的完整设计思路。', '> 本文收录于「后端技术」分类，涉及 MySQL、Node.js、Docker 等技术点。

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
  ('6a606085-72a5-550a-ab9a-377ae1d8bfeb', 'Docker 多阶段构建：把镜像从 1.2G 压到 80M', '一次 Node 项目镜像瘦身的完整记录，包含依赖分层、构建缓存与 .dockerignore 技巧。', '> 本文收录于「运维部署」分类，涉及 Docker、性能优化 等技术点。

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
  ('a70a8579-cd66-5586-b2dd-a8d27c1c20d2', 'Nginx 反向代理配置速查手册', '整理了一份常用的 Nginx 配置片段，涵盖负载均衡、HTTPS、跨域、静态资源缓存。', '> 本文收录于「运维部署」分类，涉及 Nginx、Docker 等技术点。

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
  ('3c5e5426-590c-5725-b773-b2a0d7f49095', 'GitHub Actions 自动化部署全流程', '从代码提交到服务器自动更新，用 Actions 串起构建、测试与部署的完整链路。', '> 本文收录于「运维部署」分类，涉及 Git、Docker、Nginx 等技术点。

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
  ('0e337a6d-9b34-536b-998c-29f5d64bee98', '二叉树的四种遍历方式与常见变体', '前中后序与层序遍历的递归/迭代实现，以及它们的应用场景。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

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
  ('f6614af9-13aa-54f4-992c-09ece8f2bd09', '动态规划入门：从背包问题到状态压缩', '把 DP 拆成「状态定义 + 转移方程 + 边界」三步，很多题目就不再可怕。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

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
  ('79cdf41e-00b0-5c72-86f9-1553ba58839a', '并查集：解决连通性问题的利器', '路径压缩与按秩合并让并查集接近 O(1)，本文给出模板与四道典型例题。', '> 本文收录于「算法与数据结构」分类，涉及 算法 等技术点。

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
  ('29ee938e-13d8-5b95-86a0-45cfe228efc2', '滑动窗口技巧总结', '子数组/子串类问题的统一解法，配合两道硬题讲清窗口何时收缩。', '> 本文收录于「算法与数据结构」分类，涉及 算法、源码阅读 等技术点。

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
  ('4337ff95-1cab-523f-a129-c14bc299e6d8', '计算机网络：TCP 三次握手到底在确认什么', '从序列号同步的角度理解三次握手，以及为什么不是两次或四次。', '> 本文收录于「学习笔记」分类，涉及 算法 等技术点。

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
  ('88add22f-42f4-5503-8ea3-9f6db5d39487', '操作系统：进程与线程的本质区别', '从资源分配与调度单位两个维度，讲清楚进程和线程到底差在哪里。', '> 本文收录于「学习笔记」分类，涉及 算法 等技术点。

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
  ('458b2147-2692-5ce9-946c-f596f28b5bb3', '数据库原理：事务隔离级别与幻读', '四种隔离级别各自的并发问题，以及 MySQL 是如何用间隙锁解决幻读的。', '> 本文收录于「学习笔记」分类，涉及 MySQL、算法 等技术点。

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
  ('3da28e27-c10d-5d0b-adfe-252ae2b2c344', '写给自己的一封信：关于坚持这件事', '坚持写作三年，我最大的感受是：真正难的不是开始，而是把一件事重复做下去。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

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
  ('ed57373d-ec55-5baf-802e-f5e504fdb68c', '城市漫步：在旧书店度过的一个下午', '偶然走进一家开了二十年的旧书店，闻着纸墨的味道，时间好像慢了下来。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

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
  ('01dc23b5-3423-51ca-bf69-c9386c1130d0', '我的 2024 年终总结', '换了一份工作、上线了两个开源项目、读了 18 本书。记录一下这一年的得与失。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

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
  ('26f5b4dd-1f2e-5576-a501-9ac26f73ea0c', '深夜食堂：一个人也要好好吃饭', '加班回来给自己煮一碗面，是成年人最简单的治愈方式。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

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
  ('999deb59-94d4-503a-98e8-a8cb485fd1ae', '关于「专注」这件小事', '信息过载的时代，能把注意力完整地交给一件事，本身就是一种稀缺能力。', '> 本文收录于「生活随笔」分类，涉及 随笔 等技术点。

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
  ('3005227a-176c-5a21-9d21-62beb369c5d8', '设计系统入门：从颜色开始建立秩序', '一个可维护的设计系统，一定是从有限的设计令牌开始的。', '> 本文收录于「UI 设计」分类，涉及 Design、TailwindCSS 等技术点。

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
  ('84059187-aa6d-5dae-942e-eab314ea1438', '界面中的留白：less is more', '留白不是浪费空间，而是给视线留出呼吸的余地。', '> 本文收录于「UI 设计」分类，涉及 Design 等技术点。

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
  ('fe476529-e3c8-5fc5-9ea5-2d66fe3add07', '暗色模式配色的一些经验', '暗色模式不是把白色换成黑色那么简单，需要重新建立层级与对比。', '> 本文收录于「UI 设计」分类，涉及 Design、Sass 等技术点。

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
  ('be24a5f3-dd0c-5bfc-8a10-72f4b87bcba6', '动效设计：让交互有温度的 8 个原则', '好的动效是「感觉不到它的存在」，却让整个产品变得顺畅。', '> 本文收录于「UI 设计」分类，涉及 Design、性能优化 等技术点。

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
  ('b0833691-2dad-58b2-b918-ec23f876bc98', '微交互：按钮反馈如何做到恰到好处', '从 hover、active、ripple 到爱心粒子，聊聊按钮反馈的层次设计。', '> 本文收录于「UI 设计」分类，涉及 Design、Vue3 等技术点。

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
  ('a6c57d8b-5d3c-5712-a2f7-bad21c106e5a', 'Vue3 源码阅读：响应式系统是如何工作的', '从 reactive、effect、track、trigger 四个核心函数入手，拆解 Vue3 的响应式实现。', '> 本文收录于「前端开发」分类，涉及 Vue3、源码阅读、TypeScript 等技术点。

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
  ('74f1b40b-e340-582c-8db7-38ccd6ca98de', '从 Webpack 到 Vite：构建工具演进史', '为什么 Vite 在开发环境能这么快？ESM、esbuild 与按需编译是关键。', '> 本文收录于「前端开发」分类，涉及 Vite、源码阅读、性能优化 等技术点。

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
  ('f1911d6c-9d63-5b29-99e1-67cf595acfb6', '一次线上白屏问题的排查记录', '发布后部分用户白屏，最终定位到是一个 CSS 属性在低版本内核下解析失败。', '> 本文收录于「运维部署」分类，涉及 性能优化、Nginx 等技术点。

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
  ('5b4f8cea-8eaa-5eff-b93c-4a60de776882', '写给前端新人的学习路线', '不要一上来就追新框架，先把 HTML/CSS/JS 三大件打牢才是正解。', '> 本文收录于「前端开发」分类，涉及 Vue3、TypeScript、随笔 等技术点。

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
  ('3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('0c238415-adfe-50bc-b090-618a4b6f197f', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('aea1690d-f474-55ef-a82b-418db7994dc9', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('f7798027-5575-59cc-841a-0691abcea977', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('b83c6d9e-bb42-5b68-944f-15c9683d85d4', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('4900be3c-6ab8-560e-8d91-bd5fd98375ec', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('c603f7eb-5693-5345-9f59-0032d3b42e58', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('58a8b079-40c6-59f8-9d26-c08f110657dd', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('fc61a251-6a87-597e-921c-21e01e1507ed', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('cb2ae327-56a3-566b-a789-05d596fa9b5b', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('d7fe3863-c730-5eb1-9d3b-657230085938', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('1916dd8b-6f16-5692-ab75-10c447be1063', 'ddd8729c-acf0-552d-a8e2-afb5bc08492d'),
  ('57883e28-75f3-588e-9fae-c3a1eb993f17', 'ddd8729c-acf0-552d-a8e2-afb5bc08492d'),
  ('ef74a580-a90c-505b-a550-c1b420e9e5b4', 'ddd8729c-acf0-552d-a8e2-afb5bc08492d'),
  ('ba8f5347-f3d5-5eaa-841b-c489ea1964a2', 'ddd8729c-acf0-552d-a8e2-afb5bc08492d'),
  ('2516482f-d25c-5ee7-ba9e-63593b3e2491', 'ddd8729c-acf0-552d-a8e2-afb5bc08492d'),
  ('6a606085-72a5-550a-ab9a-377ae1d8bfeb', '3e71b695-524c-50cb-b3a1-824a05c42505'),
  ('a70a8579-cd66-5586-b2dd-a8d27c1c20d2', '3e71b695-524c-50cb-b3a1-824a05c42505'),
  ('3c5e5426-590c-5725-b773-b2a0d7f49095', '3e71b695-524c-50cb-b3a1-824a05c42505'),
  ('0e337a6d-9b34-536b-998c-29f5d64bee98', '5fc4977a-9aa3-5793-a171-6622584057b9'),
  ('f6614af9-13aa-54f4-992c-09ece8f2bd09', '5fc4977a-9aa3-5793-a171-6622584057b9'),
  ('79cdf41e-00b0-5c72-86f9-1553ba58839a', '5fc4977a-9aa3-5793-a171-6622584057b9'),
  ('29ee938e-13d8-5b95-86a0-45cfe228efc2', '5fc4977a-9aa3-5793-a171-6622584057b9'),
  ('4337ff95-1cab-523f-a129-c14bc299e6d8', '62eae466-9add-5c05-9f64-bf42f31c91f2'),
  ('88add22f-42f4-5503-8ea3-9f6db5d39487', '62eae466-9add-5c05-9f64-bf42f31c91f2'),
  ('458b2147-2692-5ce9-946c-f596f28b5bb3', '62eae466-9add-5c05-9f64-bf42f31c91f2'),
  ('3da28e27-c10d-5d0b-adfe-252ae2b2c344', '8398c72d-48e9-5f51-b947-415e48745425'),
  ('ed57373d-ec55-5baf-802e-f5e504fdb68c', '8398c72d-48e9-5f51-b947-415e48745425'),
  ('01dc23b5-3423-51ca-bf69-c9386c1130d0', '8398c72d-48e9-5f51-b947-415e48745425'),
  ('26f5b4dd-1f2e-5576-a501-9ac26f73ea0c', '8398c72d-48e9-5f51-b947-415e48745425'),
  ('999deb59-94d4-503a-98e8-a8cb485fd1ae', '8398c72d-48e9-5f51-b947-415e48745425'),
  ('3005227a-176c-5a21-9d21-62beb369c5d8', 'eff70f0f-242d-5b35-901c-675e8e2ac557'),
  ('84059187-aa6d-5dae-942e-eab314ea1438', 'eff70f0f-242d-5b35-901c-675e8e2ac557'),
  ('fe476529-e3c8-5fc5-9ea5-2d66fe3add07', 'eff70f0f-242d-5b35-901c-675e8e2ac557'),
  ('be24a5f3-dd0c-5bfc-8a10-72f4b87bcba6', 'eff70f0f-242d-5b35-901c-675e8e2ac557'),
  ('b0833691-2dad-58b2-b918-ec23f876bc98', 'eff70f0f-242d-5b35-901c-675e8e2ac557'),
  ('a6c57d8b-5d3c-5712-a2f7-bad21c106e5a', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('74f1b40b-e340-582c-8db7-38ccd6ca98de', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7'),
  ('f1911d6c-9d63-5b29-99e1-67cf595acfb6', '3e71b695-524c-50cb-b3a1-824a05c42505'),
  ('5b4f8cea-8eaa-5eff-b93c-4a60de776882', 'b30d7628-ec7b-5b40-a8ea-3eaa8f3ff0a7');

INSERT IGNORE INTO `bs_article_tag` (`article_id`, `tag_id`) VALUES
  ('3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', '0941bc31-5119-5b36-9a2a-ffc593538892'),
  ('0c238415-adfe-50bc-b090-618a4b6f197f', '0941bc31-5119-5b36-9a2a-ffc593538892'),
  ('0c238415-adfe-50bc-b090-618a4b6f197f', '35fbd35b-4423-5ea8-b317-ce6869676ca1'),
  ('0c238415-adfe-50bc-b090-618a4b6f197f', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('aea1690d-f474-55ef-a82b-418db7994dc9', 'baa1bf31-967c-5e03-87c6-fda9ef658854'),
  ('aea1690d-f474-55ef-a82b-418db7994dc9', '54f114eb-de8f-5bbb-8aef-4c86e50aba43'),
  ('aea1690d-f474-55ef-a82b-418db7994dc9', '0941bc31-5119-5b36-9a2a-ffc593538892'),
  ('f7798027-5575-59cc-841a-0691abcea977', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('f7798027-5575-59cc-841a-0691abcea977', 'daf8dc23-c51c-5eb7-b60a-2d3acd3e65fe'),
  ('f7798027-5575-59cc-841a-0691abcea977', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('b83c6d9e-bb42-5b68-944f-15c9683d85d4', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('b83c6d9e-bb42-5b68-944f-15c9683d85d4', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('b83c6d9e-bb42-5b68-944f-15c9683d85d4', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('4900be3c-6ab8-560e-8d91-bd5fd98375ec', 'c3d7e258-3f8d-5f2a-b5a7-c49eea299925'),
  ('4900be3c-6ab8-560e-8d91-bd5fd98375ec', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('c603f7eb-5693-5345-9f59-0032d3b42e58', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('c603f7eb-5693-5345-9f59-0032d3b42e58', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('c603f7eb-5693-5345-9f59-0032d3b42e58', 'baa1bf31-967c-5e03-87c6-fda9ef658854'),
  ('58a8b079-40c6-59f8-9d26-c08f110657dd', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('58a8b079-40c6-59f8-9d26-c08f110657dd', '54f114eb-de8f-5bbb-8aef-4c86e50aba43'),
  ('fc61a251-6a87-597e-921c-21e01e1507ed', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('fc61a251-6a87-597e-921c-21e01e1507ed', '0941bc31-5119-5b36-9a2a-ffc593538892'),
  ('fc61a251-6a87-597e-921c-21e01e1507ed', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('cb2ae327-56a3-566b-a789-05d596fa9b5b', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('cb2ae327-56a3-566b-a789-05d596fa9b5b', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('d7fe3863-c730-5eb1-9d3b-657230085938', '2d5cd729-698f-524d-8a1c-342386fb2779'),
  ('d7fe3863-c730-5eb1-9d3b-657230085938', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', '54f114eb-de8f-5bbb-8aef-4c86e50aba43'),
  ('9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', 'baa1bf31-967c-5e03-87c6-fda9ef658854'),
  ('1916dd8b-6f16-5692-ab75-10c447be1063', '2f4434d6-0497-5528-a338-988f57045e19'),
  ('1916dd8b-6f16-5692-ab75-10c447be1063', '35fbd35b-4423-5ea8-b317-ce6869676ca1'),
  ('57883e28-75f3-588e-9fae-c3a1eb993f17', '2268ca5a-03c7-5adb-96fe-8e7a11a8a46d'),
  ('57883e28-75f3-588e-9fae-c3a1eb993f17', '93a2127f-fc4b-5dd0-a6fb-64d508f0ebe1'),
  ('ef74a580-a90c-505b-a550-c1b420e9e5b4', '93a2127f-fc4b-5dd0-a6fb-64d508f0ebe1'),
  ('ef74a580-a90c-505b-a550-c1b420e9e5b4', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('ba8f5347-f3d5-5eaa-841b-c489ea1964a2', '35fbd35b-4423-5ea8-b317-ce6869676ca1'),
  ('ba8f5347-f3d5-5eaa-841b-c489ea1964a2', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('2516482f-d25c-5ee7-ba9e-63593b3e2491', '93a2127f-fc4b-5dd0-a6fb-64d508f0ebe1'),
  ('2516482f-d25c-5ee7-ba9e-63593b3e2491', '35fbd35b-4423-5ea8-b317-ce6869676ca1'),
  ('2516482f-d25c-5ee7-ba9e-63593b3e2491', '5dace52a-4f14-5cc9-b019-8d6ec3f2ad28'),
  ('6a606085-72a5-550a-ab9a-377ae1d8bfeb', '5dace52a-4f14-5cc9-b019-8d6ec3f2ad28'),
  ('6a606085-72a5-550a-ab9a-377ae1d8bfeb', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('a70a8579-cd66-5586-b2dd-a8d27c1c20d2', '26a43a43-9a4a-5e7d-8f22-6cce28241d4c'),
  ('a70a8579-cd66-5586-b2dd-a8d27c1c20d2', '5dace52a-4f14-5cc9-b019-8d6ec3f2ad28'),
  ('3c5e5426-590c-5725-b773-b2a0d7f49095', 'c71f48f9-2dd9-543e-b480-0c7a647ab1db'),
  ('3c5e5426-590c-5725-b773-b2a0d7f49095', '5dace52a-4f14-5cc9-b019-8d6ec3f2ad28'),
  ('3c5e5426-590c-5725-b773-b2a0d7f49095', '26a43a43-9a4a-5e7d-8f22-6cce28241d4c'),
  ('0e337a6d-9b34-536b-998c-29f5d64bee98', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('f6614af9-13aa-54f4-992c-09ece8f2bd09', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('79cdf41e-00b0-5c72-86f9-1553ba58839a', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('29ee938e-13d8-5b95-86a0-45cfe228efc2', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('29ee938e-13d8-5b95-86a0-45cfe228efc2', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('4337ff95-1cab-523f-a129-c14bc299e6d8', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('88add22f-42f4-5503-8ea3-9f6db5d39487', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('458b2147-2692-5ce9-946c-f596f28b5bb3', '93a2127f-fc4b-5dd0-a6fb-64d508f0ebe1'),
  ('458b2147-2692-5ce9-946c-f596f28b5bb3', 'db567471-a49a-5edb-923a-50b515a51075'),
  ('3da28e27-c10d-5d0b-adfe-252ae2b2c344', '15c0221b-2102-59fa-91d3-270e2f888a96'),
  ('ed57373d-ec55-5baf-802e-f5e504fdb68c', '15c0221b-2102-59fa-91d3-270e2f888a96'),
  ('01dc23b5-3423-51ca-bf69-c9386c1130d0', '15c0221b-2102-59fa-91d3-270e2f888a96'),
  ('26f5b4dd-1f2e-5576-a501-9ac26f73ea0c', '15c0221b-2102-59fa-91d3-270e2f888a96'),
  ('999deb59-94d4-503a-98e8-a8cb485fd1ae', '15c0221b-2102-59fa-91d3-270e2f888a96'),
  ('3005227a-176c-5a21-9d21-62beb369c5d8', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('3005227a-176c-5a21-9d21-62beb369c5d8', 'baa1bf31-967c-5e03-87c6-fda9ef658854'),
  ('84059187-aa6d-5dae-942e-eab314ea1438', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('fe476529-e3c8-5fc5-9ea5-2d66fe3add07', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('fe476529-e3c8-5fc5-9ea5-2d66fe3add07', '54f114eb-de8f-5bbb-8aef-4c86e50aba43'),
  ('be24a5f3-dd0c-5bfc-8a10-72f4b87bcba6', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('be24a5f3-dd0c-5bfc-8a10-72f4b87bcba6', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('b0833691-2dad-58b2-b918-ec23f876bc98', '86841137-9464-5c8e-bad9-21c57cd60431'),
  ('b0833691-2dad-58b2-b918-ec23f876bc98', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('a6c57d8b-5d3c-5712-a2f7-bad21c106e5a', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('a6c57d8b-5d3c-5712-a2f7-bad21c106e5a', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('a6c57d8b-5d3c-5712-a2f7-bad21c106e5a', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('74f1b40b-e340-582c-8db7-38ccd6ca98de', '0941bc31-5119-5b36-9a2a-ffc593538892'),
  ('74f1b40b-e340-582c-8db7-38ccd6ca98de', '0958395e-b84d-5cf5-9f34-dd3ce0b3e6cd'),
  ('74f1b40b-e340-582c-8db7-38ccd6ca98de', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('f1911d6c-9d63-5b29-99e1-67cf595acfb6', 'edfac75b-c805-5bc0-9f62-5b1f145c8a27'),
  ('f1911d6c-9d63-5b29-99e1-67cf595acfb6', '26a43a43-9a4a-5e7d-8f22-6cce28241d4c'),
  ('5b4f8cea-8eaa-5eff-b93c-4a60de776882', 'd8341694-d983-5e21-80d8-a0b45cce16d3'),
  ('5b4f8cea-8eaa-5eff-b93c-4a60de776882', '23978f67-c1e4-588a-b21d-8791b144203b'),
  ('5b4f8cea-8eaa-5eff-b93c-4a60de776882', '15c0221b-2102-59fa-91d3-270e2f888a96');

INSERT IGNORE INTO `bs_comment` (`id`, `article_id`, `parent_id`, `nickname`, `avatar`, `email`, `site`, `address`, `browser`, `system`, `content`, `like_count`, `status`, `create_time`, `update_time`, `delete_time`) VALUES
  ('daec819d-fb50-5e37-b3ef-d39c961f553b', '3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', NULL, '林深见鹿', 'https://picsum.photos/seed/avatar-c-1/80/80', 'user1@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '写得太清楚了，收藏慢慢看！', 7, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  ('8d1a29e0-00c7-5301-ad2b-db3c2bcc1488', '3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', 'daec819d-fb50-5e37-b3ef-d39c961f553b', '晚风', 'https://picsum.photos/seed/avatar-c-1-1/80/80', 'user101@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  ('78321b08-f924-521f-b275-229ae9dcbcd7', '3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', 'daec819d-fb50-5e37-b3ef-d39c961f553b', '云端漫步', 'https://picsum.photos/seed/avatar-c-1-2/80/80', 'user102@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-06-17 09:00:00', '2025-06-17 09:00:00', NULL),
  ('201ff963-2ba8-57d3-9dc2-6915ef709bde', '0c238415-adfe-50bc-b090-618a4b6f197f', NULL, '一只前端猫', 'https://picsum.photos/seed/avatar-c-2/80/80', 'user2@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '正好在做类似的东西，感谢分享～', 14, 'approved', '2025-06-14 09:00:00', '2025-06-14 09:00:00', NULL),
  ('30fd891f-32a3-5f11-946f-3deaef5cb37e', 'aea1690d-f474-55ef-a82b-418db7994dc9', NULL, 'CodeRunner', 'https://picsum.photos/seed/avatar-c-3/80/80', 'user3@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '这块我之前踩过坑，确实是这样。', 21, 'approved', '2025-06-11 09:00:00', '2025-06-11 09:00:00', NULL),
  ('b1c18a11-d3c8-5862-bf1b-121e61ef3206', 'f7798027-5575-59cc-841a-0691abcea977', NULL, '晚风', 'https://picsum.photos/seed/avatar-c-4/80/80', 'user4@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '图挂了？？可以重新上传一下吗', 28, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  ('18bbe117-4bea-53cd-ac43-760945b604a6', 'f7798027-5575-59cc-841a-0691abcea977', 'b1c18a11-d3c8-5862-bf1b-121e61ef3206', '云端漫步', 'https://picsum.photos/seed/avatar-c-4-1/80/80', 'user401@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  ('0f01737f-bab0-51f9-84f4-ec4921f4ef13', 'f7798027-5575-59cc-841a-0691abcea977', 'b1c18a11-d3c8-5862-bf1b-121e61ef3206', 'Sonder', 'https://picsum.photos/seed/avatar-c-4-2/80/80', 'user402@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-06-08 09:00:00', '2025-06-08 09:00:00', NULL),
  ('97626278-dad6-5089-a0e3-9a3f9940acda', 'b83c6d9e-bb42-5b68-944f-15c9683d85d4', NULL, '半糖不加冰', 'https://picsum.photos/seed/avatar-c-5/80/80', 'user5@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '学到了，谢谢博主。', 5, 'approved', '2025-06-05 09:00:00', '2025-06-05 09:00:00', NULL),
  ('bc666035-def8-5f12-9d5f-eecc2fe9b911', '4900be3c-6ab8-560e-8d91-bd5fd98375ec', NULL, '夜行者', 'https://picsum.photos/seed/avatar-c-6/80/80', 'user6@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '期待后续的进阶篇。', 12, 'pending', '2025-06-02 09:00:00', '2025-06-02 09:00:00', NULL),
  ('3b5d16ca-8a1b-56d7-9c3b-309f3e2898bb', 'c603f7eb-5693-5345-9f59-0032d3b42e58', NULL, '云端漫步', 'https://picsum.photos/seed/avatar-c-7/80/80', 'user7@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '代码可以直接跑吗，我这边报了个小错。', 19, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  ('ee8a6e00-4ef0-5a7f-b795-3393d8b94892', 'c603f7eb-5693-5345-9f59-0032d3b42e58', '3b5d16ca-8a1b-56d7-9c3b-309f3e2898bb', 'Sonder', 'https://picsum.photos/seed/avatar-c-7-1/80/80', 'user701@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  ('72c4b9e8-3547-53f7-8dc6-86da248b4c2e', 'c603f7eb-5693-5345-9f59-0032d3b42e58', '3b5d16ca-8a1b-56d7-9c3b-309f3e2898bb', '林深见鹿', 'https://picsum.photos/seed/avatar-c-7-2/80/80', 'user702@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-05-30 09:00:00', '2025-05-30 09:00:00', NULL),
  ('8a579759-872b-50b6-9db5-b0039cf5aef0', '58a8b079-40c6-59f8-9d26-c08f110657dd', NULL, '小满', 'https://picsum.photos/seed/avatar-c-8/80/80', 'user8@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '讲得比官方文档还明白。', 26, 'approved', '2025-05-27 09:00:00', '2025-05-27 09:00:00', NULL),
  ('b7f33e17-41f1-5d99-9e2c-67fde6322eb5', 'fc61a251-6a87-597e-921c-21e01e1507ed', NULL, 'Echo', 'https://picsum.photos/seed/avatar-c-9/80/80', 'user9@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '有个疑问：并发场景下会不会有问题？', 3, 'approved', '2025-05-24 09:00:00', '2025-05-24 09:00:00', NULL),
  ('a926d2ce-e31f-5b0a-9443-dae7a487f39d', 'cb2ae327-56a3-566b-a789-05d596fa9b5b', NULL, 'Sonder', 'https://picsum.photos/seed/avatar-c-10/80/80', 'user10@example.com', 'https://example.com', '浙江 杭州', 'Edge 125', 'macOS 15', '已 star，持续关注。', 10, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  ('34649ae3-6c0b-5cfc-8268-37381ad81242', 'cb2ae327-56a3-566b-a789-05d596fa9b5b', 'a926d2ce-e31f-5b0a-9443-dae7a487f39d', '林深见鹿', 'https://picsum.photos/seed/avatar-c-10-1/80/80', 'user1001@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '同问，蹲一个答案。', 0, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  ('f8cbc0ac-2d9a-5060-9d2c-42bd6dea6ac9', 'cb2ae327-56a3-566b-a789-05d596fa9b5b', 'a926d2ce-e31f-5b0a-9443-dae7a487f39d', '晚风', 'https://picsum.photos/seed/avatar-c-10-2/80/80', 'user1002@example.com', 'https://example.com', '广东 深圳', 'Chrome 126', 'Windows 11', '楼上正解，我刚试了没问题。', 0, 'approved', '2025-05-21 09:00:00', '2025-05-21 09:00:00', NULL),
  ('ee8d7a3a-d852-53bc-aaaa-aa777ff4e78d', '3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', NULL, '拾光者', 'https://picsum.photos/seed/avatar-c-11/80/80', 'user11@example.com', 'https://example.com', '北京 海淀', 'Safari 17', 'Ubuntu 24.04', '第一段就把我困惑点说清楚了，牛。', 17, 'approved', '2025-05-18 09:00:00', '2025-05-18 09:00:00', NULL),
  ('b68bf952-ce2d-5ee5-a425-5736dbb2c654', '0c238415-adfe-50bc-b090-618a4b6f197f', NULL, '青柠', 'https://picsum.photos/seed/avatar-c-12/80/80', 'user12@example.com', 'https://example.com', '四川 成都', 'Firefox 127', 'iOS 18', '过来复习一遍，又 get 到新东西。', 24, 'approved', '2025-05-15 09:00:00', '2025-05-15 09:00:00', NULL);

INSERT IGNORE INTO `bs_wall` (`id`, `name`, `avatar`, `content`, `color`, `site`, `address`, `create_time`, `update_time`, `delete_time`) VALUES
  ('19a25894-633c-5f9f-82fa-b16ac14c639d', 'CodeRunner', 'https://picsum.photos/seed/wall-avatar-0/100/100', '第一次来，博客做得很漂亮，收藏了～', 0, '', '四川 成都', '2025-06-18 12:00:00', '2025-06-18 12:00:00', NULL),
  ('2d659665-a72f-5d67-8817-e8f24245a282', '晚风', 'https://picsum.photos/seed/wall-avatar-1/100/100', '路过留个脚印，欢迎回访！', 1, '', '江苏 南京', '2025-06-14 12:00:00', '2025-06-14 12:00:00', NULL),
  ('165329d6-a9a1-5cdb-a6aa-7187b24b6868', '半糖不加冰', 'https://picsum.photos/seed/wall-avatar-2/100/100', '博主的文章质量很高，学到了很多。', 2, '', '湖北 武汉', '2025-06-10 12:00:00', '2025-06-10 12:00:00', NULL),
  ('e6987e2b-7a80-5151-bc20-031eb9c475de', '夜行者', 'https://picsum.photos/seed/wall-avatar-3/100/100', '祝站点越办越好 🎉', 3, '', '陕西 西安', '2025-06-06 12:00:00', '2025-06-06 12:00:00', NULL),
  ('7bd02dc1-97b0-546f-a802-ad0991938039', '云端漫步', 'https://picsum.photos/seed/wall-avatar-4/100/100', 'UI 设计好好看，是用的什么主题呀？', 4, '', '四川 成都', '2025-06-02 12:00:00', '2025-06-02 12:00:00', NULL),
  ('7b4536f6-e524-5102-a2f1-0527ce6f8682', '小满', 'https://picsum.photos/seed/wall-avatar-5/100/100', '交换友链吗？我的站是 xxx.com', 0, '', '江苏 南京', '2025-05-29 12:00:00', '2025-05-29 12:00:00', NULL),
  ('4debb680-38ca-590e-9a54-05fae1d98e25', 'Echo', 'https://picsum.photos/seed/wall-avatar-6/100/100', '想起一句诗：人间忽晚，山河已秋。', 1, '', '湖北 武汉', '2025-05-25 12:00:00', '2025-05-25 12:00:00', NULL),
  ('2f46d172-8358-53f2-8838-bc481c05a242', 'Sonder', 'https://picsum.photos/seed/wall-avatar-7/100/100', '加油！坚持写作不容易。', 2, '', '陕西 西安', '2025-05-21 12:00:00', '2025-05-21 12:00:00', NULL),
  ('31d60647-c1a5-5ad2-a941-a0e15a2937e5', '拾光者', 'https://picsum.photos/seed/wall-avatar-8/100/100', '这个留言墙的效果好有意思。', 3, '', '四川 成都', '2025-05-17 12:00:00', '2025-05-17 12:00:00', NULL),
  ('462c8e04-7542-5d89-96c1-77c640f4f351', '青柠', 'https://picsum.photos/seed/wall-avatar-9/100/100', '打卡签到 ✅', 4, '', '江苏 南京', '2025-05-13 12:00:00', '2025-05-13 12:00:00', NULL),
  ('7c8dbf70-d7b5-58b4-86c6-b8fb0db6a2f4', '林深见鹿', 'https://picsum.photos/seed/wall-avatar-10/100/100', '找了很久终于找到这里了。', 0, '', '湖北 武汉', '2025-05-09 12:00:00', '2025-05-09 12:00:00', NULL),
  ('452c6fb4-13dc-5981-bcae-d27fd41b92c9', '一只前端猫', 'https://picsum.photos/seed/wall-avatar-11/100/100', '希望常更新呀～', 1, '', '陕西 西安', '2025-05-05 12:00:00', '2025-05-05 12:00:00', NULL),
  ('d5051244-290a-5a56-b133-2f662464beb4', 'CodeRunner', 'https://picsum.photos/seed/wall-avatar-12/100/100', '页面加载速度很快，赞。', 2, '', '四川 成都', '2025-05-01 12:00:00', '2025-05-01 12:00:00', NULL),
  ('7e859294-6acc-5c81-bd9a-1af91c9fa83a', '晚风', 'https://picsum.photos/seed/wall-avatar-13/100/100', '从掘金过来的，关注了。', 3, '', '江苏 南京', '2025-04-27 12:00:00', '2025-04-27 12:00:00', NULL),
  ('701dd23b-e405-5333-b7dd-345ac5e708b2', '半糖不加冰', 'https://picsum.photos/seed/wall-avatar-14/100/100', '祝一切顺遂。', 4, '', '湖北 武汉', '2025-04-23 12:00:00', '2025-04-23 12:00:00', NULL),
  ('dc4459d4-e933-5081-a694-4ef97d63102c', '夜行者', 'https://picsum.photos/seed/wall-avatar-15/100/100', '第一次来，博客做得很漂亮，收藏了～', 0, '', '陕西 西安', '2025-04-19 12:00:00', '2025-04-19 12:00:00', NULL),
  ('8145433d-6be4-5d40-9381-70bae550ae2f', '云端漫步', 'https://picsum.photos/seed/wall-avatar-16/100/100', '路过留个脚印，欢迎回访！', 1, '', '四川 成都', '2025-04-15 12:00:00', '2025-04-15 12:00:00', NULL),
  ('bdfc098d-345d-5178-a26a-97509a38df70', '小满', 'https://picsum.photos/seed/wall-avatar-17/100/100', '博主的文章质量很高，学到了很多。', 2, '', '江苏 南京', '2025-04-11 12:00:00', '2025-04-11 12:00:00', NULL);

INSERT IGNORE INTO `bs_echo` (`id`, `nickname`, `avatar`, `content`, `article_id`, `article_title`, `tone`, `create_time`, `update_time`, `delete_time`) VALUES
  ('989d97c3-6321-5bac-82b2-e42f01244034', '林深见鹿', 'https://picsum.photos/seed/echo-0/100/100', '写得太清楚了，收藏慢慢看！ 顺便问下源码在哪里能看到？', '3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6', '科技爱好者周刊：第 300 期', 0, '2025-06-20 15:00:00', '2025-06-20 15:00:00', NULL),
  ('4c0c7b80-698c-50f5-a9d3-63352f5bdbd2', '一只前端猫', 'https://picsum.photos/seed/echo-1/100/100', '正好在做类似的东西，感谢分享～', '0c238415-adfe-50bc-b090-618a4b6f197f', '如何优雅地管理前端依赖', 1, '2025-06-19 15:00:00', '2025-06-19 15:00:00', NULL),
  ('b0717cd0-89bf-5399-bfd5-1e28898d185c', 'CodeRunner', 'https://picsum.photos/seed/echo-2/100/100', '这块我之前踩过坑，确实是这样。 顺便问下源码在哪里能看到？', 'aea1690d-f474-55ef-a82b-418db7994dc9', 'Rust 在 WebAssembly 中的实践', 2, '2025-06-18 15:00:00', '2025-06-18 15:00:00', NULL),
  ('403cc89a-a32b-53e6-b142-a0b20c9bcd40', '晚风', 'https://picsum.photos/seed/echo-3/100/100', '图挂了？？可以重新上传一下吗', 'f7798027-5575-59cc-841a-0691abcea977', '一次 React 状态管理的重构思考', 3, '2025-06-17 15:00:00', '2025-06-17 15:00:00', NULL),
  ('2e2414df-4d75-5a5b-a46a-17470ae25663', '半糖不加冰', 'https://picsum.photos/seed/echo-4/100/100', '学到了，谢谢博主。 顺便问下源码在哪里能看到？', 'b83c6d9e-bb42-5b68-944f-15c9683d85d4', '为什么你的 CI 越来越慢', 0, '2025-06-16 15:00:00', '2025-06-16 15:00:00', NULL),
  ('7aea8322-dbe6-56e7-99b0-025bf47c61ce', '夜行者', 'https://picsum.photos/seed/echo-5/100/100', '期待后续的进阶篇。', '4900be3c-6ab8-560e-8d91-bd5fd98375ec', '从零搭建一个设计系统', 1, '2025-06-15 15:00:00', '2025-06-15 15:00:00', NULL),
  ('32212609-5a43-53dd-b4fc-236643fd6236', '云端漫步', 'https://picsum.photos/seed/echo-6/100/100', '代码可以直接跑吗，我这边报了个小错。 顺便问下源码在哪里能看到？', 'c603f7eb-5693-5345-9f59-0032d3b42e58', '分布式系统中的一致性模型', 2, '2025-06-14 15:00:00', '2025-06-14 15:00:00', NULL),
  ('45e54e96-a2be-5e8d-9c4d-4c1b4a04ff6f', '小满', 'https://picsum.photos/seed/echo-7/100/100', '讲得比官方文档还明白。', '58a8b079-40c6-59f8-9d26-c08f110657dd', '写给程序员的效率工具清单', 3, '2025-06-13 15:00:00', '2025-06-13 15:00:00', NULL),
  ('e409645a-fd8d-509a-af91-a319b8a2709c', 'Echo', 'https://picsum.photos/seed/echo-8/100/100', '有个疑问：并发场景下会不会有问题？ 顺便问下源码在哪里能看到？', 'fc61a251-6a87-597e-921c-21e01e1507ed', '前端监控体系搭建指南', 0, '2025-06-12 15:00:00', '2025-06-12 15:00:00', NULL),
  ('42133fd5-c103-5b82-89ba-526c5a828cc0', 'Sonder', 'https://picsum.photos/seed/echo-9/100/100', '已 star，持续关注。', 'cb2ae327-56a3-566b-a789-05d596fa9b5b', '大型项目中的 TypeScript 最佳实践', 1, '2025-06-11 15:00:00', '2025-06-11 15:00:00', NULL),
  ('5db704f6-bda8-5431-8b5a-f24ca77ffce1', '拾光者', 'https://picsum.photos/seed/echo-10/100/100', '第一段就把我困惑点说清楚了，牛。 顺便问下源码在哪里能看到？', 'd7fe3863-c730-5eb1-9d3b-657230085938', 'Vite 6 新特性一览', 2, '2025-06-10 15:00:00', '2025-06-10 15:00:00', NULL),
  ('835c07bc-cea7-5800-a9fa-353ebfd7292c', '青柠', 'https://picsum.photos/seed/echo-11/100/100', '过来复习一遍，又 get 到新东西。', '9eb533cd-d62f-5d4a-a406-41dff5e0bd0d', '如何做好 Code Review', 3, '2025-06-09 15:00:00', '2025-06-09 15:00:00', NULL),
  ('bf5b5142-e9b2-50ba-b7d6-fffbfec98e33', '林深见鹿', 'https://picsum.photos/seed/echo-12/100/100', '写得太清楚了，收藏慢慢看！ 顺便问下源码在哪里能看到？', '1916dd8b-6f16-5692-ab75-10c447be1063', '科技爱好者周刊：第 300 期', 0, '2025-06-08 15:00:00', '2025-06-08 15:00:00', NULL),
  ('0189ee14-4a36-5de8-8172-37ec5b03a146', '一只前端猫', 'https://picsum.photos/seed/echo-13/100/100', '正好在做类似的东西，感谢分享～', '57883e28-75f3-588e-9fae-c3a1eb993f17', '如何优雅地管理前端依赖', 1, '2025-06-07 15:00:00', '2025-06-07 15:00:00', NULL),
  ('95303711-9cb2-58f0-881d-294e5f794b1a', 'CodeRunner', 'https://picsum.photos/seed/echo-14/100/100', '这块我之前踩过坑，确实是这样。 顺便问下源码在哪里能看到？', 'ef74a580-a90c-505b-a550-c1b420e9e5b4', 'Rust 在 WebAssembly 中的实践', 2, '2025-06-06 15:00:00', '2025-06-06 15:00:00', NULL),
  ('3335e9b1-70f7-5dac-b884-2a03501a03bd', '晚风', 'https://picsum.photos/seed/echo-15/100/100', '图挂了？？可以重新上传一下吗', 'ba8f5347-f3d5-5eaa-841b-c489ea1964a2', '一次 React 状态管理的重构思考', 3, '2025-06-05 15:00:00', '2025-06-05 15:00:00', NULL),
  ('e7dc720b-fb5f-5bb1-bacb-13e40f83126f', '半糖不加冰', 'https://picsum.photos/seed/echo-16/100/100', '学到了，谢谢博主。 顺便问下源码在哪里能看到？', '2516482f-d25c-5ee7-ba9e-63593b3e2491', '为什么你的 CI 越来越慢', 0, '2025-06-04 15:00:00', '2025-06-04 15:00:00', NULL),
  ('a6403d63-2bc0-5fdc-ac1c-dd1a75096a7e', '夜行者', 'https://picsum.photos/seed/echo-17/100/100', '期待后续的进阶篇。', '6a606085-72a5-550a-ab9a-377ae1d8bfeb', '从零搭建一个设计系统', 1, '2025-06-03 15:00:00', '2025-06-03 15:00:00', NULL),
  ('872f3d6b-5589-55d4-99de-0e6291a4933f', '云端漫步', 'https://picsum.photos/seed/echo-18/100/100', '代码可以直接跑吗，我这边报了个小错。 顺便问下源码在哪里能看到？', 'a70a8579-cd66-5586-b2dd-a8d27c1c20d2', '分布式系统中的一致性模型', 2, '2025-06-02 15:00:00', '2025-06-02 15:00:00', NULL),
  ('3f644d68-fb4e-54c2-b3c6-f40311854f1e', '小满', 'https://picsum.photos/seed/echo-19/100/100', '讲得比官方文档还明白。', '3c5e5426-590c-5725-b773-b2a0d7f49095', '写给程序员的效率工具清单', 3, '2025-06-01 15:00:00', '2025-06-01 15:00:00', NULL);

INSERT IGNORE INTO `bs_record` (`id`, `content`, `images`, `mood`, `location`, `like_count`, `comment_count`, `create_time`, `update_time`, `delete_time`) VALUES
  ('11653078-59b5-5053-8fc5-5adfe4620c1f', '今天终于把这个 bug 解决了，原来是个类型断言写得不对……', '[]', '😀', '广东 深圳', 0, 0, '2025-06-19 20:00:00', '2025-06-19 20:00:00', NULL),
  ('9fbeb885-baa5-5432-a1bb-061465b96e55', '周末去爬山，山顶的风好大，但风景值得。', '["https://picsum.photos/seed/record-1-0/800/800"]', '🤔', '云南 大理', 11, 1, '2025-06-14 20:00:00', '2025-06-14 20:00:00', NULL),
  ('6e1a7c23-dbc8-5652-ae45-3e0fafab2d53', '新买的键盘到了，手感不错，写代码的欲望都变强了。', '["https://picsum.photos/seed/record-2-0/800/800","https://picsum.photos/seed/record-2-1/800/800"]', '😴', '浙江 杭州', 22, 2, '2025-06-09 20:00:00', '2025-06-09 20:00:00', NULL),
  ('81c5abaf-32ba-504b-90e7-cd1840808b75', '凌晨三点，代码终于跑通了，睡了睡了。', '["https://picsum.photos/seed/record-3-0/800/800","https://picsum.photos/seed/record-3-1/800/800","https://picsum.photos/seed/record-3-2/800/800"]', '🎉', '', 33, 3, '2025-06-04 20:00:00', '2025-06-04 20:00:00', NULL),
  ('5a483d5b-7a2f-5be4-982c-12523a4bb0de', '突然发现，坚持写博客已经第三年了。', '["https://picsum.photos/seed/record-4-0/800/800","https://picsum.photos/seed/record-4-1/800/800","https://picsum.photos/seed/record-4-2/800/800","https://picsum.photos/seed/record-4-3/800/800"]', '☕️', '北京', 44, 0, '2025-05-30 20:00:00', '2025-05-30 20:00:00', NULL),
  ('a8847bfb-a212-56d2-b197-cbee913a7aac', '下班路上看到很好看的晚霞，随手拍了几张。', '["https://picsum.photos/seed/record-5-0/800/800","https://picsum.photos/seed/record-5-1/800/800","https://picsum.photos/seed/record-5-2/800/800","https://picsum.photos/seed/record-5-3/800/800","https://picsum.photos/seed/record-5-4/800/800","https://picsum.photos/seed/record-5-5/800/800","https://picsum.photos/seed/record-5-6/800/800","https://picsum.photos/seed/record-5-7/800/800","https://picsum.photos/seed/record-5-8/800/800"]', '🌧', '西藏 拉萨', 55, 1, '2025-05-25 20:00:00', '2025-05-25 20:00:00', NULL),
  ('f6a28b81-f33e-516a-8c0e-bcd2ee786fe1', '今天给自己放了个假，什么都不做的一天。', '[]', '😀', '广东 深圳', 6, 2, '2025-05-20 20:00:00', '2025-05-20 20:00:00', NULL),
  ('b4975d5a-e622-5f30-b2b9-9567ae8c3a6a', '重构了一天的老代码，心情复杂。', '["https://picsum.photos/seed/record-7-0/800/800"]', '🤔', '云南 大理', 17, 3, '2025-05-15 20:00:00', '2025-05-15 20:00:00', NULL),
  ('e6fcfa2b-a57e-55a4-891d-289478a626f4', '咖啡续命中，今天要上线。', '["https://picsum.photos/seed/record-8-0/800/800","https://picsum.photos/seed/record-8-1/800/800"]', '😴', '浙江 杭州', 28, 0, '2025-05-10 20:00:00', '2025-05-10 20:00:00', NULL),
  ('3e3dc595-c360-59b2-b1c5-a911de5e1518', '发现一个好的开源库，记录一下。', '["https://picsum.photos/seed/record-9-0/800/800","https://picsum.photos/seed/record-9-1/800/800","https://picsum.photos/seed/record-9-2/800/800"]', '🎉', '', 39, 1, '2025-05-05 20:00:00', '2025-05-05 20:00:00', NULL),
  ('08d1070b-647a-5807-b475-caff36a88f2d', '下雨了，适合待在屋里看书。', '["https://picsum.photos/seed/record-10-0/800/800","https://picsum.photos/seed/record-10-1/800/800","https://picsum.photos/seed/record-10-2/800/800","https://picsum.photos/seed/record-10-3/800/800"]', '☕️', '北京', 50, 2, '2025-04-30 20:00:00', '2025-04-30 20:00:00', NULL),
  ('e4e97cfe-3048-5b11-91ef-1651e9514970', '断更一天，明天补上。', '["https://picsum.photos/seed/record-11-0/800/800","https://picsum.photos/seed/record-11-1/800/800","https://picsum.photos/seed/record-11-2/800/800","https://picsum.photos/seed/record-11-3/800/800","https://picsum.photos/seed/record-11-4/800/800","https://picsum.photos/seed/record-11-5/800/800","https://picsum.photos/seed/record-11-6/800/800","https://picsum.photos/seed/record-11-7/800/800","https://picsum.photos/seed/record-11-8/800/800"]', '🌧', '西藏 拉萨', 1, 3, '2025-04-25 20:00:00', '2025-04-25 20:00:00', NULL),
  ('c19753f5-e131-5a1d-b552-2cce0a1338e2', '今天终于把这个 bug 解决了，原来是个类型断言写得不对……', '[]', '😀', '广东 深圳', 12, 0, '2025-04-20 20:00:00', '2025-04-20 20:00:00', NULL),
  ('95e8a10a-9a3d-50b9-9fb6-9881709ff4c7', '周末去爬山，山顶的风好大，但风景值得。', '["https://picsum.photos/seed/record-13-0/800/800"]', '🤔', '云南 大理', 23, 1, '2025-04-15 20:00:00', '2025-04-15 20:00:00', NULL);

INSERT IGNORE INTO `bs_record_comment` (`id`, `record_id`, `nickname`, `avatar`, `content`, `create_time`, `delete_time`) VALUES
  ('9434c7e7-cd8f-51d2-810f-1e44afa24255', '9fbeb885-baa5-5432-a1bb-061465b96e55', '一只前端猫', 'https://picsum.photos/seed/r-avatar-1-0/80/80', '同感！', '2025-06-14 20:00:00', NULL),
  ('64bfc916-fea1-59f3-b1a3-145052ea8828', '6e1a7c23-dbc8-5652-ae45-3e0fafab2d53', 'CodeRunner', 'https://picsum.photos/seed/r-avatar-2-0/80/80', '同感！', '2025-06-09 20:00:00', NULL),
  ('585c6761-a5d3-5e34-a056-f0c9e16f072e', '6e1a7c23-dbc8-5652-ae45-3e0fafab2d53', '晚风', 'https://picsum.photos/seed/r-avatar-2-1/80/80', '太厉害了', '2025-06-09 20:00:00', NULL),
  ('3e5ff8e9-13a1-516d-99ef-0d6ca2b3f61f', '81c5abaf-32ba-504b-90e7-cd1840808b75', '晚风', 'https://picsum.photos/seed/r-avatar-3-0/80/80', '同感！', '2025-06-04 20:00:00', NULL),
  ('2720b6f5-1717-549e-bee5-1a252ca296b1', '81c5abaf-32ba-504b-90e7-cd1840808b75', '半糖不加冰', 'https://picsum.photos/seed/r-avatar-3-1/80/80', '太厉害了', '2025-06-04 20:00:00', NULL),
  ('50c17ddf-3072-59b5-be1e-76a9bbb0a371', '81c5abaf-32ba-504b-90e7-cd1840808b75', '夜行者', 'https://picsum.photos/seed/r-avatar-3-2/80/80', '羡慕', '2025-06-04 20:00:00', NULL),
  ('d77e4445-67ec-599a-862d-c34154ed1265', 'a8847bfb-a212-56d2-b197-cbee913a7aac', '夜行者', 'https://picsum.photos/seed/r-avatar-5-0/80/80', '同感！', '2025-05-25 20:00:00', NULL),
  ('e5486006-b9ce-544f-978e-7ee56081e379', 'f6a28b81-f33e-516a-8c0e-bcd2ee786fe1', '云端漫步', 'https://picsum.photos/seed/r-avatar-6-0/80/80', '同感！', '2025-05-20 20:00:00', NULL),
  ('3f201ae0-0f1b-5e8e-857f-956f7bd001c5', 'f6a28b81-f33e-516a-8c0e-bcd2ee786fe1', '小满', 'https://picsum.photos/seed/r-avatar-6-1/80/80', '太厉害了', '2025-05-20 20:00:00', NULL),
  ('1c57670a-cfb1-5952-a81d-be312e52f13f', 'b4975d5a-e622-5f30-b2b9-9567ae8c3a6a', '小满', 'https://picsum.photos/seed/r-avatar-7-0/80/80', '同感！', '2025-05-15 20:00:00', NULL),
  ('38201523-2a8a-52ee-8dfc-34bb2e4e3978', 'b4975d5a-e622-5f30-b2b9-9567ae8c3a6a', 'Echo', 'https://picsum.photos/seed/r-avatar-7-1/80/80', '太厉害了', '2025-05-15 20:00:00', NULL),
  ('43a1b451-5c91-5628-a5f3-84c86498c2bc', 'b4975d5a-e622-5f30-b2b9-9567ae8c3a6a', 'Sonder', 'https://picsum.photos/seed/r-avatar-7-2/80/80', '羡慕', '2025-05-15 20:00:00', NULL),
  ('ee1b8a6d-f61f-52e5-89cb-3d6ad26a9c62', '3e3dc595-c360-59b2-b1c5-a911de5e1518', 'Sonder', 'https://picsum.photos/seed/r-avatar-9-0/80/80', '同感！', '2025-05-05 20:00:00', NULL),
  ('a3b84bae-7cbd-56ba-ae70-454e3849528d', '08d1070b-647a-5807-b475-caff36a88f2d', '拾光者', 'https://picsum.photos/seed/r-avatar-10-0/80/80', '同感！', '2025-04-30 20:00:00', NULL),
  ('7d1b57fc-dd6c-57ca-8416-6665d9fe3d67', '08d1070b-647a-5807-b475-caff36a88f2d', '青柠', 'https://picsum.photos/seed/r-avatar-10-1/80/80', '太厉害了', '2025-04-30 20:00:00', NULL),
  ('8780be6e-8f24-5b97-b6e9-eece36114e56', 'e4e97cfe-3048-5b11-91ef-1651e9514970', '青柠', 'https://picsum.photos/seed/r-avatar-11-0/80/80', '同感！', '2025-04-25 20:00:00', NULL),
  ('116022f7-acfa-5cc0-9b21-7c447db16de6', 'e4e97cfe-3048-5b11-91ef-1651e9514970', '林深见鹿', 'https://picsum.photos/seed/r-avatar-11-1/80/80', '太厉害了', '2025-04-25 20:00:00', NULL),
  ('a2684286-049d-5d96-b7eb-d5ff25927b30', 'e4e97cfe-3048-5b11-91ef-1651e9514970', '一只前端猫', 'https://picsum.photos/seed/r-avatar-11-2/80/80', '羡慕', '2025-04-25 20:00:00', NULL),
  ('66b25d13-b03b-51a9-8498-c4547da57471', '95e8a10a-9a3d-50b9-9fb6-9881709ff4c7', '一只前端猫', 'https://picsum.photos/seed/r-avatar-13-0/80/80', '同感！', '2025-04-15 20:00:00', NULL);

INSERT IGNORE INTO `bs_album` (`id`, `name`, `cover`, `description`, `photo_count`, `sort`, `create_time`, `update_time`, `delete_time`) VALUES
  ('01ef1dae-7650-5514-af8f-809985d0357f', '山川湖海', 'https://picsum.photos/seed/album-1/800/600', '走过的山与水', 9, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('bcb2e4c1-db65-56e5-b85a-187cefaaf706', '城市夜景', 'https://picsum.photos/seed/album-2/800/600', '灯火里的城市', 12, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('78faae9d-c0a9-5a04-8cb9-77278c9a5372', '日常碎片', 'https://picsum.photos/seed/album-3/800/600', '生活里的随手拍', 16, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('0701be98-cd68-53d2-a475-7705581230af', '美食日记', 'https://picsum.photos/seed/album-4/800/600', '一个人也要好好吃饭', 8, 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('b48d615d-d3c5-5b45-b57c-056fba4f2431', '书与咖啡', 'https://picsum.photos/seed/album-5/800/600', '安静的午后', 6, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('c1443e6d-131a-569f-9192-eaa6d753a0d8', '沿途风景', 'https://picsum.photos/seed/album-6/800/600', '旅行途中', 20, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_photo` (`id`, `album_id`, `url`, `title`, `description`, `width`, `height`, `sort`, `create_time`, `delete_time`) VALUES
  ('e13bcd02-5ce7-5099-9353-78c6f9c0f5d2', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('076b0e43-0f5c-56e2-8fa5-a530191f1219', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('bc4d6610-0517-5bb1-9e1b-f8523b0c9a2d', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('d5d6979a-729d-51a2-888b-1e6adfd69794', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('b39c91e0-aab2-5207-b4d9-0cd97d42ca9b', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('1cf356ff-24d9-5a8b-bb3c-ef946d525403', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('650e35a1-1d8c-5029-9bb0-35434fcbf5fd', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  ('dd133730-85ff-580c-9390-c39e43d08809', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  ('ed0844d6-1401-56f0-9e82-75e860f4b1f2', '01ef1dae-7650-5514-af8f-809985d0357f', 'https://picsum.photos/seed/photo-1-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  ('3df6349b-f133-55b3-8973-a3d6a9770dcf', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('7925478e-7723-5a89-9e46-abeae3e38a73', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('f6e064ca-87d6-5f1e-93aa-7724616db664', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('5f2cde0e-7c1c-5b82-9e76-e60a936d7607', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('8f8c5a7c-fdd7-5da2-998e-ec149db2077c', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('dfd04f0f-3874-5210-bf43-ca22adbc4933', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('7d3a9962-821b-535a-ad35-2d2dc66104e0', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  ('aa8d0980-f26e-553c-a77a-3beeeeaf3a7e', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  ('b518e664-18ed-5db6-9413-a5dae502f768', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  ('39e9b3dd-3a2f-5b8b-8917-cf7be77bb631', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  ('5042add6-9e36-5b9e-8154-6ac36b6ba904', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  ('c9ad301b-a25a-5cff-be43-3b0b62fef12b', 'bcb2e4c1-db65-56e5-b85a-187cefaaf706', 'https://picsum.photos/seed/photo-2-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  ('ddc4c658-7f50-5d4e-9d14-b02f47348dde', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('a9d9561e-65bc-5461-a7d8-d3a8eed537b8', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('f0a1f25b-4585-52ef-bda9-2acbabdd2cfa', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('b27e56ca-57bb-50d3-9b86-dd4c445cc074', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('0d525008-7bab-5688-aa84-9d78fa2939cc', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('bb4ef1ac-d002-51b5-9580-2e08b4d32881', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('6e0cd352-3c9d-5ea3-9ec0-31fe32108b5a', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  ('c070c122-1733-5305-b7cf-b7b46402e31c', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  ('7580e421-e6fb-5b1e-9742-0f354421ed00', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  ('16bdff08-9686-500c-ad2a-16d0138ce9be', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  ('6ffa0e26-d692-5b23-8ba3-2d2725a80eab', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  ('00a1eb75-c252-5feb-a6b1-acaf0566fc7a', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  ('9f5ec0bc-25b1-5ca6-91ce-2cf441d4e3fc', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-13/800/600', '照片 13', '', 800, 600, 13, '2026-11-29 12:00:00', NULL),
  ('b6a8dac9-39c8-5aff-87fe-907ab90c4219', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-14/800/600', '照片 14', '', 800, 600, 14, '2026-11-29 12:00:00', NULL),
  ('b53500a7-f589-57d3-a8e0-3abb58f92084', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-15/800/600', '照片 15', '', 800, 600, 15, '2026-11-29 12:00:00', NULL),
  ('eee56c7e-bed2-5cbf-8ee4-b079ed117405', '78faae9d-c0a9-5a04-8cb9-77278c9a5372', 'https://picsum.photos/seed/photo-3-16/800/600', '照片 16', '', 800, 600, 16, '2026-11-29 12:00:00', NULL),
  ('36484482-3835-5912-ad7b-d5cc9c287ce3', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('12e62d1f-c26f-50c6-9616-1b7d220e25f3', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('4881c7e6-0793-5ecf-ae1e-636f5c0a2344', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('d9a033e3-68e9-59ae-9dd6-d53113761750', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('da862b10-f6f8-5381-975e-cd5c7d170657', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('58962ba3-6f01-5b1d-a964-1f07dd4d4f5e', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('be9c64ea-6753-5534-9704-126330932db3', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  ('44d0fd4b-08e0-5b99-9a2a-b9b72b4ac7ab', '0701be98-cd68-53d2-a475-7705581230af', 'https://picsum.photos/seed/photo-4-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  ('9b6028a0-205a-5564-9e0d-f3fe7b651e38', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('7d044ef8-f8a7-58af-83a8-444531aa56bd', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('7875cdc7-d880-5393-a485-0a5f567d01a8', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('0114a3e5-f625-5790-88fd-67e1d9ab53b3', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('58afc8e1-c791-576e-bb75-60d066751d49', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('6f68fe0d-a751-5caf-8767-f3d49d3d9010', 'b48d615d-d3c5-5b45-b57c-056fba4f2431', 'https://picsum.photos/seed/photo-5-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('7cd45b3e-58af-5064-93da-b134606c2c73', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-1/800/600', '照片 1', '', 800, 600, 1, '2026-11-29 12:00:00', NULL),
  ('9fed24b2-5fc9-5b05-b0a1-b153f10b61f6', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-2/800/600', '照片 2', '', 800, 600, 2, '2026-11-29 12:00:00', NULL),
  ('46df28bc-e215-5b41-b2b5-d0b617e5b95d', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-3/800/600', '照片 3', '', 800, 600, 3, '2026-11-29 12:00:00', NULL),
  ('5488c074-345f-51da-89bb-5bb8f3d418ac', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-4/800/600', '照片 4', '', 800, 600, 4, '2026-11-29 12:00:00', NULL),
  ('0d53c752-4030-5fea-ac21-1cd4792b5059', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-5/800/600', '照片 5', '', 800, 600, 5, '2026-11-29 12:00:00', NULL),
  ('09a978af-ccf9-527c-9281-bea99e06e526', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-6/800/600', '照片 6', '', 800, 600, 6, '2026-11-29 12:00:00', NULL),
  ('edaa3327-d4c2-572b-ae78-2ae611984557', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-7/800/600', '照片 7', '', 800, 600, 7, '2026-11-29 12:00:00', NULL),
  ('f98d602b-feb6-5632-ad8e-afa086ff40a7', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-8/800/600', '照片 8', '', 800, 600, 8, '2026-11-29 12:00:00', NULL),
  ('915a545a-5c2d-5669-ab61-2aedb32590a8', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-9/800/600', '照片 9', '', 800, 600, 9, '2026-11-29 12:00:00', NULL),
  ('27237de7-7de3-5d55-9130-99625a9adcfb', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-10/800/600', '照片 10', '', 800, 600, 10, '2026-11-29 12:00:00', NULL),
  ('728e9fb4-a452-5ce5-8084-52c04d745c2b', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-11/800/600', '照片 11', '', 800, 600, 11, '2026-11-29 12:00:00', NULL),
  ('4c2f10f6-af4f-5b7d-98fa-a622e4a84a5e', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-12/800/600', '照片 12', '', 800, 600, 12, '2026-11-29 12:00:00', NULL),
  ('7e698564-914b-58fa-b3ea-59e392a762d6', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-13/800/600', '照片 13', '', 800, 600, 13, '2026-11-29 12:00:00', NULL),
  ('cd0fdc22-b60e-5005-8c8b-11689a7ebf9c', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-14/800/600', '照片 14', '', 800, 600, 14, '2026-11-29 12:00:00', NULL),
  ('f8c3afd5-2c0c-5a57-8fb4-b69c36693727', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-15/800/600', '照片 15', '', 800, 600, 15, '2026-11-29 12:00:00', NULL),
  ('dfa5d41c-bcbe-576e-afe9-dcd0cafaf391', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-16/800/600', '照片 16', '', 800, 600, 16, '2026-11-29 12:00:00', NULL),
  ('f7e51c86-f50d-5153-9d59-44e6d387e587', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-17/800/600', '照片 17', '', 800, 600, 17, '2026-11-29 12:00:00', NULL),
  ('58c166da-62b7-5b58-83f1-d3fe0f15ee4e', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-18/800/600', '照片 18', '', 800, 600, 18, '2026-11-29 12:00:00', NULL),
  ('ea5fc6f0-c144-588f-9f3e-e1a302ab20c4', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-19/800/600', '照片 19', '', 800, 600, 19, '2026-11-29 12:00:00', NULL),
  ('66f38c2d-122e-51c1-9429-de5b8f5dc845', 'c1443e6d-131a-569f-9192-eaa6d753a0d8', 'https://picsum.photos/seed/photo-6-20/800/600', '照片 20', '', 800, 600, 20, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_link` (`id`, `name`, `url`, `avatar`, `description`, `email`, `sort`, `status`, `create_time`, `update_time`, `delete_time`) VALUES
  ('fc82a036-9021-515d-ab94-d1f7438fdb44', 'BitSpark 官方', 'https://bitspark.dev', 'https://picsum.photos/seed/fx-1/200/200', '一个热爱技术的开发者', 'friend1@example.com', 1, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('fed3bd98-ee35-5e92-8f66-e2346a221383', '南屿博客', 'https://example.com', 'https://picsum.photos/seed/fx-2/200/200', '记录技术与生活', 'friend2@example.com', 2, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('7ef1bbfd-216b-5895-b7a2-6c82bcfa54db', '青柠的小站', 'https://example.com', 'https://picsum.photos/seed/fx-3/200/200', '前端 / 设计 / 咖啡', 'friend3@example.com', 3, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('08981cc3-e428-56a0-bd4a-4b6c1f5a0c67', '拾光笔记', 'https://example.com', 'https://picsum.photos/seed/fx-4/200/200', '把时间捡起来', 'friend4@example.com', 4, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('22a02e22-8702-543b-af18-e376742b7630', 'Sonder', 'https://example.com', 'https://picsum.photos/seed/fx-5/200/200', '独立开发者', 'friend5@example.com', 5, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('0dbf4cb1-c8b4-577a-90c6-448a940d1c75', '晚风轻语', 'https://example.com', 'https://picsum.photos/seed/fx-6/200/200', '随笔与摄影', 'friend6@example.com', 6, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('c32a44a9-d345-5ba2-89ff-240a7868a4b4', 'CodeRunner', 'https://example.com', 'https://picsum.photos/seed/fx-7/200/200', '全栈成长记', 'friend7@example.com', 7, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('d3d9ce8a-56e2-5456-a87e-00d007eaa256', '夜行者日志', 'https://example.com', 'https://picsum.photos/seed/fx-8/200/200', '深夜写代码的人', 'friend8@example.com', 8, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('35d78d98-d1d6-5fca-b3a1-993fad717628', '云端漫步', 'https://example.com', 'https://picsum.photos/seed/fx-9/200/200', '云原生 / DevOps', 'friend9@example.com', 9, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('f52268b3-286a-514f-8015-f72e96729beb', '小满未满', 'https://example.com', 'https://picsum.photos/seed/fx-10/200/200', '刚刚好的人生', 'friend10@example.com', 10, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('d30d1712-b442-5418-8dd7-5440c6d36fbc', '半糖', 'https://example.com', 'https://picsum.photos/seed/fx-11/200/200', '设计美学', 'friend11@example.com', 11, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('348a1f5f-1498-5632-afe2-0a840ee0fb51', '林深见鹿', 'https://example.com', 'https://picsum.photos/seed/fx-12/200/200', '前端 / 摄影', 'friend12@example.com', 12, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_sponsor_tier` (`id`, `name`, `price`, `amount`, `color`, `icon`, `desc`, `rights`, `is_hot`, `sort`, `create_time`, `update_time`, `delete_time`) VALUES
  ('51a7d71e-5c50-51b5-b05c-c8038f9f8346', '一杯奶茶', '¥ 9.9', 9.9, '#e63946', 'mug-hot', '请我喝杯奶茶吧', '["感谢名单展示","专属徽章"]', 0, 1, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('b6054792-6825-5a80-a748-53bc2aa38e37', '一顿午饭', '¥ 29.9', 29.9, '#33a474', 'utensils', '让我吃饱继续写', '["感谢名单展示","专属徽章","文章末尾署名"]', 0, 2, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('376dea81-4bc7-59b3-aff7-de1d726d7fc6', '一本书', '¥ 59', 59, '#88619a', 'book', '知识就是力量', '["感谢名单展示","专属徽章","文章末尾署名"]', 0, 3, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('0eb2cd41-6829-53d7-8f18-3f1965fe779e', '一杯好咖啡', '¥ 99', 99, '#e4ae3a', 'coffee', '灵感来源', '["感谢名单展示","专属徽章","文章末尾署名","优先答疑"]', 1, 4, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('99ed4de0-e316-5209-91a9-f9ce36fb0423', '一顿大餐', '¥ 199', 199, '#f25e62', 'drumstick-bite', '豪华版支持', '["全部权益","首页特别鸣谢"]', 0, 5, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('f5931d64-730e-5585-9167-3d4db59a68cb', '月度赞助', '¥ 399', 399, '#4298b4', 'heart', '成为长期伙伴', '["全部权益","首页特别鸣谢","友链优先展示"]', 0, 6, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('c91a5f99-f468-5fbb-881c-32e363daa370', '定制赞助', '任意金额', 999, '#f59e0b', 'crown', '随心支持', '["全部权益","深度交流"]', 0, 7, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_sponsor_record` (`id`, `name`, `avatar`, `amount`, `tier`, `time`, `message`, `create_time`, `delete_time`) VALUES
  ('5faaad06-2ea3-5a6b-8eb7-ca9bb768c1fb', '林深见鹿', 'https://picsum.photos/seed/sp-1/100/100', 99, '一杯好咖啡', '2025-06-12', '继续加油！', '2026-11-29 12:00:00', NULL),
  ('aac0aac8-ddfc-5c66-94a5-5f514ae2939d', 'CodeRunner', 'https://picsum.photos/seed/sp-2/100/100', 29.9, '一顿午饭', '2025-06-08', '文章很有帮助', '2026-11-29 12:00:00', NULL),
  ('6f7786ad-bcc6-560b-bb89-ebecf0dcc615', '晚风', 'https://picsum.photos/seed/sp-3/100/100', 199, '一顿大餐', '2025-05-30', '', '2026-11-29 12:00:00', NULL),
  ('f78ea175-bbc7-5708-93fb-a996587d6aa4', '匿名用户', 'https://picsum.photos/seed/sp-4/100/100', 9.9, '一杯奶茶', '2025-05-22', '支持！', '2026-11-29 12:00:00', NULL),
  ('40064837-654f-58fc-85d7-ac9d5a8911a9', 'Sonder', 'https://picsum.photos/seed/sp-5/100/100', 59, '一本书', '2025-05-14', '感谢分享', '2026-11-29 12:00:00', NULL),
  ('9cd65da1-9bd7-58da-9d89-36693bc1dc3e', '青柠的小站', 'https://picsum.photos/seed/sp-6/100/100', 399, '月度赞助', '2025-05-01', '长期支持', '2026-11-29 12:00:00', NULL),
  ('dd757747-e227-5b51-bad8-24671177e6b0', '夜行者', 'https://picsum.photos/seed/sp-7/100/100', 99, '一杯好咖啡', '2025-04-25', '', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_brand_partner` (`id`, `name`, `logo`, `url`, `sort`, `create_time`, `delete_time`) VALUES
  ('83a2755b-01f2-571d-99f1-20cc324a6f6d', 'NovaMind', '/images/sponsors/novamind.svg', '#', 1, '2026-11-29 12:00:00', NULL),
  ('cd5add71-e23b-50e6-b8dd-074c874bf47e', 'Prompt Harbor', '/images/sponsors/prompt-harbor.svg', '#', 2, '2026-11-29 12:00:00', NULL),
  ('b5c85220-de14-5d52-a54a-ee469dcfe0a6', 'Xingyu Cloud', '/images/sponsors/xingyu-cloud.svg', '#', 3, '2026-11-29 12:00:00', NULL),
  ('fa6532dc-d9db-56d8-9e44-8d53d73541ef', 'Beian Data', '/images/sponsors/beian-data.svg', '#', 4, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_footprint` (`id`, `title`, `description`, `address`, `longitude`, `latitude`, `cover`, `images`, `create_time`, `update_time`, `delete_time`) VALUES
  ('2c0b572a-6fb6-5b6b-a347-5cb37f5bdee4', '洱海边的日落', '在双廊住了一周，每天看海发呆。', '云南 大理', 100.267, 25.606, 'https://picsum.photos/seed/fp-1/900/600', '["https://picsum.photos/seed/fp-1-a/900/600"]', '2025-04-18', '2026-11-29 12:00:00', NULL),
  ('b1e985ab-f26e-5591-822e-2812ab091305', '外滩夜色', '人很多，但霓虹确实震撼。', '上海 黄浦', 121.49, 31.239, 'https://picsum.photos/seed/fp-2/900/600', '["https://picsum.photos/seed/fp-2-a/900/600"]', '2025-03-09', '2026-11-29 12:00:00', NULL),
  ('8a574978-1cd4-5f6b-9e46-ac0da57a42de', '西湖春行', '断桥残雪没看到，倒是人山人海。', '浙江 杭州', 120.155, 30.248, 'https://picsum.photos/seed/fp-3/900/600', '["https://picsum.photos/seed/fp-3-a/900/600"]', '2025-03-24', '2026-11-29 12:00:00', NULL),
  ('047f9b3e-29b1-51e5-8092-4ec36e61b743', '布达拉宫前的清晨', '高原的日出比想象中更亮。', '西藏 拉萨', 91.117, 29.657, 'https://picsum.photos/seed/fp-4/900/600', '["https://picsum.photos/seed/fp-4-a/900/600"]', '2024-10-02', '2026-11-29 12:00:00', NULL),
  ('c5fc15eb-974b-518f-96e3-18fe8d839e3c', '洪崖洞的魔幻夜景', '导航在这里彻底失灵。', '重庆 渝中', 106.579, 29.562, 'https://picsum.photos/seed/fp-5/900/600', '["https://picsum.photos/seed/fp-5-a/900/600"]', '2024-09-14', '2026-11-29 12:00:00', NULL),
  ('d4a5de61-4d21-5ae2-9e6b-14dd97a79c04', '鼓浪屿的慢时光', '海风、老别墅，还有猫。', '福建 厦门', 118.067, 24.447, 'https://picsum.photos/seed/fp-6/900/600', '["https://picsum.photos/seed/fp-6-a/900/600"]', '2024-07-21', '2026-11-29 12:00:00', NULL),
  ('89553ff2-570c-5a5c-a6f2-f0be713f2129', '雪后的故宫', '红墙白雪，人少的时候最好看。', '北京 东城', 116.397, 39.918, 'https://picsum.photos/seed/fp-7/900/600', '["https://picsum.photos/seed/fp-7-a/900/600"]', '2024-01-07', '2026-11-29 12:00:00', NULL),
  ('0e0ecba0-9302-5acc-9ee0-d6caa47256ab', '海边的小城', '凌晨四点的海，只有浪声。', '山东 青岛', 120.383, 36.067, 'https://picsum.photos/seed/fp-8/900/600', '["https://picsum.photos/seed/fp-8-a/900/600"]', '2023-08-15', '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_milestone` (`id`, `title`, `date`, `description`, `tag`, `icon`, `color`, `images`, `sort`, `create_time`, `delete_time`) VALUES
  ('dfce698c-d558-5bc3-92cb-c65af060499f', '写下第一行代码', '2018-09-01', '大学第一门编程课，用 C 语言打印了一句 Hello World。', '起点', 'flag', '#e63946', '[]', 1, '2026-11-29 12:00:00', NULL),
  ('344508ff-d357-59b7-ba91-e353462841ae', '第一次做个人网站', '2019-05-20', '用 HTML + CSS 手写了一个静态简历页，虽然很丑但很开心。', '成长', 'laptop-code', '#33a474', '[]', 2, '2026-11-29 12:00:00', NULL),
  ('4b435446-23de-58c0-b71d-b00e00274c22', '拿到第一个实习 offer', '2020-07-15', '正式踏入职场，开始接触真实的项目协作流程。', '职场', 'briefcase', '#e4ae3a', '[]', 3, '2026-11-29 12:00:00', NULL),
  ('4e2e69c9-cf24-5d12-ad54-2c7bb4f159f8', '开源第一个项目', '2021-03-08', '把自用的工具库开源到 GitHub，收获了第一批 star。', '开源', 'code-branch', '#88619a', '[]', 4, '2026-11-29 12:00:00', NULL),
  ('686f5722-daa1-5cef-a432-b8db3eeaf4c0', '博客上线', '2021-06-18', '搭建了自己的博客，开始坚持写作。', '写作', 'pen-fancy', '#f25e62', '[]', 5, '2026-11-29 12:00:00', NULL),
  ('c0d608c8-2b1a-5f7a-9d9a-24028a304fc3', '第一篇文章被推荐', '2021-11-02', '一篇关于性能优化的文章上了技术社区首页。', '写作', 'fire', '#f59e0b', '[]', 6, '2026-11-29 12:00:00', NULL),
  ('a2d528c6-687e-52cb-a5b9-3ea3c8ba29a1', '晋升为高级工程师', '2022-09-30', '从执行者变成了能独立带项目的角色。', '职场', 'arrow-up', '#4298b4', '[]', 7, '2026-11-29 12:00:00', NULL),
  ('1d93f372-dd61-519f-aad2-c681ed1076b6', '博客改版为 BitSpark', '2023-04-12', '重构了整个前台，采用了全新的设计语言。', '里程碑', 'rocket', '#e63946', '[]', 8, '2026-11-29 12:00:00', NULL),
  ('b016b74b-cc07-5baf-91b4-db525e6064ac', '开始写技术专栏', '2024-01-20', '系统性地输出 Vue3 源码解析系列。', '写作', 'book-open', '#88619a', '[]', 9, '2026-11-29 12:00:00', NULL),
  ('196e70e1-e746-5996-9b7c-6cf7ffd3c382', '累计 500 篇原创', '2025-05-06', '从量变到质变，写作已经成为习惯。', '里程碑', 'trophy', '#f25e62', '[]', 10, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_equipment` (`id`, `name`, `description`, `price`, `cover`, `color`, `category`, `buy_time`, `sort`, `create_time`, `delete_time`) VALUES
  ('c2f78210-c550-520e-a3f7-7ad6a6efa6ba', 'MacBook Pro 14 M3 Pro', '主力开发机，编译飞快', 16999, 'https://picsum.photos/seed/eq-1/600/400', '#4b5563', '电脑', '2024-03-15', 1, '2026-11-29 12:00:00', NULL),
  ('253f1d3c-e1ce-5522-ab7e-80e1742367b8', 'HHKB Professional HYBRID', '静电容键盘，手感上瘾', 2280, 'https://picsum.photos/seed/eq-2/600/400', '#e5e7eb', '外设', '2023-11-02', 2, '2026-11-29 12:00:00', NULL),
  ('ff24b35b-a7f7-5477-8817-367b81bbbc49', 'Logitech MX Master 3S', '无线鼠标，多设备切换方便', 699, 'https://picsum.photos/seed/eq-3/600/400', '#374151', '外设', '2023-09-18', 3, '2026-11-29 12:00:00', NULL),
  ('7179e4b1-2bc5-50ed-93fa-109cbe065b8f', 'Dell U2723QE 4K 显示器', '27 寸 4K，颜色准', 3499, 'https://picsum.photos/seed/eq-4/600/400', '#1f2937', '显示', '2023-06-05', 4, '2026-11-29 12:00:00', NULL),
  ('c8bffd12-d2e1-551e-b69f-33f8832c62f9', 'Sony WH-1000XM5', '降噪神器，专注利器', 2399, 'https://picsum.photos/seed/eq-5/600/400', '#111827', '音频', '2023-02-11', 5, '2026-11-29 12:00:00', NULL),
  ('f98f3dcc-0a44-5fb1-8ef8-5fb018a5700d', 'iPad Air 5', '看文档、做笔记', 4399, 'https://picsum.photos/seed/eq-6/600/400', '#60a5fa', '平板', '2022-12-20', 6, '2026-11-29 12:00:00', NULL),
  ('dbd33af1-ab09-54a6-8932-319230387050', 'Herman Miller 椅子', '久坐不累的投资', 8900, 'https://picsum.photos/seed/eq-7/600/400', '#6b7280', '家具', '2022-08-08', 7, '2026-11-29 12:00:00', NULL),
  ('2b67456a-169f-5f4f-9f2e-84cbfb944d39', 'BenQ ScreenBar', '屏幕挂灯，夜间护眼', 899, 'https://picsum.photos/seed/eq-8/600/400', '#f59e0b', '照明', '2022-05-19', 8, '2026-11-29 12:00:00', NULL);

INSERT IGNORE INTO `bs_rss` (`id`, `title`, `link`, `author`, `avatar`, `cover`, `description`, `source`, `create_time`, `delete_time`) VALUES
  ('fc34a8f4-b56a-51f6-90e3-a1c72ed709f6', '科技爱好者周刊：第 300 期', 'https://example.com/post/1', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-0/100/100', 'https://picsum.photos/seed/rss-cover-0/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-06-19 08:00:00', NULL),
  ('8c446fcc-755b-5fea-b8ac-3da7a8a71986', '如何优雅地管理前端依赖', 'https://example.com/post/2', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-1/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-06-17 08:00:00', NULL),
  ('183da582-9e53-574e-8c63-f416bb6e5ad0', 'Rust 在 WebAssembly 中的实践', 'https://example.com/post/3', 'V2EX', 'https://picsum.photos/seed/rss-2/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-06-15 08:00:00', NULL),
  ('c20def4c-b992-5793-af39-2abcf71616ce', '一次 React 状态管理的重构思考', 'https://example.com/post/4', '掘金前端', 'https://picsum.photos/seed/rss-3/100/100', 'https://picsum.photos/seed/rss-cover-3/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-06-13 08:00:00', NULL),
  ('840d8567-a1ec-5108-983d-50adf1d73b70', '为什么你的 CI 越来越慢', 'https://example.com/post/5', 'InfoQ 中文', 'https://picsum.photos/seed/rss-4/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-06-11 08:00:00', NULL),
  ('6f857210-b2b9-55b4-a063-e33dd2714796', '从零搭建一个设计系统', 'https://example.com/post/6', '少数派', 'https://picsum.photos/seed/rss-5/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-06-09 08:00:00', NULL),
  ('6e8997a4-1014-50e4-a04c-b76d80c7ebf8', '分布式系统中的一致性模型', 'https://example.com/post/7', '奇舞周刊', 'https://picsum.photos/seed/rss-6/100/100', 'https://picsum.photos/seed/rss-cover-6/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-06-07 08:00:00', NULL),
  ('67c44a11-a33e-5687-9c23-41be4ac8a228', '写给程序员的效率工具清单', 'https://example.com/post/8', 'web.dev', 'https://picsum.photos/seed/rss-7/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-06-05 08:00:00', NULL),
  ('7e61ae2b-151c-5d1e-919b-02e0c3fa5f16', '前端监控体系搭建指南', 'https://example.com/post/9', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-8/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-06-03 08:00:00', NULL),
  ('7708d788-762b-5496-bc19-5600618effaa', '大型项目中的 TypeScript 最佳实践', 'https://example.com/post/10', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-9/100/100', 'https://picsum.photos/seed/rss-cover-9/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-06-01 08:00:00', NULL),
  ('91151f22-a8c3-5939-81cf-9e445a1ff4e6', 'Vite 6 新特性一览', 'https://example.com/post/11', 'V2EX', 'https://picsum.photos/seed/rss-10/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-05-30 08:00:00', NULL),
  ('fb6a6d1a-add3-5a87-ac23-8d3dd32dd5e0', '如何做好 Code Review', 'https://example.com/post/12', '掘金前端', 'https://picsum.photos/seed/rss-11/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-05-28 08:00:00', NULL),
  ('6cc8366e-9973-5658-a859-1f5c8d8e631c', '科技爱好者周刊：第 300 期', 'https://example.com/post/13', 'InfoQ 中文', 'https://picsum.photos/seed/rss-12/100/100', 'https://picsum.photos/seed/rss-cover-12/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-05-26 08:00:00', NULL),
  ('dfbd6e4c-c24a-5b21-b2f1-e8381741d15b', '如何优雅地管理前端依赖', 'https://example.com/post/14', '少数派', 'https://picsum.photos/seed/rss-13/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-05-24 08:00:00', NULL),
  ('fcb729ff-9603-5428-aba3-bde98c989a68', 'Rust 在 WebAssembly 中的实践', 'https://example.com/post/15', '奇舞周刊', 'https://picsum.photos/seed/rss-14/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-05-22 08:00:00', NULL),
  ('ac9cd9ba-f305-50bc-94a6-2f3df31fa05b', '一次 React 状态管理的重构思考', 'https://example.com/post/16', 'web.dev', 'https://picsum.photos/seed/rss-15/100/100', 'https://picsum.photos/seed/rss-cover-15/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-05-20 08:00:00', NULL),
  ('4959b55a-da19-5727-a706-cd4fe5c9b734', '为什么你的 CI 越来越慢', 'https://example.com/post/17', '阮一峰的网络日志', 'https://picsum.photos/seed/rss-16/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '阮一峰的网络日志', '2025-05-18 08:00:00', NULL),
  ('43d9119b-8650-5f3e-b6c1-a698793f61bd', '从零搭建一个设计系统', 'https://example.com/post/18', '酷 壳 – CoolShell', 'https://picsum.photos/seed/rss-17/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '酷 壳 – CoolShell', '2025-05-16 08:00:00', NULL),
  ('59960be2-988c-5b17-8adb-571fb524a3fc', '分布式系统中的一致性模型', 'https://example.com/post/19', 'V2EX', 'https://picsum.photos/seed/rss-18/100/100', 'https://picsum.photos/seed/rss-cover-18/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'V2EX', '2025-05-14 08:00:00', NULL),
  ('a5800eee-3ef1-5fce-a0b9-86964b084a27', '写给程序员的效率工具清单', 'https://example.com/post/20', '掘金前端', 'https://picsum.photos/seed/rss-19/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '掘金前端', '2025-05-12 08:00:00', NULL),
  ('7fd3bedb-825d-520e-b2f7-12fef94ae485', '前端监控体系搭建指南', 'https://example.com/post/21', 'InfoQ 中文', 'https://picsum.photos/seed/rss-20/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'InfoQ 中文', '2025-05-10 08:00:00', NULL),
  ('72868faa-0355-5e30-a793-c5a830037073', '大型项目中的 TypeScript 最佳实践', 'https://example.com/post/22', '少数派', 'https://picsum.photos/seed/rss-21/100/100', 'https://picsum.photos/seed/rss-cover-21/700/400', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '少数派', '2025-05-08 08:00:00', NULL),
  ('4e9764de-5d63-5a6f-90cd-5170e66666b9', 'Vite 6 新特性一览', 'https://example.com/post/23', '奇舞周刊', 'https://picsum.photos/seed/rss-22/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', '奇舞周刊', '2025-05-06 08:00:00', NULL),
  ('edd88f04-ca7a-5ed0-98b1-e1f58c06212a', '如何做好 Code Review', 'https://example.com/post/24', 'web.dev', 'https://picsum.photos/seed/rss-23/100/100', '', '这是一篇来自外部订阅源的文章摘要，用于展示鱼塘页面的瀑布流与信息层级结构。', 'web.dev', '2025-05-04 08:00:00', NULL);

INSERT IGNORE INTO `bs_config` (`id`, `name`, `value`, `update_time`) VALUES
  ('635db22c-9f24-5ec9-8783-2a2cd30b4c98', 'web_config', '{"name":"Sam","title":"孙栋梁的BLOG","subtitle":"让每一比特都迸发火花","siteUrl":"https://bitspark.dev","seoDescription":"BitSpark · 记录前端开发、交互设计与生活思考的技术博客。","keywords":"BitSpark,前端开发,Vue3,交互设计,技术博客","logo":"/images/logo-black.png","logoDark":"/images/logo-white.png","favicon":"","avatar":"/images/sam.png","role":"全栈开发者","location":"河南 · 中国","email":"hi@bitspark.dev","bio":"写点代码，也写点生活。记录前端工程化、交互设计与踩过的坑。","footer":"BitSpark · 一个基于 Vue3 + Vite 构建的内容站点 · 页面内容均为静态虚拟数据，仅用于展示与学习。","powered":"Powered by BitSpark","social":[{"name":"GitHub","url":"https://github.com","icon":"github"},{"name":"Gitee","url":"https://gitee.com","icon":"gitee"},{"name":"CSDN","url":"https://blog.csdn.net","icon":"csdn"},{"name":"掘金","url":"https://juejin.cn","icon":"juejin"},{"name":"QQ","url":"https://im.qq.com","icon":"qq"},{"name":"微信","url":"#","icon":"weixin"}],"beian":[{"type":"icp","label":"豫ICP备2025137014号","url":"https://beian.miit.gov.cn/","title":"工业和信息化部政务服务平台"},{"type":"police","label":"豫公网安备41138102000380号","url":"https://beian.mps.gov.cn/#/query/webSearch?code=41138102000380","title":"全国互联网安全管理服务平台"}]}', '2026-11-29 12:00:00'),
  ('1357c5bf-b55e-5cb5-866f-f95691063bce', 'statis', '{"articleCount":68,"commentCount":426,"cateCount":10,"friendCount":24,"tagCount":20,"totalWords":286400,"runDays":1286}', '2026-11-29 12:00:00'),
  ('cfb378ac-68ea-5243-8fd6-a8063924b042', 'swiper', '[{"id":"3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6","title":"BitSpark 全新改版","image":"https://picsum.photos/seed/swiper-0/1200/500","url":"/article/3fa1cfa9-93fb-531a-ad08-a55eb5eb5ef6"},{"id":"0c238415-adfe-50bc-b090-618a4b6f197f","title":"关于前端工程化的一些思考","image":"https://picsum.photos/seed/swiper-1/1200/500","url":"/article/0c238415-adfe-50bc-b090-618a4b6f197f"},{"id":"aea1690d-f474-55ef-a82b-418db7994dc9","title":"记录生活里的光","image":"https://picsum.photos/seed/swiper-2/1200/500","url":"/article/aea1690d-f474-55ef-a82b-418db7994dc9"},{"id":"f7798027-5575-59cc-841a-0691abcea977","title":"开源项目合集","image":"https://picsum.photos/seed/swiper-3/1200/500","url":"/article/f7798027-5575-59cc-841a-0691abcea977"},{"id":"b83c6d9e-bb42-5b68-944f-15c9683d85d4","title":"2025 年度总结","image":"https://picsum.photos/seed/swiper-4/1200/500","url":"/article/b83c6d9e-bb42-5b68-944f-15c9683d85d4"}]', '2026-11-29 12:00:00'),
  ('186aad12-4958-5cbf-a575-5718f8e5f456', 'typed_words', '["互联网从不缺乏天才, 而努力才是最终的入场券!","有些梦虽然遥不可及，但并不是不可能实现!","再渺小的星光，也有属于他的光芒!"]', '2026-11-29 12:00:00'),
  ('bc6f35ab-21a3-58cd-bbea-0a76a646d416', 'emoji_bag', '["😀","😂","🤔","🔥","✨","🎉","❤️","💯","👍","🙏"]', '2026-11-29 12:00:00'),
  ('8d3adf9e-c98c-50af-b087-a925ce01c406', 'site_start_date', '"2021-06-18T00:00"', '2026-11-29 12:00:00'),
  ('e24fb8ae-a08f-5811-ae56-6c57b1dd7bf3', 'theme', '{"primary":"#e63946","radius":0,"shadow":false,"grid":true,"dark":false,"transition":true,"fullImage":false,"pageSize":5,"mobilePageSize":5,"listPageSize":8}', '2026-11-29 12:00:00'),
  ('28a52c40-4b69-5cb7-a164-d3930e6cc2b9', 'interaction', '[{"key":"commentReview","label":"评论先审后发","type":"switch","value":true},{"key":"messageReview","label":"留言先审后发","type":"switch","value":false},{"key":"linkReview","label":"友链先审后发","type":"switch","value":true},{"key":"antiSpam","label":"垃圾内容过滤","type":"switch","value":true}]', '2026-11-29 12:00:00'),
  ('978fba2b-664d-56f3-8a02-6db2177724f0', 'profile', '{"name":"比特君","avatar":"/images/sam.png","age":"26 岁","title":"前端开发工程师","role":"全栈开发者","location":"广东 深圳","email":"hello@bitspark.dev","github":"https://github.com/bitspark","phone":"138-0000-0000","signature":"让每一比特都迸发火花","bio":"写点代码，也写点生活。记录前端工程化、交互设计与踩过的坑。","tags":["前端开发","开源爱好者","摄影","咖啡"],"mbtiType":"ENFJ","mbtiTitle":"主人公","homeLongitude":112.53,"homeLatitude":32.99}', '2026-11-29 12:00:00'),
  ('8b890125-bf1f-4d64-bb3e-ffbf19e25894', 'ai', '{"apiKey":"","baseUrl":"https://api.deepseek.com/v1","model":"deepseek-chat"}', '2026-11-29 12:00:00');

INSERT IGNORE INTO `bs_about_section` (`id`, `section`, `title`, `value`, `sort`, `update_time`) VALUES
  ('22b2058a-dfdf-5e4a-af9d-70deadef9db3', 'info_one', '个人信息', '{"name":"比特君","avatar":"/images/sam.png","bg":"https://picsum.photos/seed/my-bg/1400/500","signature":"让每一比特都迸发火花","tags":["前端开发","开源爱好者","摄影","咖啡"],"social":[{"name":"GitHub","icon":"github","url":"https://github.com"},{"name":"Gitee","icon":"gitee","url":"https://gitee.com"},{"name":"CSDN","icon":"csdn","url":"https://blog.csdn.net"},{"name":"掘金","icon":"juejin","url":"https://juejin.cn"},{"name":"QQ","icon":"qq","url":"#"},{"name":"微信","icon":"weixin","url":"#"}]}', 1, '2026-11-29 12:00:00'),
  ('45dc6cb0-6739-56fc-8c12-fcd720ac33d9', 'info_two', '关于我', '{"title":"关于我","paragraphs":["你好，我是比特君，一名前端开发工程师，目前主要使用 Vue3 / React 生态进行开发。","我喜欢把复杂的问题拆解成简单的模块，也喜欢把学到的东西写下来分享出去。BitSpark 就是我的一个小天地。","工作之外，我喜欢摄影、爬山和看闲书。相信「长期主义」，也相信日拱一卒的力量。"],"stats":[{"label":"代码年限","value":6,"suffix":"年"},{"label":"开源项目","value":12,"suffix":"个"},{"label":"原创文章","value":68,"suffix":"篇"},{"label":"旅行足迹","value":23,"suffix":"城"}]}', 2, '2026-11-29 12:00:00'),
  ('8c735917-0299-587d-86e7-109cdc3f3837', 'character', '性格特征', '[{"name":"外向","value":78,"color":"#4298b4"},{"name":"直觉","value":72,"color":"#e4ae3a"},{"name":"情感","value":85,"color":"#33a474"},{"name":"判断","value":68,"color":"#88619a"},{"name":"自信","value":80,"color":"#f25e62"}]', 3, '2026-11-29 12:00:00'),
  ('9cb4862a-4742-5d62-8deb-019b641cca17', 'mbti', 'MBTI', '{"type":"ENFJ","title":"主人公","desc":"富有魅力且鼓舞人心的领导者，善于倾听、凝聚他人，热心而不知疲倦。","image":"/images/ENFJ.png"}', 4, '2026-11-29 12:00:00'),
  ('9ef15525-58b1-5eb5-901d-d985ef43e841', 'goals', '目标', '[{"id":"2aec32b3-a98d-548b-899a-2702cb798937","title":"读完 30 本书","desc":"保持每月 2-3 本的节奏","progress":65,"color":"#e63946"},{"id":"3b783da7-bfb3-5063-8103-6fa075b0148d","title":"开源项目破千 star","desc":"持续维护已有项目","progress":42,"color":"#33a474"},{"id":"122a5614-b008-561e-a09f-235af0b926cf","title":"跑一次半程马拉松","desc":"每周训练三次","progress":30,"color":"#e4ae3a"},{"id":"eb763327-3bcc-5d2c-a662-7bd2e31aa3f3","title":"写 100 篇原创文章","desc":"已完成 68 篇","progress":68,"color":"#88619a"}]', 5, '2026-11-29 12:00:00'),
  ('8da142cd-9d17-5aad-8cd1-d45e36876bab', 'technology', '技术栈', '[{"name":"Vue","icon":"vuejs"},{"name":"React","icon":"react"},{"name":"TypeScript","icon":"js"},{"name":"JavaScript","icon":"js"},{"name":"Node.js","icon":"node-js"},{"name":"Vite","icon":"vite"},{"name":"Webpack","icon":"webpack"},{"name":"HTML5","icon":"html5"},{"name":"CSS3","icon":"css3-alt"},{"name":"Sass","icon":"sass"},{"name":"Tailwind","icon":"wind"},{"name":"Git","icon":"git-alt"},{"name":"Docker","icon":"docker"},{"name":"MySQL","icon":"database"},{"name":"Python","icon":"python"},{"name":"Figma","icon":"figma"},{"name":"Linux","icon":"linux"},{"name":"Nginx","icon":"server"}]', 6, '2026-11-29 12:00:00'),
  ('1091a8a9-e5ef-5c0c-8196-ce9ad4340aa8', 'projects', '项目展示', '{"categories":["全部","Web 应用","开源工具","移动端"],"items":[{"id":"f4396afa-103b-53e7-b68d-61c9c14cc397","name":"BitSpark","category":"Web 应用","desc":"现代化个人内容站点","cover":"https://picsum.photos/seed/proj-1/700/460","tags":["Vue3","Vite","Node"],"url":"#"},{"id":"c1749e21-c8c2-581b-8d8f-ca63635c5c0d","name":"BitSpark Admin","category":"Web 应用","desc":"BitSpark 管理后台","cover":"https://picsum.photos/seed/proj-2/700/460","tags":["Vue3","Vite","Element Plus"],"url":"#"},{"id":"b6a4ab6f-5d01-5c1b-9809-9d09890dc37e","name":"Vue Masonry","category":"开源工具","desc":"轻量瀑布流组件","cover":"https://picsum.photos/seed/proj-3/700/460","tags":["Vue3","TypeScript"],"url":"#"},{"id":"a1320c62-1200-5fe1-ac15-296f9d29bda5","name":"JARVIS OS","category":"移动端","desc":"语音助手 App","cover":"https://picsum.photos/seed/proj-4/700/460","tags":["UniApp-X","FastAPI"],"url":"#"},{"id":"755c94aa-3808-54e3-bab8-512af7741426","name":"Code Snippets","category":"开源工具","desc":"代码片段管理器","cover":"https://picsum.photos/seed/proj-5/700/460","tags":["Electron","Vue3"],"url":"#"},{"id":"83bb4eaa-e39d-561a-8b72-ee0920a199ab","name":"Portfolio","category":"Web 应用","desc":"个人作品集站点","cover":"https://picsum.photos/seed/proj-6/700/460","tags":["Vue3","GSAP"],"url":"#"}]}', 7, '2026-11-29 12:00:00'),
  ('b6e37e05-860f-58a3-a6f0-42cb123fb7b0', 'map_markers', '地图标记', '[{"name":"深圳","value":[114.057,22.543],"desc":"目前在深圳工作生活"},{"name":"杭州","value":[120.155,30.248],"desc":"大学所在的城市"},{"name":"成都","value":[104.066,30.572],"desc":"去过很多次的城市"},{"name":"大理","value":[100.267,25.606],"desc":"最想再去一次的地方"}]', 8, '2026-11-29 12:00:00');

INSERT IGNORE INTO `bs_resume` (`id`, `section`, `value`, `sort`, `update_time`) VALUES
  ('8d90372e-4f2a-50bf-9e49-5dbca7fe182b', 'personal_info', '{"name":"比特君","title":"前端开发工程师","age":"26 岁","location":"广东 深圳","avatar":"/images/sam.png","contact":{"phone":"138-0000-0000","email":"hello@bitspark.dev","github":"https://github.com/bitspark"}}', 1, '2026-11-29 12:00:00'),
  ('ba8825b9-b6a8-5b5a-b5a8-6ffc0fe16286', 'advantages', '["4 年前端开发经验，熟悉主流框架与工程化体系","有从 0 到 1 独立搭建中后台系统的完整经验","注重代码质量，主导过团队代码规范与组件库建设","良好的沟通与协作能力，能承担跨团队的技术方案设计"]', 2, '2026-11-29 12:00:00'),
  ('2feff3f6-9ad2-5dce-a052-c3357385a741', 'skills', '["Vue3(95%)","React(85%)","TypeScript(90%)","Vite(90%)","TailwindCSS(88%)","Node.js(75%)","Pinia(85%)","Sass(80%)","FastAPI(70%)","MySQL(72%)","Docker(68%)","Git(88%)"]', 3, '2026-11-29 12:00:00'),
  ('3709993b-ca32-521d-a0d4-71173d13f635', 'work', '[{"company":"某科技有限公司","position":"高级前端开发工程师","period":"2022.09 - 至今","responsibilities":["负责公司核心中后台系统的前端架构设计与迭代维护","主导前端工程化改造，构建耗时从 6 分钟降至 40 秒","沉淀内部组件库与 Hooks 集合，覆盖 80% 业务场景","参与技术评审与 Code Review，带教 2 名初级工程师"]},{"company":"某互联网公司","position":"前端开发工程师","period":"2020.07 - 2022.08","responsibilities":["负责电商 C 端页面的开发与性能优化，LCP 提升 42%","搭建活动页可视化搭建平台，运营自助率提升至 90%","配合后端完成接口联调与埋点数据上报体系"]}]', 4, '2026-11-29 12:00:00'),
  ('7203549c-340c-5bad-b1d3-5a4cccd47522', 'projects', '[{"name":"BitSpark 内容站点","role":"项目负责人 / 全栈开发","period":"2023.04 - 至今","description":["一个现代化的个人博客系统，包含前台展示、管理后台与服务端 API 三部分。","前台支持文章、相册、留言墙、闪念、足迹、里程碑等丰富内容形态。"],"techStack":{"frontend":"Vue3 / Vite / TypeScript","backend":"PHP / MySQL","deployment":"Docker / Nginx"},"highlights":["自定义 Markdown 渲染管线","基于 CSS 变量的暗色模式"],"challenges":["首屏渲染性能优化"],"achievements":["累计 500+ star"],"repositories":[{"name":"GitHub","url":"https://github.com/bitspark"}]},{"name":"企业级中后台管理平台","role":"前端负责人","period":"2022.10 - 2024.06","description":["面向 B 端的综合管理平台，覆盖权限、审批、报表等十余个业务模块。"],"techStack":{"frontend":"Vue3 / Vite / Pinia / Element Plus","backend":"Java / Spring Boot","deployment":"Docker / K8s"},"highlights":["基于 RBAC 的动态权限路由","统一的可配置化表单引擎"],"challenges":["复杂表单的性能问题"],"achievements":["支撑日均 3 万+ 请求","获得公司年度优秀项目奖"],"repositories":[]}]', 5, '2026-11-29 12:00:00'),
  ('b2117854-1392-5389-a25f-75a73b75fea5', 'education', '{"school":"某某大学","major":"计算机科学与技术","degree":"本科","period":"2016.09 - 2020.06","achievements":["连续三年获得校级奖学金","担任计算机协会技术部部长","ACM 校赛二等奖"]}', 6, '2026-11-29 12:00:00'),
  ('15d0169b-2e61-56fc-94d1-0a8bae8c2d2f', 'links', '{"github":"https://github.com/bitspark","csdn":"https://blog.csdn.net","blog":"https://bitspark.dev"}', 7, '2026-11-29 12:00:00');



INSERT IGNORE INTO `bs_admin_log` (`id`, `user_id`, `type`, `action`, `target`, `ip`, `create_time`, `delete_time`) VALUES
  ('eff99010-9e42-58b2-b36f-2445f905bfeb', NULL, 'article', '发布文章', 'Docker 多阶段构建实战', '127.0.0.1', '2026-11-28 21:14:00', NULL),
  ('a12b6653-7000-503f-9425-0e5d977cf412', NULL, 'comment', '新评论', '比特君 · Vue3 组合式 API 最佳实践', '127.0.0.1', '2026-11-28 18:42:00', NULL),
  ('4b02d801-5314-5431-b765-ce80e4ea102a', NULL, 'message', '新留言', '访客 · 站点主题很赞', '127.0.0.1', '2026-11-28 15:07:00', NULL),
  ('17e3444a-01ea-5145-8972-ad3f41df6ecb', NULL, 'article', '更新文章', 'TailwindCSS 深色模式适配', '127.0.0.1', '2026-11-27 22:30:00', NULL),
  ('bbfd93ee-9e94-5287-8eae-83266e48c0bb', NULL, 'link', '友链申请', 'DevLog · https://devlog.dev', '127.0.0.1', '2026-11-27 11:26:00', NULL),
  ('602f42f8-021d-5cad-844b-3f3fc49000bf', NULL, 'article', '发布文章', 'Vite 6 构建优化笔记', '127.0.0.1', '2026-11-26 20:05:00', NULL),
  ('1dc22a62-a8b9-5bd2-8413-ccd94d2ce6ed', NULL, 'comment', '新评论', '阿杰 · 从零搭建 HUD 风格后台', '127.0.0.1', '2026-11-26 09:48:00', NULL),
  ('8766904e-8d8a-5d21-afe0-652686d0158d', NULL, 'system', '配置更新', '站点基础配置', '127.0.0.1', '2026-11-25 16:12:00', NULL),
  ('19bb88dc-cbb6-5296-ae03-10ac01137384', NULL, 'message', '新留言', '小雨 · 期待更多后端内容', '127.0.0.1', '2026-11-25 10:33:00', NULL),
  ('facfaf5a-5f6f-5bfb-9e39-8bbf0972e4fa', NULL, 'article', '更新文章', 'MySQL 索引设计小结', '127.0.0.1', '2026-11-24 19:55:00', NULL);

INSERT IGNORE INTO `bs_traffic_stat` (`id`, `stat_month`, `views`, `visits`, `create_time`, `update_time`, `delete_time`) VALUES
  ('3cb54a40-4f52-5eed-b9fa-e1bc21c9458a', '2025-12', 5498, 3463, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('4fcf1877-4877-544c-b44e-6d3d35eb5362', '2026-01', 2685, 1704, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('2625f9b9-4bad-5c20-8422-525f5660e7d2', '2026-02', 5862, 3719, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('d66113b8-60a3-5cd8-8c8b-fa3c6f5f9b0d', '2026-03', 12408, 7856, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('81d252a0-0446-5627-ba25-17b96a825030', '2026-04', 11175, 7092, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('d7a10cef-b373-5b63-af49-fd348fef35f4', '2026-05', 12982, 8243, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('2cbb44a8-a13e-58aa-8861-a2b163efb3d9', '2026-06', 8298, 5305, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('de8bed62-3e37-58b2-b569-61dfcabf8cfc', '2026-07', 7065, 4541, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('f665de47-424c-5979-99ab-a70020b6471d', '2026-08', 7502, 4830, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('00729ddf-ca01-5ac4-b5ba-9899ebca9534', '2026-09', 4188, 2755, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('7fa455ae-c5ac-5e55-9d44-5b60183aebcb', '2026-10', 3666, 2439, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL),
  ('60c6a7b9-dfcb-5569-ac69-8a71a925c4f5', '2026-11', 1011, 779, '2026-11-29 12:00:00', '2026-11-29 12:00:00', NULL);
