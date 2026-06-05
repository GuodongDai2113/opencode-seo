# 站点地图命令

## 命令名称与用途

**命令：** `seo sitemap <url>` 或 `seo sitemap generate`

站点地图命令支持两种模式：分析模式用于验证现有 XML 站点地图的格式、URL 数量、lastmod 准确性和覆盖率；生成模式可根据行业模板创建新的站点地图，并应用质量门控。

## 使用方式

```
seo sitemap <url>                    # 分析模式
seo sitemap generate                 # 生成模式
```

参数：
- `<url>`：目标网站的完整 URL
- `generate`：进入站点地图生成模式

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 分析模式 | 待分析的目标网站 URL |
| `generate` | 生成模式 | 进入互动式站点地图生成流程 |

## 功能说明

### 模式 1：分析现有站点地图

**验证检查：**
- 有效的 XML 格式
- 每个文件 URL 数量 < 50,000（协议限制）
- 所有 URL 返回 HTTP 200
- `<lastmod>` 日期准确（不完全相同）
- 无弃用标签：`<priority>` 和 `<changefreq>` 被 Google 忽略
- 站点地图在 robots.txt 中引用
- 比较爬取页面 vs 站点地图，标记缺失页面

**质量信号：**
- 超过 5 万 URL 时使用站点地图索引文件
- 按内容类型拆分（页面、文章、图片、视频）
- 站点地图中无非规范 URL
- 站点地图中无 noindex 的 URL
- 站点地图中无已重定向的 URL
- 仅 HTTPS URL（无 HTTP）

**常见问题：**

| 问题 | 严重程度 | 修复 |
|-------|----------|-----|
| 单文件超过 5 万 URL | 严重 | 用站点地图索引拆分 |
| 非 200 状态码 URL | 高 | 移除或修复损坏的 URL |
| 包含 noindex 的 URL | 高 | 从站点地图中移除 |
| 包含重定向的 URL | 中 | 更新为最终 URL |
| 所有 lastmod 相同 | 低 | 使用实际修改日期 |
| 使用了 priority/changefreq | 信息 | 可移除（Google 忽略） |

### 模式 2：生成新站点地图

**流程：**
1. 询问业务类型（或从现有站点自动检测）
2. 从 `seo-plan` 资产目录加载行业模板
3. 互动式结构规划
4. 应用质量门控：
   - ⚠️ 30+ 地点页面时警告（要求 60%+ 独特内容）
   - 🛑 50+ 地点页面时硬停止（需要合理解释）
5. 生成有效的 XML 输出
6. 超过 5 万 URL 时使用站点地图索引拆分
7. 生成 STRUCTURE.md 文档

**安全的程序化页面（可规模化）：**
- 集成页面（含真实配置文档）
- 模板/工具页面（含可下载内容）
- 词汇表页面（200+ 词定义）
- 产品页面（独特规格、评价）
- 用户资料页面（用户生成内容）

**惩罚风险（规模化时避免）：**
- 仅交换城市名的地点页面
- 无行业特定价值的"[工具]最佳选择"
- 无真实对比数据的"[竞品]替代方案"
- 无人审和独特价值的 AI 生成页面

## 站点地图格式

### 标准站点地图
```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://example.com/page</loc>
    <lastmod>2026-02-07</lastmod>
  </url>
</urlset>
```

### 站点地图索引（超过 5 万 URL 时）
```xml
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <sitemap>
    <loc>https://example.com/sitemap-pages.xml</loc>
    <lastmod>2026-02-07</lastmod>
  </sitemap>
</sitemapindex>
```

## 预期输出

### 分析模式
- `VALIDATION-REPORT.md`：分析结果
- 按严重程度分类的问题列表
- 改进建议

### 生成模式
- `sitemap.xml`（或多个拆分文件 + 索引文件）
- `STRUCTURE.md`：网站架构文档
- URL 数量和组织摘要

## 使用示例

### 示例 1：分析现有站点地图

```
seo sitemap https://www.example.com
```

输出：
- 找到站点地图：`/sitemap.xml`
- URL 数量：1,234（单文件中有效）
- 问题：15 个 URL 返回 404、8 个 URL 已重定向、lastmod 全部相同（2026-01-01）
- 严重问题：15 个损坏 URL
- 高优先级：移除 8 个重定向 URL、更新 lastmod 日期

### 示例 2：生成电商站点地图

```
seo sitemap generate
```

输出：
- 自动检测业务类型：电商
- 加载电商模板
- URL 总数：12,500（需使用站点地图索引）
- 按类型拆分：产品（8,000 URL）、分类（500）、文章（200）
- 质量门控检查通过
- 输出：`sitemap-index.xml` + 3 个子文件 + `STRUCTURE.md`

## 注意事项

1. **协议限制**：单个站点地图文件最多包含 50,000 个 URL，超过需使用站点地图索引
2. **文件大小限制**：站点地图文件（未压缩时）最大 50MB
3. **编码**：必须使用 UTF-8 编码
4. **位置**：通常位于 `/sitemap.xml` 或 `/sitemap_index.xml`
5. **放弃的标签**：Google 忽略 `<priority>` 和 `<changefreq>`，不需要包含
6. **更新时间**：内容变更后应及时更新站点地图
7. **程序化更新**：大型站点应考虑动态生成站点地图
