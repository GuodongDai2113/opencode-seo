# Schema 标记分析命令

## 命令名称与用途

**命令：** `seo schema <url>`

Schema 标记分析命令用于检测、验证和生成 Schema.org 结构化数据。扫描页面中的所有 JSON-LD、Microdata 和 RDFa 标记，验证必填字段，识别缺失机会，并提供可直接使用的 JSON-LD 代码。

## 使用方式

```
seo schema <url>
```

参数：
- `<url>`：待分析的完整页面 URL，必须以 `https://` 开头

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 是 | 待分析的目标页面完整 URL。例如：`https://www.example.com/product/123` |

## 功能说明

### 检测

1. 扫描页面源代码中的 JSON-LD（`<script type="application/ld+json">`）
2. 检查 Microdata（`itemscope`、`itemprop` 属性）
3. 检查 RDFa（`typeof`、`property` 属性）
4. 始终推荐 JSON-LD 为首选格式（Google 明确偏好）

### 验证

- 检查每种 Schema 类型的必填属性
- 对照 Google 支持的富结果类型验证
- 测试常见错误：
  - 缺少 `@context`
  - 无效的 `@type`
  - 错误的数据类型
  - 占位符文本
  - 相对 URL（应为绝对 URL）
  - 无效的日期格式
- 标记已弃用的类型

### Schema 类型状态（截至 2026 年 2 月）

**活跃类型（可自由推荐）：**
Organization、LocalBusiness、SoftwareApplication、WebApplication、Product（含 2025 年 4 月的 Certification 标记）、ProductGroup、Offer、Service、Article、BlogPosting、NewsArticle、Review、AggregateRating、BreadcrumbList、WebSite、WebPage、Person、ProfilePage、ContactPage、VideoObject、ImageObject、Event、JobPosting、Course、DiscussionForumPosting

**限制类型（仅限特定网站）：**
- FAQ：仅限政府和医疗机构网站（2023 年 8 月起限制）

**已弃用类型（绝不推荐）：**
- HowTo：富结果于 2023 年 9 月移除
- SpecialAnnouncement：2025 年 7 月 31 日弃用
- CourseInfo、EstimatedSalary、LearningVideo：2025 年 6 月退役
- ClaimReview：2025 年 6 月从富结果退役
- VehicleListing：2025 年 6 月从富结果退役

### 生成

当为页面生成 Schema 时：
1. 从内容分析中识别页面类型
2. 选择合适的 Schema 类型
3. 生成有效的 JSON-LD，包含所有必填和推荐属性
4. 仅包含真实、可验证的数据。占位符需清晰标记供用户填写
5. 输出前验证

## 常见 Schema 模板

### Organization（组织）
```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "[公司名称]",
  "url": "[网站 URL]",
  "logo": "[Logo URL]",
  "contactPoint": {
    "@type": "ContactPoint",
    "telephone": "[电话]",
    "contactType": "customer service"
  },
  "sameAs": ["[Facebook URL]", "[LinkedIn URL]", "[Twitter URL]"]
}
```

### LocalBusiness（本地商家）
```json
{
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  "name": "[商家名称]",
  "address": {
    "@type": "PostalAddress",
    "streetAddress": "[街道]",
    "addressLocality": "[城市]",
    "addressRegion": "[省份]",
    "postalCode": "[邮编]",
    "addressCountry": "CN"
  },
  "telephone": "[电话]",
  "openingHours": "Mo-Fr 09:00-17:00",
  "geo": {
    "@type": "GeoCoordinates",
    "latitude": "[纬度]",
    "longitude": "[经度]"
  }
}
```

### Article/BlogPosting（文章）
```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "[标题]",
  "author": { "@type": "Person", "name": "[作者名]" },
  "datePublished": "[YYYY-MM-DD]",
  "dateModified": "[YYYY-MM-DD]",
  "image": "[图片 URL]",
  "publisher": {
    "@type": "Organization",
    "name": "[发布者]",
    "logo": { "@type": "ImageObject", "url": "[Logo URL]" }
  }
}
```

## 预期输出

### SCHEMA-REPORT.md：检测和验证结果

| Schema | 类型 | 状态 | 问题 |
|--------|------|--------|--------|
| Organization | JSON-LD | ✅ | 无 |
| Product | JSON-LD | ⚠️ | 缺少 offers 属性 |
| LocalBusiness | 未检测 | ❌ | 建议添加 |

### 验证结果
- 每种检测到的 Schema 的详细验证报告
- 语法错误（如缺失括号、尾随逗号、未引用的键）
- 无效属性值

### 建议
- 缺失的 Schema 机会
- 需要修复的验证问题
- 可直接使用的 JSON-LD 代码

## 使用示例

### 示例 1：分析产品页面

```
seo schema https://www.example-store.com/product/laptop
```

输出：
- 检测到 Product Schema 但缺少必填字段（offers、brand）
- 验证错误：price 包含货币符号（"$999"应为"999"）、availability 使用了缩写而非完整枚举值
- 建议：添加完整的 Offer 对象，包括 priceCurrency、price、availability、seller

### 示例 2：分析博客文章

```
seo schema https://www.example-blog.com/article
```

输出：
- 检测到 Article Schema — 验证通过
- 缺失机会：未添加 BreadcrumbList、WebSite、Organization Schema
- 提供完整的 Organization 和 BreadcrumbList JSON-LD 代码

### 示例 3：分析无 Schema 的页面

```
seo schema https://www.example.com/about
```

输出：
- 页面无任何 JSON-LD、Microdata 或 RDFa
- 基于页面内容推荐：Organization + ContactPage + Person Schema
- 提供 3 个可直接嵌入的 JSON-LD 模板

## 注意事项

1. **JSON-LD 首选**：Google 明确偏好 JSON-LD 格式，建议始终使用
2. **JavaScript 渲染注意**：通过 JavaScript 注入的结构化数据可能面临处理延迟，关键标记（尤其是 Product、Offer）应在初始服务端 HTML 中包含
3. **已弃用类型**：切勿使用已弃用的 Schema 类型（HowTo、FAQ 受限等），否则不产生富结果
4. **数据准确性**：所有 Schema 数据必须真实可验证，占位符需清晰标记
5. **自引用评分**：不要为自家业务生成自引用的 Review/AggregateRating 标记，Google 会忽略
