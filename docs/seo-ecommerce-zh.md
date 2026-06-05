# 电商 SEO 命令

## 命令名称与用途

**命令：** `seo ecommerce <url>`

电商 SEO 命令提供全面的产品页面优化、Google Shopping 竞品分析、Amazon 市场情报和 Product Schema 验证。可在无 DataForSEO 时进行页面级分析，集成 DataForSEO 后可获取实时购物数据和市场情报。

## 使用方式

```
seo ecommerce <url>                                  # 完整电商 SEO 分析
seo ecommerce products <keyword>                     # Google Shopping 竞品分析
seo ecommerce gaps <domain>                          # 关键词差距：自然 vs Shopping 可见性
seo ecommerce schema <url>                           # Product Schema 验证和增强
```

参数：
- `<url>`：待分析的产品页面或店铺 URL
- `<keyword>`：用于竞品分析的关键词

## 参数说明

| 子命令 | 说明 | 需要 DataForSEO？ |
|---------|-------------|-------------|
| `<url>` | 完整电商 SEO 分析 | 可选 |
| `products <keyword>` | Google Shopping 竞品分析 | 必需 |
| `gaps <domain>` | 自然 vs Shopping 关键词差距 | 必需 |
| `schema <url>` | Product Schema 验证和增强 | 否 |

## 功能说明

### 1. 产品页面分析（无需 DataForSEO）

**标题标签检查：**
- 包含主要产品关键词
- 包含品牌名
- 60 字符以内
- 格式：`[产品名] - [关键特性] | [品牌]`

**元描述检查：**
- 包含产品关键词 + 好处
- 包含价格或"起价 $XX"
- 有行动号召（立即购买、免费送货）
- 155 字符以内

**标题结构：**
- 单个 H1 匹配主要产品名
- H2 包含：特性、规格、评价、相关产品
- 产品变体间无重复 H1

**产品图片：**
- Alt 文本包含产品名 + 区分特征
- 文件名描述性（非 `IMG_001.jpg`）
- WebP 格式（JPEG 备用）
- 每产品至少 3 张图片（主图、细节、场景）
- 图片尺寸 >= 800px（Google Shopping 资格要求）

**内部链接：**
- 面包屑导航：首页 > 分类 > 子分类 > 产品
- 相关产品部分（交叉销售/追加销售）
- 链接回分类页，含关键词丰富的锚文本

**内容质量：**
- 独特产品描述（非制造商复制粘贴）
- 产品描述正文 >= 200 词
- 规格表存在（非仅散文）
- 用户评价在页面上（UGC 信号）

### 2. Google Shopping 情报（DataForSEO Merchant API）

**费用护栏（必需）：** 每次 Merchant API 调用前检查费用估算并获取用户确认。

**分析输出：**

#### 定价情报
- 价格分布：最小值、最大值、中位数、P25、P75
- 价格异常值（> 中位数 2 个标准差）
- 价格与评分相关性
- 货币归一化至 USD

#### 卖家格局
- 按列表数量排名的前 10 卖家
- 商家评分分布
- 免费送货普及率
- 新旧卖家比例

#### 产品列表质量
- 前列列表的标题关键词模式
- 平均评分和评论数量基准
- 每列表图片数量
- 可用性状态分布

### 3. Amazon 市场（DataForSEO）

跨市场情报，比较 Google Shopping 和 Amazon 数据。Amazon 端点始终需要用户批准。

**跨市场报告：**

| 指标 | Google Shopping | Amazon |
|--------|---------------|--------|
| 平均价格 | $ | $ |
| 中位数评分 | X.X | X.X |
| 平均评论数 | N | N |
| 顶级卖家份额 | % | % |
| 免费送货率 | % | % |

### 4. 市场关键词差距

识别自然排名和 Shopping 可见性之间的不匹配：

**差距类型：**

| 差距类型 | 含义 | 操作 |
|----------|---------|--------|
| **仅自然** | 有自然排名但无购物广告 | 创建 Google Merchant Center 信息流，在这些关键词上出价 |
| **仅购物** | 购物可见但自然排名弱/无 | 针对这些关键词创建内容（购买指南、对比页） |
| **两者并存** | 两个渠道均可见 | 优化：确保价格一致、增强 Schema |
| **均无** | 两个渠道均不可见 | 除非高搜索量，否则低优先级 |

### 5. Product Schema 增强

**Google Merchant 必填属性：**
```json
{
  "@type": "Product",
  "name": "",
  "image": [""],
  "description": "",
  "brand": { "@type": "Brand", "name": "" },
  "offers": {
    "@type": "Offer",
    "url": "",
    "priceCurrency": "USD",
    "price": "0.00",
    "availability": "https://schema.org/InStock",
    "seller": { "@type": "Organization", "name": "" }
  }
}
```

**推荐属性（增强富结果）：**
- `sku`、`gtin13`/`gtin14`/`mpn`、`aggregateRating`、`review`
- `color`、`material`、`size`、`shippingDetails`、`hasMerchantReturnPolicy`

**验证规则：**
1. `price` 必须为数字字符串，非 "$29.99"
2. `availability` 必须使用完整的 Schema.org URL 枚举
3. `image` 应为数组，包含 >= 1 个高分辨率图片 URL
4. `priceCurrency` 必须为 ISO 4217（USD、EUR、GBP）
5. `brand.name` 不能为空或 "N/A"
6. `priceValidUntil` 中的日期必须为 ISO 8601

**Schema 评分：**

| 完整性 | 评分 |
|-------------|-------|
| 所有必填字段 | 50/100 |
| + aggregateRating | 65/100 |
| + sku/gtin/mpn | 75/100 |
| + shippingDetails | 85/100 |
| + merchantReturnPolicy | 90/100 |
| + reviews（3+） | 100/100 |

## 预期输出

```
## 电商 SEO 报告：[URL 或关键词]

### 总体评分：XX/100

### 产品页面 SEO
- Schema 完整性：XX/100
- 标题与元描述：XX/100
- 图片优化：XX/100
- 内容质量：XX/100
- 内部链接：XX/100

### 市场情报（如 DataForSEO 可用）
- Google Shopping 列表：找到 N 个产品
- 价格范围：$XX - $XX（中位数：$XX）
- 顶级卖家：[名称]（XX% 市场份额）
- Amazon 对比：[可用/未检查]

### 首要建议
1. [严重] ...
2. [高] ...
3. [中] ...
```

## 使用示例

### 示例 1：分析产品页面

```
seo ecommerce https://www.example-store.com/product/laptop
```

输出：
- 产品 SEO 评分：62/100
- Schema 缺失：缺少 Offers、brand、gtin、shippingDetails
- 标题问题：标题 65 字符（超了 5 字符）、品牌名未在标题中
- 图片问题：3 张图片为 JPEG，Alt 文本仅为"laptop"
- 建议：添加完整 Product+Offer Schema、缩短标题、转换为 WebP、添加描述性 Alt 文本

### 示例 2：Google Shopping 竞品分析

```
seo ecommerce products "wireless headphones"
```

输出：
- Google Shopping 上找到 85 个产品列表
- 价格范围：$19.99 - $349.99（中位数：$79.99）
- 顶级卖家：Amazon（22%）、Best Buy（15%）、Walmart（12%）
- 价格差距：你的产品 $129.99 高于中位数但低于类似功能竞品
- 建议：突出独特功能证明价格溢价、优化标题模式

## 注意事项

1. **费用护栏**：Merchant API 每次调用前必须检查费用估算，Amazon 端点始终需要用户批准
2. **Schema 准确性**：价格属性必须为数字字符串（无货币符号），availability 必须使用完整枚举 URL
3. **图片尺寸要求**：Google Shopping 要求产品图片 >= 800px
4. **内容独特性**：产品描述不能直接复制制造商文案，必须为独特内容
5. **AI 生成图片标签**：如果产品图片由 AI 生成，Google Merchant Center 要求 IPTC DigitalSourceType 标签
6. **UCP 协议**：Google 正在推动 Universal Commerce Protocol，允许 AI 代理发现、协商和交易——建议关注其发展
