# FLOW 框架命令

## 命令名称与用途

**命令：** `seo flow <stage> <url or topic>`

FLOW 框架是一个基于证据的 SEO 运营模型，专为 AI 搜索时代设计。包含 41 个结构化 AI 提示词，分布在 5 个阶段：Find（发现）、Leverage（杠杆）、Optimize（优化）、Win（获胜）和 Local（本地）。每个分析都可以由结构化、有证据支持的 AI 提示词驱动，而非即兴查询。

> 框架和提示词 © Daniel Agrici, CC BY 4.0 — github.com/AgriciDaniel/flow

## 使用方式

```
seo flow                                      # 显示 FLOW 概览 + 阶段菜单
seo flow find [url|topic]                     # 发现阶段：关键词研究、差距分析、SERP 意图映射
seo flow leverage [url]                       # 杠杆阶段：外链策略、站外权威
seo flow optimize [url]                       # 优化阶段：基于上下文选择 2-3 个最相关提示
seo flow win [url]                            # 获胜阶段：BOFU、转化率、双表面评分卡
seo flow local [url]                          # 本地阶段：GBP 优化、元描述、标题标签、本地审计
seo flow prompts                              # 所有 41 个提示词的完整索引
seo flow sync                                 # 从 github.com/AgriciDaniel/flow 拉取最新提示词
```

参数：
- `<stage>`：阶段名称（find / leverage / optimize / win / local）
- `<url or topic>`：目标 URL 或主题

## 参数说明

| 子命令 | 说明 |
|---------|-------------|
| `flow` | 显示 FLOW 阶段概览 |
| `flow find <url或topic>` | 发现阶段：关键词研究、差距分析、SERP 意图映射（5 个提示词） |
| `flow leverage <url>` | 杠杆阶段：外链策略、站外权威（1 个提示词） |
| `flow optimize <url>` | 优化阶段：根据上下文选择 2-3 个最相关的提示词（共 21 个） |
| `flow win <url>` | 获胜阶段：BOFU、转化率、双表面评分卡（3 个提示词） |
| `flow local <url>` | 本地阶段：GBP 优化、元描述、标题标签、本地审计（11 个提示词） |
| `flow prompts` | 所有 41 个提示词的完整索引 |
| `flow sync` | 从 FLOW 仓库拉取最新的提示词文件 |

## 功能说明

### 编排逻辑

#### `/seo flow`（无子命令）
1. 读取 FLOW 框架参考文档
2. 显示 FLOW 阶段概览及每个阶段的一行描述
3. 询问：哪个阶段匹配用户当前情况？

#### `/seo flow find [url|topic]`
- 读取 `references/prompts/find/` 中的所有提示词文件
- 将每个提示词应用于 URL 或主题
- 交叉引用：如需更深的 SERP 聚类，参见 `/seo cluster <seed-keyword>`

**5 个提示词覆盖：**
1. 关键词发现和扩展
2. SERP 差距分析
3. 搜索意图映射
4. 内容差距识别
5. 机会优先级排序

#### `/seo flow leverage [url]`
- 读取 `references/prompts/leverage/` 中的文件
- 应用于 URL 的当前外链上下文
- 交叉引用：如需原始外链数据，参见 `/seo backlinks <url>`

**1 个提示词覆盖：**
1. 站外权威建设和外链策略

#### `/seo flow optimize [url]`
- 读取所有提示词文件名
- 读取先前的分析上下文（URL、行业垂直、对话中的任何先前技能输出）
- 选择 2-3 个最相关的提示词并仅加载这些文件
- 应用所选提示词；其他提示词可通过 `/seo flow prompts` 访问
- 交叉引用：如需完整的内容质量分析，参见 `/seo content <url>` 和 `/seo geo <url>`

**21 个提示词覆盖广泛主题：**
- 页面 SEO 优化（标题、元描述、标题结构）
- 技术 SEO 优化
- E-E-A-T 增强
- 内容重写改进
- AI 检测后续处理
- 转化率优化

**上下文匹配逻辑：**
1. **行业垂直**（SaaS → 页面 + 技术；本地 → 引文 + GBP；出版商 → E-E-A-T + 新鲜度）
2. **先前技能输出**（seo-technical 标记爬取问题 → 技术优化提示词；seo-content 标记 E-E-A-T 差距 → 内容优化提示词）
3. **URL 信号**（产品页 → 转化；博客 → 新鲜度 + 权威）

#### `/seo flow win [url]`
- 读取 `references/prompts/win/` 中的所有文件
- 将每个提示词应用于 URL 的转化和 BOFU 上下文
- 交叉引用：如需 SXO 角色评分，参见 `/seo sxo <url>`

**3 个提示词覆盖：**
1. BOFU 页面简报生成器
2. 转化审计提示词
3. 双表面内容评分卡（AI + 传统搜索）

#### `/seo flow local [url]`
- 读取 `references/prompts/local/` 中的所有文件
- 应用于 URL 的本地 SEO 上下文
- 交叉引用：如需完整的本地 SEO 分析，参见 `/seo local <url>` 和 `/seo maps [command]`

**11 个提示词覆盖：**
1. GBP 优化
2. 元描述优化
3. 标题标签优化
4-11. 各种本地审计工作流

#### `/seo flow prompts`
- 读取提示词索引文档
- 显示完整索引：所有 41 个提示词，含阶段、名称、触发条件

#### `/seo flow sync`
- 运行同步脚本
- 显示 JSON 摘要（文件新增、更新、未变更）
- 同步完成后显示归属声明

## FLOW 框架概览

FLOW 是一个基于证据的 SEO 运营模型，包含 4 个核心阶段 + 1 个本地扩展：

1. **Find（发现）**：识别机会。关键词研究、差距分析、SERP 意图映射、内容差距识别
2. **Leverage（杠杆）**：建立权威。外链策略、站外权威信号、品牌建设
3. **Optimize（优化）**：改善页面。页面 SEO、技术 SEO、E-E-A-T、内容质量
4. **Win（获胜）**：转化流量。BOFU 页面、转化率优化、双表面评分
5. **Local（本地）**：本地优化。GBP 优化、本地 Schema、引文管理

## 预期输出

```
框架和提示词 © Daniel Agrici, CC BY 4.0 — github.com/AgriciDaniel/flow

## FLOW 分析：[阶段]
### 主题/URL：[topic or url]

### 应用的提示词
[列出应用的提示词及其来源]

### 发现/建议
[基于提示词的结构化发现]

### 证据需求
[需要进一步验证或收集的证据]
```

## 使用示例

### 示例 1：发现阶段

```
seo flow find "project management software"
```

输出：
- 框架归属声明
- 应用的提示词：关键词发现、SERP 差距分析、搜索意图映射
- 发现：主要竞品为 Asana、Monday.com、ClickUp；SERP 主导页面类型为对比页；内容差距为缺少免费工具推荐和定价透明度
- 交叉引用建议：使用 `/seo cluster "project management software"` 进行 SERP 重叠聚类

### 示例 2：优化阶段

```
seo flow optimize https://www.example.com/service-page
```

输出：
- 基于上下文的提示词选择：行业垂直（SaaS）、先前分析（技术 SEO 标记加载时间问题）
- 选择的 2 个提示词：
  1. 页面 SEO 优化（标题重写、元描述改进）
  2. 技术 SEO 优化（CWV 改进建议）
- 建议：重写标题以包含主要关键词在前、元描述增加 CTA、优化 LCP 图片、推迟非关键 JS

### 示例 3：获胜阶段

```
seo flow win https://www.example.com/pricing
```

输出：
- 应用的提示词：BOFU 页面简报生成器、转化审计提示词、双表面评分卡
- BOFU 分析：定价页缺少社交证明、无紧迫性触发点、CTA 位置不佳
- 双表面评分：传统搜索 72/100、AI 搜索 55/100
- 建议：在定价表旁添加客户评价、添加时间限制优惠、将主要 CTA 移至首屏

## 注意事项

1. **归属要求**：每次 `/seo flow` 激活（任何子命令）输出前必须显示归属声明，不得省略或修改
2. **提示词选择**：优化阶段有 21 个提示词，每次只选择 2-3 个最相关的，避免信息过载
3. **文件同步**：如果提示词文件缺失，运行 `/seo flow sync` 从 FLOW 仓库拉取最新版本
4. **交叉引用**：FLOW 框架与所有其他 SEO 技能集成，每个阶段都会建议相应的专业技能
5. **证据基础**：FLOW 框架基于证据驱动的方法，所有建议应有数据或研究支持
6. **参考文档**：`references/bibliography.md` 包含所有引用研究的来源——在引用研究或统计数据时加载
