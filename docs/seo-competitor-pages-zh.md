# 竞品对比页命令

## 命令名称与用途

**命令：** `seo competitor-pages <url or generate>`

竞品对比页命令用于创建高转化率的对比页和替代方案页面，针对竞品意图关键词，使用准确、结构化的内容。支持三种页面类型：X vs Y 对比、替代方案列表、最佳工具合集。

## 使用方式

```
seo competitor-pages <url>                       # 分析现有对比页
seo competitor-pages generate [type]             # 生成新对比页模板
```

参数：
- `<url>`：现有对比页 URL（分析模式）
- `generate [type]`：生成模式，指定页面类型

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 分析模式 | 待分析的现有对比页 URL |
| `generate` | 生成模式 | 进入对比页生成流程 |
| `[type]` | 否 | 页面类型：vs / alternatives / best-of / comparison-table |

## 功能说明

### 四种页面类型

#### 1. "X vs Y" 对比页
- 两个产品/服务的直接头对头比较
- 平衡的功能特性逐项分析
- 明确的结论或建议及理由
- 目标关键词：`[产品 A] vs [产品 B]`

#### 2. "X 的替代方案" 列表页
- 特定产品/服务的替代方案列表
- 每个替代方案含简要总结、优缺点、最佳用例
- 目标关键词：`[产品] 替代方案`、`最佳 [产品] 替代方案`

#### 3. "最佳 [类别] 工具" 合集页
- 类别中顶级工具/服务的精选列表
- 清晰说明排名标准
- 目标关键词：`最佳 [类别] 工具 [年份]`、`顶级 [类别] 软件`

#### 4. 对比表页
- 多个产品的功能矩阵对比
- 如可交互，支持排序/筛选
- 目标关键词：`[类别] 对比`、`[类别] 对比表`

### 对比表生成

功能矩阵布局：

```
| 功能          | 你的产品 | 竞品 A | 竞品 B |
|----------------|:--------:|:--------:|:--------:|
| 功能 1        | ✅       | ✅       | ❌       |
| 功能 2        | ✅       | ⚠️ 部分  | ✅       |
| 定价（起价）  | $X/月    | $Y/月    | $Z/月    |
| 免费层级      | ✅       | ❌       | ✅       |
```

### 数据准确性要求
- 所有功能声明必须可从公开来源验证
- 定价必须为当前价格（含"截至 [日期]"说明）
- 更新频率：每季度或在竞品发布重大更新时
- 尽可能为每个竞品数据点链接来源

### Schema 标记推荐

#### Product + AggregateRating
```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "[产品名称]",
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "[评分]",
    "reviewCount": "[数量]",
    "bestRating": "5"
  }
}
```

#### SoftwareApplication（软件对比时）
```json
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "[软件名]",
  "applicationCategory": "[类别]",
  "offers": {
    "@type": "Offer",
    "price": "[价格]",
    "priceCurrency": "USD"
  }
}
```

#### ItemList（合集页）
```json
{
  "@context": "https://schema.org",
  "@type": "ItemList",
  "name": "最佳 [类别] 工具 [年份]",
  "numberOfItems": 10,
  "itemListElement": [
    { "@type": "ListItem", "position": 1, "name": "[产品]" }
  ]
}
```

### 关键词定位

| 模式 | 示例 |
|---------|---------|
| `[A] vs [B]` | "Slack vs Teams" |
| `[A] 替代方案` | "Figma 替代方案" |
| `最佳 [类别] 工具` | "最佳项目管理工具" |
| `[A] vs [B] 定价` | "HubSpot vs Salesforce 定价" |

### 转化优化布局

- **首屏**：简要对比总结 + 主要 CTA
- **对比表后**："免费试用你的产品"CTA
- **页面底部**：最终推荐 + CTA
- 竞品描述部分避免激进 CTA（降低信任度）

### 公正性指南

- **准确性**：所有竞品信息必须可公开验证
- **无诽谤**：绝不做出关于竞品的虚假或误导性声明
- **引用来源**：链接到竞品网站、评论网站或文档
- **及时更新**：竞品发布重大变化时审查和更新
- **披露关联**：清晰说明哪个产品是自家的
- **平衡展示**：诚实地承认竞品优势
- **定价准确性**：所有定价数据含"截至 [日期]"免责声明

## 预期输出

### 对比页模板
- `COMPARISON-PAGE.md`：可直接实施的页面结构，含各部分
- 功能矩阵表
- 内容大纲，含字数目标（最低 1,500 字）

### Schema 标记
- `comparison-schema.json`：Product/SoftwareApplication/ItemList JSON-LD

### 关键词策略
- 主要和次要关键词
- 相关长尾机会
- 与现有竞品页面的内容差距

## 使用示例

### 示例 1：生成 "X vs Y" 对比页

```
seo competitor-pages generate vs
```

输出：
- 页面类型："X vs Y" 对比
- 功能矩阵：6 个类别的 15 项功能对比
- Product Schema：含 AggregateRating 的双方 JSON-LD
- 关键词策略："Slack vs Teams"、"Slack vs Teams 功能对比"
- 字数目标：2,000-2,500 字
- 布局：摘要 → 功能对比表 → 定价对比 → 优劣势 → 最终推荐 → CTA

### 示例 2：分析现有对比页

```
seo competitor-pages https://www.example.com/slack-vs-teams
```

输出：
- 页面评分：68/100
- 问题：缺少 Schema 标记、功能对比表不够详细、缺少定价信息
- Schema 建议：添加 SoftwareApplication + AggregateRating JSON-LD
- 改进建议：增加定价对比行、添加用户评价来源、优化 CTA 位置

## 注意事项

1. **数据准确性**：所有竞品信息必须从公开来源验证，不猜测或虚假陈述
2. **无诽谤风险**：绝不做出关于竞品的虚假或误导性声明
3. **关联披露**：清晰标明哪个产品是自家的，遵守广告法规
4. **定期更新**：竞品发布重大变化时审查和更新页面（建议每季度）
5. **交叉链接**：相关对比页之间互相链接（如"A vs B"链接到"A vs C"）
6. **聚合评分标记**：仅在评论数量充足且评分有实际数据支持时才使用 AggregateRating
