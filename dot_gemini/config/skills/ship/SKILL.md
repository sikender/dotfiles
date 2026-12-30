---
name: ship
description: Verify, clean commits, open draft PR via gh, and watch CI (max 2 auto-fixes)
---
1. Run `/verify` and confirm exit 0.
2. Ensure `specs/` is updated for any shipped behavior changes.
3. Push branch and open/update a draft PR via `gh pr create --draft --fill` (or `gh pr view`).
4. Run `gh run watch --exit-status`. If CI fails, inspect `gh run view --log-failed`, fix, and push—strictly capped at 2 auto-fix attempts before stopping and reporting to the user.
