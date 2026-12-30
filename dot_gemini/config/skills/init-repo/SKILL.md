---
name: init-repo
description: Bootstrap AGENTS.md, justfile, .agentignore, .env.test, and .agents/ in a repo
---
Detect the repo's stack (Rust/Tauri, TS/UI, Python, Go, Mobile) and DB/UI needs:
1. Copy `~/.gemini/config/templates/agentignore` to `.agentignore`.
2. Copy the matching `justfile.<stack>` from `~/.gemini/config/templates/` to `justfile`.
3. Create `.env.test` with safe local/testcontainer dummy defaults.
4. Create `.agents/mcp_config.json` with ONLY the needed project MCPs (e.g., Stitch for UI, Postgres/SQLite/Redis for DB) from `~/.gemini/config/templates/`.
5. Create a concise 20-line repo `AGENTS.md` with exact commands, folder map, and `specs/` layout.
