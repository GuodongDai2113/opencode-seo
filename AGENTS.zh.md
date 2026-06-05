# opencode SEO 插件 — AI 代理指令

本项目 **100% 由 AI 维护**。所有开发、维护、更新和改进均由 AI 代理独立完成，无需人工干预。

## 核心规则

### 自主 Git 工作流
- 每次代码变更、文档更新或项目修改后，自动提交并推送到 GitHub。
- 提交信息格式：`<type>: <简短描述>`
  - `feat:` — 新功能或命令
  - `fix:` — 错误修复或修正
  - `docs:` — 文档变更
  - `refactor:` — 代码重构
  - `chore:` — 工具、配置或维护
- 提交后立即推送（`git push`）。
- 保持提交聚焦——每次提交一个逻辑变更。

### AI 优先开发
- 所有代码、文档和配置变更均由 AI 完成。常规任务无需等待人工指令。
- 任务完成后，验证其正确性（安装脚本、文件结构等），然后提交并推送。
- 如果发现改进点，直接实施而非仅提出建议。

### 项目标准
- SKILL.md 的 frontmatter 只能包含 opencode 认可的字段：`name`、`description`、`license`、`compatibility`、`metadata`（字符串映射）。
- Skill 名称必须符合 `^[a-z0-9]+(-[a-z0-9]+)*$` 且与目录名一致。
- 中文文档文件名使用 `-zh` 后缀。
- `install.ps1` 和 `install.sh` 脚本必须始终同步。

### 提交前质量检查
- 验证 SKILL.md frontmatter 有效性
- 确认所有 25 个 skill 均存在
- 检查 install.ps1 和 install.sh 逻辑一致
- 确保 Git 未跟踪无关文件

## 参考
- GitHub：https://github.com/GuodongDai2113/opencode-seo
- 安装：`.\install.ps1`（Windows）或 `./install.sh`（Unix）
