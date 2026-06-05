# 图片优化命令

## 命令名称与用途

**命令：** `seo images <url>`

图片优化命令对指定页面的所有图片进行全面的 SEO 和性能分析，涵盖 Alt 文本、文件大小、格式优化、响应式图片、懒加载和 CLS 预防。

## 使用方式

```
seo images <url>
```

参数：
- `<url>`：待分析的完整页面 URL，必须以 `https://` 开头

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 是 | 待分析的目标页面完整 URL。例如：`https://www.example.com/product-page` |

## 功能说明

### Alt 文本检查
- 所有 `<img>` 元素都应包含 Alt 文本（装饰性图片 `role="presentation"` 除外）
- 描述性：描述图片内容，而不是"image.jpg"或"photo"
- 自然包含相关关键词，不堆砌
- 长度：10-125 字符

**好的 Alt 文本示例：**
- "专业水管工正在维修厨房水槽水龙头"
- "2024 年红色丰田凯美瑞轿车前视图"

**差的 Alt 文本示例：**
- "image.jpg"（文件名，非描述）
- "水管工水管服务"（关键词堆砌）

### 文件大小

按图片类别的分层阈值：

| 图片类别 | 目标 | 警告 | 严重 |
|----------------|--------|---------|----------|
| 缩略图 | < 50KB | > 100KB | > 200KB |
| 内容图片 | < 100KB | > 200KB | > 500KB |
| 横幅/首屏图片 | < 200KB | > 300KB | > 700KB |

### 格式推荐

| 格式 | 浏览器支持 | 用途 |
|--------|-----------------|----------|
| WebP | 97%+ | 默认推荐 |
| AVIF | 92%+ | 最佳压缩，较新格式 |
| JPEG | 100% | 照片的备用格式 |
| PNG | 100% | 带透明度的图形 |
| SVG | 100% | 图标、Logo、插图 |

推荐使用 `<picture>` 元素实现渐进增强：

```html
<picture>
  <source srcset="image.avif" type="image/avif">
  <source srcset="image.webp" type="image/webp">
  <img src="image.jpg" alt="描述性 Alt 文本" width="800" height="600" loading="lazy" decoding="async">
</picture>
```

### 响应式图片
- `srcset` 属性用于多个尺寸
- `sizes` 属性匹配布局断点
- 适合设备像素比的适当分辨率

### 懒加载
- 首屏以下图片加 `loading="lazy"`
- 首屏/横幅图片不懒加载（影响 LCP）
- 检查原生 vs 基于 JavaScript 的懒加载

懒加载方法检测（`lazy_method` 字段）：

| `lazy_method` | 检测信号 | 常见技术栈 |
|---|---|---|
| `native` | `loading="lazy"` HTML 属性 | 现代浏览器 |
| `perfmatters` | `data-perfmatters-src` 或 `perfmatters-lazy` 类 | WordPress + Perfmatters |
| `ewww` | `data-ewww-src` 或 `lazyload-eio` 类 | WordPress + EWWW |
| `js-generic` | `data-src` / `data-lazy-src` 或 `lazyload` 类 | Lazysizes 等 |
| `none` | 无属性或类信号 | 未启用懒加载 |

### CLS 预防
- 所有 `<img>` 元素设置 `width` 和 `height` 属性
- 或使用 CSS `aspect-ratio` 替代
- 标记无尺寸的图片

### 文件名
- 描述性：`blue-running-shoes.webp` 而非 `IMG_1234.jpg`
- 连字符分隔、小写、无特殊字符
- 包含相关关键词

### 其他检查
- `fetchpriority="high"` 用于 LCP 图片
- `decoding="async"` 用于非 LCP 图片
- CDN 使用情况检查
- 边缘缓存头检查

## 预期输出

### 图片审计摘要

| 指标 | 状态 | 数量 |
|--------|--------|-------|
| 图片总数 | - | XX |
| 缺少 Alt 文本 | ❌ | XX |
| 过大图片（>200KB） | ⚠️ | XX |
| 格式不当 | ⚠️ | XX |
| 无尺寸设置 | ⚠️ | XX |
| 未懒加载 | ⚠️ | XX |

### 按节省空间排序的优化清单

| 图片 | 当前大小 | 格式 | 问题 | 预计节省 |
|-------|--------------|--------|--------|--------------|
| hero.jpg | 500KB | JPEG | 格式、大小 | 350KB |
| product1.png | 300KB | PNG | 格式 | 200KB |

### 优化建议
1. 将 X 张图片转换为 WebP 格式（预计节省 XX KB）
2. 为 X 张图片添加 Alt 文本
3. 为 X 张图片设置尺寸属性
4. 为 X 张首屏以下图片启用懒加载
5. 压缩 X 张过大图片

## 使用示例

### 示例 1：分析博客文章图片

```
seo images https://www.example-blog.com/guide
```

输出：
- 共 8 张图片
- 严重问题：3 张图片缺少 Alt 文本、2 张 PNG 图片应转为 WebP、首页横幅 800KB（严重超标）
- 建议：添加 Alt 文本、转换为 WebP、压缩横幅图片至 200KB 以下
- 预计整体节省：1.2MB

### 示例 2：分析电商产品页

```
seo images https://www.example-shop.com/product/shoes
```

输出：
- 共 5 张图片
- 检查结果：所有图片有 Alt 文本但不够描述性、图片格式为 JPEG、无响应式 srcset
- 建议：改进 Alt 文本（包含产品名+颜色+类型）、添加 srcset 和 sizes 属性、使用 WebP 格式

## 注意事项

1. **图片 CDN**：如果图片通过 CDN 提供，分析结果可能受影响
2. **JavaScript 加载**：通过 JS 加载的图片可能无法被检测
3. **CSS 背景图**：CSS `background-image` 设置的图片不在分析范围内
4. **Alt 文本与 SEO**：Alt 文本是 Google 图片搜索的核心排名因素
5. **懒加载策略**：如果站点使用 JS 驱动懒加载（Perfmatters、EWWW、Lazysizes），原生 `loading="lazy"` 属性会被有意移除——这并非退化
