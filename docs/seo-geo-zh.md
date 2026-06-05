# AI 搜索优化命令

## 命令名称与用途

**命令：** `seo geo <url>`

AI 搜索优化命令（GEO — Generative Engine Optimization）针对 AI 驱动的搜索体验进行优化，包括 Google AI Overviews（AI 概览）、ChatGPT 搜索、Perplexity 等平台。分析内容的可引用性、结构可读性、实体清晰度、品牌提及信号和 llms.txt 合规性。

## 使用方式

```
seo geo <url>
```

参数：
- `<url>`：待分析的完整页面 URL，必须以 `https://` 开头

## 参数说明

| 参数 | 必填 | 说明 |
|------|------|------|
| `<url>` | 是 | 待分析的目标页面完整 URL。例如：`https://www.example.com/article` |

## 功能说明

### 核心原则

Google 的官方立场：**"为生成式 AI 搜索优化，从 Google 的角度看仍然是 SEO。AEO 和 GEO 只是同一项工作的重新包装。"** 优化信号（可引用性、归因、标题层级、新鲜度）是应用于 AI 搜索界面的 SEO 基础。

### 关键统计数据

| 指标 | 数值 | 来源 |
|--------|-------|--------|
| AI Overviews 覆盖 | 200+ 国家 15 亿用户/月 | Google |
| AI Overviews 查询覆盖率 | 50%+ 全部查询 | 行业数据 |
| AI 引荐会话增长 | 527%（2025 年 1-5 月） | SparkToro |
| ChatGPT 周活跃用户 | 9 亿 | OpenAI |
| Perplexity 月查询 | 5 亿+ | Perplexity |

### 五大分析维度

#### 1. 可引用性评分（25%）

**最佳引用段落长度：134-167 词**

**强信号：**
- 清晰、可引用的含具体事实/统计的句子
- 自包含的答案块（无需上下文即可提取）
- 段落前 40-60 词内的直接答案
- 标注具体来源的声明
- 遵循"X 是..."或"X 指的是..."模式的定义
- 其他地方未见的独特数据点

**弱信号：**
- 模糊、笼统的陈述
- 无证据的观点
- 埋藏的结论
- 无具体数据点

#### 2. 结构可读性（20%）

**92% 的 AI Overviews 引用来自排名前 10 的页面**，但 47% 来自排名第 5 之后的页面，表明 AI 采用不同的选择逻辑。

**强信号：**
- 清晰的 H1→H2→H3 标题层级
- 基于问题的标题（匹配查询模式）
- 短段落（2-4 句）
- 用于比较数据的表格
- 用于步骤或多项内容的排序/无序列表
- 清晰问答格式的 FAQ 部分

#### 3. 多模态内容（15%）

含多模态元素的内容选择率提高 **156%**。

**检查项：**
- 文本 + 相关图片
- 视频内容（嵌入或链接）
- 信息图和图表
- 交互元素（计算器、工具）
- 支持媒体的结构化数据

#### 4. 权威性与品牌信号（20%）

**品牌提及与 AI 可见性的相关性是反链的 3 倍以上。**

| 信号 | 与 AI 引用的相关性 |
|--------|------------------------------|
| YouTube 提及 | ~0.737（最强） |
| Reddit 提及 | 高 |
| Wikipedia 存在 | 高 |
| LinkedIn 存在 | 中 |
| 域名评分（反链） | ~0.266（弱） |

#### 5. 技术可访问性（20%）

**AI 爬虫不执行 JavaScript。** 服务端渲染至关重要。

**检查项：**
- SSR vs 纯客户端内容
- robots.txt 中的 AI 爬虫访问
- llms.txt 文件存在和配置
- RSL 1.0 许可条款

### AI 爬虫检测

检查 robots.txt 中的以下 AI 爬虫：

| 爬虫 | 所有者 | 用途 |
|---------|-------|---------|
| GPTBot | OpenAI | ChatGPT 网络搜索 |
| OAI-SearchBot | OpenAI | OpenAI 搜索功能 |
| ChatGPT-User | OpenAI | ChatGPT 浏览 |
| ClaudeBot | Anthropic | Claude 网络功能 |
| PerplexityBot | Perplexity | Perplexity AI 搜索 |
| CCBot | Common Crawl | 训练数据（常被阻止） |
| Bytespider | ByteDance | 抖音/抖音 AI |
| cohere-ai | Cohere | Cohere 模型 |

### llms.txt 标准

位置：`/llms.txt`（域名根目录）

格式：
```
# 网站标题
> 简短描述

## 主要章节
- [页面标题](url): 描述

## 可选：关键事实
- 事实 1
- 事实 2
```

### 平台特定优化

| 平台 | 关键引用来源 | 优化重点 |
|----------|---------------------|-------------------|
| Google AI Overviews | 前 10 排名页面（92%） | 传统 SEO + 段落优化 |
| ChatGPT | Wikipedia（47.9%）、Reddit（11.3%） | 实体存在、权威来源 |
| Perplexity | Reddit（46.7%）、Wikipedia | 社区验证、讨论 |
| Bing Copilot | Bing 索引、权威网站 | Bing SEO、IndexNow |

## 预期输出

生成 `GEO-ANALYSIS.md`，包含：

1. **GEO 就绪度评分：XX/100**
2. **平台细分**（Google AIO、ChatGPT、Perplexity 评分）
3. **AI 爬虫访问状态**（允许/阻止的爬虫）
4. **llms.txt 状态**（存在、缺失、建议）
5. **品牌提及分析**（Wikipedia、Reddit、YouTube、LinkedIn 存在情况）
6. **段落级可引用性**（识别 134-167 词的最佳引用块）
7. **服务端渲染检查**（JavaScript 依赖分析）
8. **前 5 个最高影响变更**
9. **Schema 建议**（提升 AI 发现性）
10. **内容重格式化建议**（需要重写的特定段落）

## 使用示例

### 示例 1：分析文章页面

```
seo geo https://www.example.com/blog/ai-trends
```

输出：
- GEO 就绪度评分：55/100
- Google AIO 评分：62/100、ChatGPT：45/100、Perplexity：48/100
- 问题：段落过长（平均 200+ 词）、无定义性开头语句、缺少统计数据的引用块、无 llms.txt
- 速赢项：在前 60 词添加"什么是 AI 趋势"定义、创建 134-167 词的自包含答案块、添加基于问题的 H2 标题

### 示例 2：分析品牌页面

```
seo geo https://www.example-brand.com
```

输出：
- GEO 就绪度评分：72/100
- 强项：清晰的 H1-H2 层级、丰富的结构化数据、品牌实体明确
- 弱项：Wikipedia 无条目、YouTube 频道未关联品牌关键词、缺少 llms.txt
- 高影响力建议：创建 Wikipedia 条目、在 YouTube 发布品牌关键词相关内容、添加 llms.txt

## 注意事项

1. **AI 爬虫策略**：允许 GPTBot、OAI-SearchBot、ClaudeBot、PerplexityBot 以获得 AI 搜索可见性；可根据需要阻止 CCBot 和训练爬虫
2. **品牌提及 > 反链**：Ahrefs 对 75000 个品牌的研究显示，品牌提及与 AI 引用的相关性（0.664）远超传统反链（0.266）
3. **llms.txt 状态**：目前缺少 llms.txt 不会影响排名，但有助于 AI 系统更好地解析内容结构
4. **平台差异化**：仅 11% 的域名同时被 ChatGPT 和 Google AI Overviews 引用——跨平台优化至关重要
5. **数据来源**：如需实时 AI 可见性数据（ChatGPT 爬虫返回什么、LLM 提及跟踪），建议安装 DataForSEO 扩展
