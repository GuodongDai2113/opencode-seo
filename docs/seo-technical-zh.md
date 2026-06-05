# 技术 SEO 审计命令

## 命令名称与用途

**命令：** `seo technical <url>`

技术 SEO 审计命令对网站进行全面的技术层面分析，覆盖 9 大分类：可爬取性、可索引性、安全性、URL 结构、移动优化、Core Web Vitals（LCP/INP/CLS）、结构化数据、JavaScript 渲染和 IndexNow 协议。

## 使用方式

```
seo technical <url>
```

参数：
- `<url>`：待审计的目标网站完整 URL，必须以 `https://` 开头

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 是 | 待审计的目标网站完整 URL。例如：`https://www.example.com` |

## 功能说明

技术 SEO 审计覆盖以下 9 大分类：

### 1. 可爬取性（Crawlability）
- **robots.txt**：是否存在、是否有效、是否阻止了重要资源
- **XML 站点地图**：是否存在、是否在 robots.txt 中引用、格式是否有效
- **Noindex 标签**：有意的 vs 意外的设置
- **爬取深度**：重要页面是否在首页 3 次点击内可达
- **JavaScript 渲染**：关键内容是否需要 JS 执行
- **爬取预算**：大型网站（>1 万页）的效率

#### AI 爬虫管理
2025-2026 年，AI 公司积极爬取网络用于模型训练和 AI 搜索。需在 robots.txt 中管理以下 AI 爬虫：

| 爬虫 | 公司 | robots.txt 标识 | 用途 |
|---------|-------|-----------------|---------|
| GPTBot | OpenAI | `GPTBot` | 模型训练 |
| ChatGPT-User | OpenAI | `ChatGPT-User` | 实时浏览 |
| ClaudeBot | Anthropic | `ClaudeBot` | 模型训练 |
| PerplexityBot | Perplexity | `PerplexityBot` | 搜索索引 + 训练 |
| Bytespider | ByteDance | `Bytespider` | 模型训练 |
| Google-Extended | Google | `Google-Extended` | Gemini 训练（非搜索） |
| CCBot | Common Crawl | `CCBot` | 开放数据集 |

**关键区分：**
- 阻止 `Google-Extended` 防止 Gemini 训练使用，但不影响 Google 搜索索引或 AI Overviews
- 阻止 `GPTBot` 防止 OpenAI 训练，但不禁用 ChatGPT 通过浏览引用内容（`ChatGPT-User`）

### 2. 可索引性（Indexability）
- **规范标签**：自引用、不与 noindex 冲突
- **重复内容**：近似重复、参数 URL、www 与非 www
- **薄内容**：低于各类页面最低字数标准的页面
- **分页处理**：rel=next/prev 或加载更多模式
- **Hreflang**：多语言/多区域网站的正确配置
- **索引膨胀**：不必要的页面消耗爬取预算

### 3. 安全性（Security）
- **HTTPS**：强制实施、有效 SSL 证书、无混合内容
- **安全头**：Content-Security-Policy（CSP）、Strict-Transport-Security（HSTS）、X-Frame-Options、X-Content-Type-Options、Referrer-Policy
- **HSTS 预加载**：高安全性网站的预加载列表状态

### 4. URL 结构
- **整洁 URL**：描述性、连字符分隔、内容页无查询参数
- **层级结构**：逻辑文件夹结构反映网站架构
- **重定向**：无链式（最多 1 跳）、301 用于永久移动
- **URL 长度**：标记超过 100 字符的 URL
- **尾部斜杠**：使用一致

### 5. 移动优化
- **响应式设计**：viewport meta 标签、响应式 CSS
- **触摸目标**：最小 48x48px，间距 8px
- **字体大小**：最小 16px 基础字号
- **无横向滚动**
- **移动优先索引**：自 2024 年 7 月 5 日起 100% 完成，Google 仅使用移动版 Googlebot 爬取和索引所有网站

### 6. Core Web Vitals
- **LCP**（最大内容绘制）：目标 <2.5 秒
- **INP**（下次交互的延迟）：目标 <200ms（2024 年 3 月 12 日替代 FID）
- **CLS**（累计布局偏移）：目标 <0.1
- 使用第 75 百分位的真实用户数据评估

### 7. 结构化数据
- 检测 JSON-LD（首选）、Microdata、RDFa
- 对照 Google 支持的类型进行验证
- 详见 `seo-schema` 命令

### 8. JavaScript 渲染
- 检查内容是否在初始 HTML 中可见 vs 需要 JS 执行
- 识别客户端渲染（CSR）vs 服务端渲染（SSR）
- 标记可能导致索引问题的 SPA 框架（React、Vue、Angular）
- **关键指南（2025 年 12 月更新）**：规范标签、结构化数据、标题、元描述应在初始服务端渲染的 HTML 中提供，而非依赖 JS 注入

### 9. IndexNow 协议
- 检查站点是否支持 IndexNow（用于 Bing、Yandex、Naver）
- 推荐在非 Google 搜索引擎上实现更快的索引

## 预期输出

### 技术评分：XX/100

### 分类明细

| 类别 | 状态 | 评分 |
|----------|--------|-------|
| 可爬取性 | pass/warn/fail | XX/100 |
| 可索引性 | pass/warn/fail | XX/100 |
| 安全性 | pass/warn/fail | XX/100 |
| URL 结构 | pass/warn/fail | XX/100 |
| 移动优化 | pass/warn/fail | XX/100 |
| Core Web Vitals | pass/warn/fail | XX/100 |
| 结构化数据 | pass/warn/fail | XX/100 |
| JS 渲染 | pass/warn/fail | XX/100 |
| IndexNow | pass/warn/fail | XX/100 |

### 问题分类
- **严重问题（立即修复）**：如 HTTPS 未配置、关键资源被 robots.txt 阻止
- **高优先级（1 周内修复）**：如重复内容、薄内容、缺少规范标签
- **中优先级（1 个月内修复）**：如 URL 过长、分页配置不当
- **低优先级（待办项）**：如 IndexNow 未实施

## 使用示例

### 示例 1：审计小型企业网站

```
seo technical https://www.example-smallbiz.com
```

输出：
- 技术评分：65/100
- 可爬取性：通过 — robots.txt 正确配置
- 可索引性：警告 — 3 个页面缺少规范标签，2 个页面有重复内容
- 安全性：失败 — 缺少 HSTS 头，SSL 证书将在 30 天后过期
- URL 结构：通过 — 整洁、描述性的 URL
- 移动优化：通过 — 响应式设计就绪
- 严重问题：SSL 证书即将过期
- 高优先级：添加缺少的规范标签、删除重复内容

### 示例 2：审计电商网站

```
seo technical https://www.example-store.com
```

输出：
- 技术评分：52/100
- 可爬取性：警告 — robots.txt 阻止了 /images 目录
- JavaScript 渲染：警告 — 产品页面使用 CSR（Vue.js），可能影响索引
- Core Web Vitals：失败 — LCP 4.8s、INP 320ms、CLS 0.25
- 索引膨胀：发现 2000+ 个带参数的筛选 URL 被索引
- 严重问题：LCP 超过 4 秒，大量索引膨胀消耗爬取预算
- 高优先级：实施 SSR 或动态渲染、LCP 优化、处理筛选 URL

## 注意事项

1. **前提条件**：目标网站必须可公开访问
2. **Core Web Vitals 数据**：CrUX 数据仅对有一定流量的网站可用，小型网站可能无法获取真实用户数据
3. **API 集成**：如需获取真实 Google 数据（PageSpeed Insights、CrUX、Search Console），需配置 Google API 凭证
4. **DataForSEO 集成**：如果 DataForSEO 可用，可获取更深入的技术分析（状态码、页面时序、断链检查）
5. **AI 爬虫策略**：在阻止 AI 训练爬虫前请考虑 AI 可见性策略，阻止可能影响品牌曝光
6. **移动优先索引**：所有网站现在都是移动优先索引，移动版本的质量直接影响所有搜索引擎排名
