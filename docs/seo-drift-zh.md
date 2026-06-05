# SEO 漂移监控命令

## 命令名称与用途

**命令：** `seo drift baseline|compare|history <url>`

SEO 漂移监控命令类似于 Git 对 SEO 的管理——捕获 17 项 SEO 关键元素的基线，检测变更，跟踪随时间的回归变化。所有数据存储在本地 SQLite 数据库中。

## 使用方式

```
seo drift baseline <url>              # 捕获当前 SEO 状态作为基线快照
seo drift compare <url>               # 将当前页面状态与存储的基线比较
seo drift history <url>               # 显示变更历史
```

参数：
- `<url>`：待监控的目标页面 URL

## 参数说明

| 子命令 | 说明 |
|---------|-------------|
| `baseline <url>` | 捕获当前 SEO 状态基线。在部署前运行 |
| `compare <url>` | 将当前状态与最新基线比较。部署后运行检测回归 |
| `history <url>` | 显示该 URL 的所有基线和比较摘要 |

## 功能说明

### 捕获的元素

每个基线记录以下 SEO 关键元素：

| 元素 | 字段 | 来源 |
|---------|-------|--------|
| 标题标签 | `title` | `parse_html.py` |
| 元描述 | `meta_description` | `parse_html.py` |
| 规范 URL | `canonical` | `parse_html.py` |
| Robots 指令 | `meta_robots` | `parse_html.py` |
| H1 标题 | `h1`（数组） | `parse_html.py` |
| H2 标题 | `h2`（数组） | `parse_html.py` |
| H3 标题 | `h3`（数组） | `parse_html.py` |
| JSON-LD Schema | `schema`（数组） | `parse_html.py` |
| Open Graph 标签 | `open_graph`（字典） | `parse_html.py` |
| Core Web Vitals | `cwv`（字典） | `pagespeed_check.py` |
| HTTP 状态码 | `status_code` | `fetch_page.py` |
| HTML 内容哈希 | `html_hash`（SHA-256） | 计算所得 |
| Schema 内容哈希 | `schema_hash`（SHA-256） | 计算所得 |

### 比较规则（17 条规则，3 个严重级别）

| 级别 | 含义 | 响应时间 |
|-------|---------|---------------|
| **严重** | 破坏 SEO 的变更，可能造成流量损失 | 立即 |
| **警告** | 潜在影响，需要调查 | 1 周内 |
| **信息** | 仅供参考，可能是有意的 | 方便时审查 |

### 存储

所有数据存储在本地 SQLite 数据库中：
```
~/.cache/claude-seo/drift/baselines.db
```

数据表：
- **baselines**：捕获的快照，含所有 SEO 元素
- **comparisons**：差异结果，含触发的规则和严重级别

URL 规范化确保一致匹配：小写 scheme/host、去除默认端口（80/443）、排序查询参数、移除 UTM 参数、去除尾部斜杠。

### 跨技能集成

检测到漂移时，建议相应的专业技能：

| 发现 | 建议 |
|---------|----------------|
| Schema 被移除或修改 | 运行 `/seo schema <url>` 进行完整验证 |
| CWV 退化 | 运行 `/seo technical <url>` 进行性能审计 |
| 标题或元描述变更 | 运行 `/seo page <url>` 进行内容分析 |
| 规范标签变更或移除 | 运行 `/seo technical <url>` 进行可索引性检查 |
| 添加了 Noindex | 运行 `/seo technical <url>` 进行可爬取性审计 |
| H1/标题结构变更 | 运行 `/seo content <url>` 进行 E-E-A-T 审查 |
| OG 标签被移除 | 运行 `/seo page <url>` 进行社交分享分析 |
| 状态码变为错误 | 运行 `/seo technical <url>` 进行完整诊断 |

## 预期输出

### 基线命令输出
JSON，含基线 ID、时间戳、URL 和捕获元素摘要。

### 比较命令输出
JSON，含所有触发的规则、旧值/新值、严重级别和操作建议。

### 历史命令输出
JSON 数组，含时间戳和比较摘要（最新在前）。

比较后提供生成 HTML 报告的选项。

## 使用示例

### 示例 1：部署前后检查

```
# 部署前
seo drift baseline https://www.example.com

# 部署后
seo drift compare https://www.example.com
```

输出（比较）：
- 严重：规范标签从自引用变为指向不同 URL
- 警告：H2 标题从 5 个变为 3 个（可能内容被缩减）
- 信息：元描述从 155 字符变为 142 字符
- 建议：立即修复规范标签变更，检查内容是否完整

### 示例 2：调查流量下降

```
seo drift compare https://www.example.com/blog/post
seo drift history https://www.example.com/blog/post
```

输出：
- 比较发现：标题标签变更、元描述重写、Schema 被移除
- 历史显示：这些变更发生在 3 天前——与流量下降时间吻合
- 建议：还原标题标签、恢复元描述、重新添加 Schema、检查最近的 CMS 更新

## 注意事项

1. **安全措施**：所有 URL 抓取通过 `fetch_page.py` 执行，强制 SSRF 保护（阻止私有 IP、回环地址、保留范围、GCP 元数据端点）
2. **首次使用**：如果 URL 无基线，比较命令会提示先运行 `baseline`
3. **CWV 数据**：如果未配置 API 密钥，CWV 字段存储为 null，CWV 规则在比较时跳过
4. **多个基线**：使用最新的基线，除非指定了 `--baseline-id`
5. **SQLite 数据库**：首次使用自动创建
6. **状态码跟踪**：即使页面返回 4xx/5xx，仍然作为基线捕获（状态码本身就是跟踪字段）
