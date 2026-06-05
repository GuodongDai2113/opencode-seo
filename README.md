# opencode SEO Plugin

25 SEO skills + 50 Python scripts for opencode. Full site audits, technical SEO, content quality (E-E-A-T), schema markup, AI Overviews/GEO, local SEO, backlinks, semantic clustering, and more.

## Quick Install

```powershell
# Windows
.\install.ps1

# macOS / Linux
chmod +x install.sh && ./install.sh
```

Restart opencode after installation.

## Usage

```text
seo audit <url>             Full website audit
seo technical <url>         Technical SEO (9 categories)
seo content <url>           E-E-A-T content quality
seo schema <url>            Schema markup detection & generation
seo sitemap <url>           Sitemap analysis
seo sitemap generate        Generate new sitemap
seo page <url>              Single-page deep analysis
seo images <url>            Image optimization
seo geo <url>               AI Overviews / GEO
seo local <url>             Local SEO (GBP, citations, reviews)
seo backlinks <url>         Backlink profile analysis
seo cluster <keyword>       SERP-based topic clustering
seo sxo <url>               Search Experience Optimization
seo google <url>            Google APIs (GSC, PSI, CrUX, GA4)
seo plan <type>             Strategic SEO planning
seo drift baseline <url>    Capture SEO baseline
seo drift compare <url>     Compare to stored baseline
seo ecommerce <url>         E-commerce SEO
seo hreflang <url>          International SEO
seo competitor-pages <url>  Competitor comparison pages
seo flow <stage> <topic>    FLOW framework prompts
seo maps <cmd> <args>       Maps intelligence
seo programmatic <url>      Programmatic SEO analysis
seo content-brief <topic>   Content brief generation
```

## What Gets Installed

| Path | Contents |
|------|----------|
| `~/.config/opencode/skills/seo-*` | 25 auto-discovered SEO skills (SKILL.md) |
| `~/.config/opencode/plugins/seo.js` | JS plugin (injects `$SEO_SCRIPTS` env var) |
| `~/.config/opencode/seo-scripts/` | 50 Python scripts for analysis |
| `~/.config/opencode/seo-schema/` | JSON-LD schema templates |
| `~/.config/opencode/seo-data/` | Google update reference data |

Scripts are accessible via `$env:SEO_SCRIPTS` (PowerShell) or `$SEO_SCRIPTS` (bash).

## Requirements

- Python 3.10+ for script execution
- Some scripts require API keys (Google, Moz, DataForSEO) — see individual skill docs

## Credits

Created by [AgriciDaniel](https://github.com/AgriciDaniel). Ported to opencode plugin format.

## License

MIT
