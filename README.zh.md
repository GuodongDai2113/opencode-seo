# opencode SEO 插件

为 opencode 提供 25 个 SEO 技能 + 50 个 Python 脚本。涵盖全站审计、技术 SEO、内容质量 (E-E-A-T)、Schema 标记、AI 概览/GEO、本地 SEO、外链分析、语义聚类等。

## 快速安装

```powershell
# Windows
.\install.ps1

# macOS / Linux
chmod +x install.sh && ./install.sh
```

安装后重启 opencode。

## 使用方式

```text
seo audit <url>             全站 SEO 审计
seo technical <url>         技术 SEO（9 大分类）
seo content <url>           E-E-A-T 内容质量分析
seo schema <url>            Schema 标记检测与生成
seo sitemap <url>           站点地图分析
seo sitemap generate        生成新站点地图
seo page <url>              单页深度分析
seo images <url>            图片优化
seo geo <url>               AI 概览 / GEO 优化
seo local <url>             本地 SEO（GBP、引文、评论）
seo backlinks <url>         外链画像分析
seo cluster <keyword>       基于 SERP 的主题聚类
seo sxo <url>               搜索体验优化
seo google <url>            Google API（GSC、PSI、CrUX、GA4）
seo plan <type>             策略性 SEO 规划
seo drift baseline <url>    捕获 SEO 基线
seo drift compare <url>     对比基线变化
seo ecommerce <url>         电商 SEO
seo hreflang <url>          国际 SEO / hreflang
seo competitor-pages <url>  竞品对比页面生成
seo flow <stage> <topic>    FLOW 框架提示词
seo maps <cmd> <args>       地图智能分析
seo programmatic <url>      程序化 SEO 分析
seo content-brief <topic>   内容简报生成
```

## 安装内容

| 路径 | 内容 |
|------|------|
| `~/.config/opencode/skills/seo-*` | 25 个自动发现的 SEO 技能 (SKILL.md) |
| `~/.config/opencode/plugins/seo.js` | JS 插件（注入 `$SEO_SCRIPTS` 环境变量） |
| `~/.config/opencode/seo-scripts/` | 50 个 Python 分析脚本 |
| `~/.config/opencode/seo-schema/` | JSON-LD Schema 模板 |
| `~/.config/opencode/seo-data/` | Google 算法更新参考数据 |

脚本可通过 `$env:SEO_SCRIPTS`（PowerShell）或 `$SEO_SCRIPTS`（bash）访问。

## 前提条件

- Python 3.10+（用于执行脚本）
- 部分脚本需要 API 密钥（Google、Moz、DataForSEO 等），详见各技能文档

## 致谢

原作者 [AgriciDaniel](https://github.com/AgriciDaniel)。移植为 opencode 插件格式。

## 许可证

MIT
