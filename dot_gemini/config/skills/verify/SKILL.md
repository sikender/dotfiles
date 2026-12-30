---
name: verify
description: Run full `just verify` + visual UI check if UI files changed
---
1. Run `just verify` and confirm exit 0.
2. Check `git diff --name-only` for UI/Tauri/Mobile files; if present, run `ui-verifier`.
