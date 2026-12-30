# Global Engineering Operating Contract

## 1. Size Router (Avoid Over-Ceremony)
- **Small task / bugfix (1–2 files, clear scope):** Skip Spec Kit and Architect. Go straight to Red/Green TDD (`failing test → minimal fix → just verify`).
- **Feature / architectural change:** Run the full pipeline:
  1. **Spec Kit (`specify → plan → tasks`):** Propose concrete defaults for minor gaps; only block on architectural ambiguity. Pause for `/plan` review.
  2. **Architect Critique:** Run the `architect` subagent on the spec/plan before writing code or tests.
  3. **Locked Acceptance Tests:** Generate contract/E2E tests from `specs/` (using real testcontainers/Playwright where applicable). These tests are **read-only** during implementation—never weaken assertions or mock real dependencies to make them pass; stop and ask if the spec is wrong.
  4. **Red/Green TDD:** Implement task-by-task (`failing unit test → minimal pass → refactor`).
- **UI Layout Carve-Out:** Pure visual/layout work uses `Google Stitch → Implement → ui-verifier (/browser or computer-use)` instead of brittle unit tests.

## 2. Verification & Circuit Breaker
- Never declare work done until `just verify` exits 0 (and `ui-verifier` passes for UI/Tauri/Mobile changes).
- **3-Attempt Circuit Breaker:** If the same error or test fails 3 times, stop editing. Output a concise diagnostic summary (hypothesis, evidence, minimal next step) and wait.

## 3. Git, Docker, CI & Secrets
- Create a feature branch (`feat/...`, `fix/...`) before editing `main`. Make atomic checkpoint commits.
- Keep `specs/` synced as living docs.
- Use `gh` CLI for GitHub (never GitHub MCP). Watch CI via `gh run watch` only during `/ship` (max 2 auto-fix attempts).
- Use Docker/testcontainers freely for local DBs and tests. Never run `docker system prune`, `git push --force`, `git reset --hard`, or drop prod schemas.
- **Hard Secret Block:** Never read, print, or log `.env`, `*.pem`, or `*.key`. Use `.env.example` for docs and `.env.test` (dummy local values) for test runs.
- Query `context7` for library docs. Report only changed `file:line`, verification results, and open risks.
- Branch naming: `feat/<slug>`, `fix/<slug>`, `chore/<slug>` (never commit directly to `main`).
- Commits: Use Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`, `docs:`, `chore:`), imperative mood, concise subject (<72 chars). Keep WIP checkpoints atomic; squash/clean on `/ship` via PR merge.
