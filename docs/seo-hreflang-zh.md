# 国际 SEO 命令

## 命令名称与用途

**命令：** `seo hreflang <url>`

国际 SEO 命令用于验证现有 hreflang 实现或为多语言和多区域网站生成正确的 hreflang 标签。支持 HTML、HTTP 头和 XML 站点地图三种实现方式。

## 使用方式

```
seo hreflang <url>                    # 验证现有 hreflang 实现
seo hreflang audit <directory>        # 内容对等审计
```

参数：
- `<url>`：待分析的多语言网站 URL
- `audit <directory>`：对语言版本的目录或 URL 进行完整审计

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 验证模式 | 待分析的多语言网站 URL |
| `audit <directory-or-url>` | 审计模式 | 审计所有语言版本的内容对等性 |

## 功能说明

### 验证检查

#### 1. 自引用标签
- 每页必须包含指向自身的 hreflang 标签
- 自引用 URL 必须与页面的规范 URL 完全匹配
- 缺少自引用标签会导致 Google 忽略整个 hreflang 集合

#### 2. 返回标签
- 如果页面 A 链接到页面 B，页面 B 必须链接回页面 A
- 每个 hreflang 关系必须是双向的（A→B 和 B→A）
- 缺少返回标签会使两个页面的 hreflang 信号失效

#### 3. x-default 标签
- 必需：指定未匹配语言/区域的回退页面
- 通常指向语言选择器页面或英文版本
- 每组替代项只能有一个 x-default

#### 4. 语言代码验证
- 必须使用 ISO 639-1 双字母代码（如 `en`、`fr`、`de`、`ja`）
- 常见错误：`eng` 而非 `en`、`jp` 而非 `ja`、`zh` 无地区限定词

#### 5. 地区代码验证
- 可选地区限定词使用 ISO 3166-1 Alpha-2（如 `en-US`、`en-GB`、`pt-BR`）
- 格式：`语言-地区`（小写语言，大写地区）
- 常见错误：`en-uk` 而非 `en-GB`、`es-LA`（拉丁美洲不是国家）

#### 6. 规范 URL 对齐
- Hreflang 标签只能出现在规范 URL 上
- 如果页面的 rel=canonical 指向别处，该页面的 hreflang 被忽略
- 规范 URL 和 hreflang URL 必须完全匹配（包括尾部斜杠）

#### 7. 协议一致性
- hreflang 集合中的所有 URL 必须使用相同协议（HTTPS 或 HTTP）
- 混合 HTTP/HTTPS 导致验证失败

#### 8. 跨域支持
- Hreflang 可在不同域名间工作（如 example.com 和 example.de）
- 跨域 hreflang 需要在两个域名上都有返回标签
- 建议跨域设置使用基于站点地图的实现

### 常见错误

| 问题 | 严重程度 | 修复 |
|-------|----------|-----|
| 缺少自引用标签 | 严重 | 添加指向相同页面 URL 的 hreflang |
| 缺少返回标签 | 严重 | 在所有替代页面上添加匹配的返回标签 |
| 缺少 x-default | 高 | 添加指向回退/选择器页面的 x-default |
| 无效语言代码（如 `eng`） | 高 | 使用 ISO 639-1 双字母代码 |
| 无效地区代码（如 `en-uk`） | 高 | 使用 ISO 3166-1 Alpha-2 代码 |
| 非规范 URL 上的 hreflang | 高 | 仅将 hreflang 移至规范 URL |
| HTTP/HTTPS 不匹配 | 中 | 将所有 URL 统一为 HTTPS |
| HTML 和站点地图中同时有 hreflang | 低 | 选择一种方法（大型网站首选站点地图） |

### 三种实现方式

#### 方法 1：HTML 链接标签
最适合：每页语言/区域变体少于 50 种的网站。

```html
<link rel="alternate" hreflang="en-US" href="https://example.com/page" />
<link rel="alternate" hreflang="en-GB" href="https://example.co.uk/page" />
<link rel="alternate" hreflang="fr" href="https://example.com/fr/page" />
<link rel="alternate" hreflang="x-default" href="https://example.com/page" />
```

#### 方法 2：HTTP 头
最适合：非 HTML 文件（PDF、文档）。

```
Link: <https://example.com/page>; rel="alternate"; hreflang="en-US",
      <https://example.com/fr/page>; rel="alternate"; hreflang="fr",
      <https://example.com/page>; rel="alternate"; hreflang="x-default"
```

#### 方法 3：XML 站点地图（推荐）
最适合：拥有许多语言变体、跨域设置或 50+ 页面的网站。

```xml
<urlset xmlns:xhtml="http://www.w3.org/1999/xhtml">
  <url>
    <loc>https://example.com/page</loc>
    <xhtml:link rel="alternate" hreflang="en-US" href="https://example.com/page" />
    <xhtml:link rel="alternate" hreflang="fr" href="https://example.com/fr/page" />
  </url>
</urlset>
```

### 内容对等审计（`audit` 子命令）

检查所有语言版本的内容对等性：
- 所有声明语言中的页面存在性
- 部分结构对等性（H2/H3 数量）
- SEO 元素对等性（标题、元描述、Schema 本地化）
- 字数比例验证（德文应比英文长 25-35%，日文短 10-25%）
- 新鲜度跟踪
- 文化标记扫描（外来品牌、错误的法律引用、未翻译的元素）

### 文化适应性评估

评估内容是否针对每个目标市场进行了文化适应：
- CTA 是否符合文化期望（直接 vs 间接）
- 信任信号是否适合本地
- 数字/日期/货币格式一致性

## 预期输出

### Hreflang 验证报告

#### 摘要
- 扫描总页数：XX
- 检测到的语言变体：XX
- 发现的问题：XX（严重：X、高：X、中：X、低：X）

#### 验证结果表
| 语言 | URL | 自引用 | 返回标签 | x-default | 状态 |
|----------|-----|----------|-------------|-----------|--------|

### 生成的 Hreflang 标签
- HTML `<link>` 标签（如选择 HTML 方式）
- HTTP 头值（如选择头方式）
- `hreflang-sitemap.xml`（如选择站点地图方式）

### 建议
- 需要添加的缺失实现
- 需要修复的错误代码
- 方法迁移建议（如 HTML 到站点地图）

## 使用示例

### 示例 1：验证现有 hreflang

```
seo hreflang https://www.example.com
```

输出：
- 扫描 30 页，检测 3 种语言变体（en-US、en-GB、fr）
- 严重问题：5 页缺少自引用标签、3 页返回标签缺失（单向链接）
- 高优先级：缺少 x-default 标签、en-GB 使用 `en-uk`（无效代码）
- 建议：添加自引用标签、修复返回标签、添加 x-default、将 `en-uk` 改为 `en-GB`

### 示例 2：审计内容对等性

```
seo hreflang audit https://www.example.com
```

输出：
- 语言版本：en（默认）、de、fr、ja
- 德语页面：字数偏多 40%（接受范围内）、文化信号良好
- 法语页面：1 页缺少部分、CTA 为直接风格（法语市场适合间接风格）
- 日语页面：字数偏少 15%（接受范围内）、日期格式为西式而非日式
- 建议：统一法语 CTA 风格、更正日语日期格式、补充法语缺少的部分

## 注意事项

1. **ISO 代码准确性**：语言代码必须符合 ISO 639-1（双字母），地区代码必须符合 ISO 3166-1 Alpha-2
2. **双向关系**：所有 hreflang 关系必须是双向的，缺失返回标签会使信号失效
3. **实施方式选择**：大型网站和多域名设置推荐使用 XML 站点地图方式
4. **规范 URL 优先级**：hreflang 标签只能出现在规范 URL 上
5. **统一协议**：一个 hreflang 集合中所有 URL 必须统一使用 HTTPS
6. **Google Search Console 验证**：跨域 hreflang 需要在 GSC 中验证两个域名
