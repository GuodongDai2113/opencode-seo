# opencode SEO Plugin — AI Agent Instructions

This project is **100% AI-maintained**. All development, maintenance, updates, and improvements are performed exclusively by AI agents. No manual human intervention is expected.

## Core Rules

### Autonomous Git Workflow
- After any code change, documentation update, or project modification, automatically commit and push to GitHub.
- Commit message format: `<type>: <brief description>`
  - `feat:` — new features or commands
  - `fix:` — bug fixes or corrections
  - `docs:` — documentation changes
  - `refactor:` — code restructuring
  - `chore:` — tooling, config, or maintenance
- Always push immediately after committing (`git push`).
- Keep commits focused — one logical change per commit.

### AI-First Development
- All code, documentation, and configuration changes are made by AI. Never wait for human instructions on routine tasks.
- When a task is completed, verify it works (install script, file structure, etc.), commit, and push.
- If you discover improvements, implement them directly rather than suggesting them.

### Project Standards
- SKILL.md frontmatter must only contain recognized opencode fields: `name`, `description`, `license`, `compatibility`, `metadata` (string-to-string map).
- Skill names must match `^[a-z0-9]+(-[a-z0-9]+)*$` and align with their directory names.
- Chinese documentation uses `-zh` suffix filenames.
- The `install.ps1` and `install.sh` scripts must always be kept in sync.

### Quality Checks Before Committing
- Verify SKILL.md frontmatter validity
- Confirm all 25 skills are present
- Check install.ps1 and install.sh have matching logic
- Ensure no unnecessary files are tracked by git

## Reference
- GitHub: https://github.com/GuodongDai2113/opencode-seo
- Install: `.\install.ps1` (Windows) or `./install.sh` (Unix)
