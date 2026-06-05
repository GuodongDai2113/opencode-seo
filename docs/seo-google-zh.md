# Google API 命令

## 命令名称与用途

**命令：** `seo google <command> <url>`

Google API 命令提供对 Google 自身 SEO 数据的直接访问，包括 PageSpeed Insights、CrUX 现场数据、Search Console 搜索分析、URL 检查、GA4 自然流量、YouTube 视频数据和 Google Ads 关键词规划师。

## 使用方式

```
seo google pagespeed <url>                       # PSI Lighthouse + CrUX 现场数据
seo google crux <url>                            # 仅 CrUX 现场数据
seo google crux-history <url>                    # 25 周 CWV 趋势分析
seo google gsc <property>                        # Search Console 数据
seo google inspect <url>                         # URL 检查：索引状态
seo google inspect-batch <file>                  # 批量 URL 检查
seo google sitemaps <property>                   # GSC 站点地图状态
seo google index <url>                           # 提交 URL 到索引 API
seo google ga4 [property-id]                     # GA4 自然流量报告
seo google ga4-pages [property-id]               # 热门自然着陆页
seo google youtube <query>                       # YouTube 视频搜索
seo google youtube-video <id>                    # YouTube 视频详情
seo google nlp <url-or-text>                     # NLP 实体提取+情感+分类
seo google entities <url-or-text>                # 仅实体分析（用于 E-E-A-T）
seo google keywords <seed>                       # 关键词创意
seo google volume <keywords>                     # 搜索量查询
seo google entity <query>                        # 知识图谱实体检查
seo google safety <url>                          # Web Risk URL 安全检查
seo google quotas                                # 显示所有 API 的速率限制
```

## 参数说明

### 凭证层级

| 层级 | 检测 | 可用命令 |
|------|-----------|-------------------|
| **0**（API 密钥） | `api_key` 存在 | pagespeed、crux、crux-history、youtube、nlp |
| **1**（OAuth/SA） | + OAuth 令牌或服务账号 | 层级 0 + gsc、inspect、sitemaps、index |
| **2**（完整） | + `ga4_property_id` 已配置 | 层级 1 + ga4、ga4-pages |
| **3**（广告） | + `ads_developer_token` + `ads_customer_id` | 层级 2 + keywords、volume |

## 功能说明

### PageSpeed + CrUX

| 命令 | 说明 |
|---------|-------------|
| `pagespeed <url>` | 合并 Lighthouse 实验室数据 + CrUX 现场数据，移动和桌面双策略 |
| `crux <url>` | 仅 CrUX 现场数据（无 Lighthouse 运行），更快 |
| `crux-history <url>` | 25 周 CrUX 历史趋势，显示 CWV 改善、稳定或恶化 |

**CrUX 字段说明：**
- LCP 目标 <2.5s、INP 目标 <200ms、CLS 目标 <0.1
- INP 于 2024 年 3 月 12 日替代 FID，切勿引用 FID
- CLS 值从 CrUX 返回为字符串编码（如"0.05"）
- CrUX 404 = 流量不足，非认证错误

### Search Console

| 命令 | 说明 |
|---------|-------------|
| `gsc <property>` | 搜索分析：最近 28 天的点击、展示、CTR、排名 |
| `inspect <url>` | URL 检查：来自 Google 的真实索引状态 |
| `inspect-batch <file>` | 批量检查文件中的 URL（每站点每天 2000 次限制） |
| `sitemaps <property>` | 列出已提交的站点地图及状态、错误、警告 |

GSC 快速获胜检测：识别排名在 4-10 位且展示量高的查询。

### 索引 API

`index <url>` 通知 Google 有 URL 更新。适用于 JobPosting 和 BroadcastEvent/VideoObject 页面。每日配额：200 次发布请求。

### GA4 流量

| 命令 | 说明 |
|---------|-------------|
| `ga4 [property-id]` | 自然流量报告：日会话数、用户数、页面浏览量、跳出率、参与度 |
| `ga4-pages [property-id]` | 按会话排序的热门自然着陆页 |

默认 28 天，过滤至 Organic Search 渠道分组。

### YouTube（视频 SEO）

YouTube 提及具有最强的 AI 可见性相关性（0.737）。免费，仅需 API 密钥。

| 命令 | 说明 |
|---------|-------------|
| `youtube <query>` | 搜索 YouTube 视频：标题、频道、观看次数、点赞数、时长 |
| `youtube-video <id>` | 视频详情 + 标签 + 前 10 条评论 |

### NLP 内容分析

| 命令 | 说明 |
|---------|-------------|
| `nlp <url-or-text>` | 完整 NLP 分析：实体、情感、内容分类 |
| `entities <url-or-text>` | 仅实体提取（更快，更少配额） |

免费层级：每月 5000 次处理。需在 GCP 项目上启用结算。

### 关键词研究（Google Ads）

| 命令 | 说明 |
|---------|-------------|
| `keywords <seed>` | 从种子词生成关键词创意 |
| `volume <keywords>` | 查询特定关键词的搜索量 |

需要 Google Ads 开发者令牌和客户 ID（层级 3）。

## 报告

### `seo google report <type>`

生成专业 PDF 报告，含图表和分析。

| 类型 | 输出 |
|------|--------|
| `cwv-audit` | Core Web Vitals 审计：仪表盘、时间线、分布 |
| `gsc-performance` | Search Console 报告：查询表、快速获胜项 |
| `indexation` | 索引状态：覆盖度圆环图 |
| `full` | 综合 Google SEO 报告（所有章节） |

## 预期输出

- CWV 指标：红绿灯评分（良好 / 需改善 / 较差）
- 性能报告：含可排序列的表格
- 始终包含数据新鲜度说明
- 报告保存为 `GOOGLE-API-REPORT-{domain}.md`

## 使用示例

### 示例 1：PageSpeed 分析

```
seo google pagespeed https://www.example.com
```

输出：
- 移动端：性能评分 62/100；LCP 3.2s（需改善）、INP 180ms（良好）、CLS 0.15（需改善）
- 桌面端：性能评分 85/100；LCP 1.8s（良好）、INP 95ms（良好）、CLS 0.05（良好）
- 建议：优化首屏图片、消除阻塞渲染的资源、减少未使用的 CSS

### 示例 2：Search Console 查询

```
seo google gsc sc-domain:example.com
```

输出：
- 最近 28 天：点击 12,345（+5.2%）、展示 89,123（+3.1%）、平均 CTR 13.8%、平均排名 7.2
- 快速获胜项：5 个查询排名在 4-6 位且有高展示量
- 热门页面：/blog/guide（2,345 次点击）、/products（1,890 次点击）

## 注意事项

1. **设置前提**：需创建 Google Cloud 项目并配置 API 密钥和/或服务账号。运行 `/seo google setup` 获取分步说明
2. **Search Analytics 延迟**：数据有 2-3 天延迟
3. **速率限制**：PSI v5 每分钟 240 QPM 每天 25,000 QPD；GSC URL 检查每分钟 600 QPM 每站点每天 2,000 QPD
4. **CrUX 数据不可用**：低流量网站可能无 CrUX 数据，回退至 Lighthouse 实验室数据
5. **INP 替代 FID**：2024 年 3 月 12 日起 INP 替代 FID，所有 Chrome 工具中 FID 已于 2024 年 9 月 9 日完全移除
6. **索引 API 限制**：官方仅适用于 JobPosting 和 BroadcastEvent/VideoObject 页面，每日 200 次发布请求
