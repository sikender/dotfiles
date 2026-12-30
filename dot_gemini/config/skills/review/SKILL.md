---
name: review
description: Run adversarial read-only diff audit + spec drift check
---
Spawn the `reviewer` subagent to audit `git diff main...HEAD` against `specs/`. Present findings grouped by severity (Blocker / Warning / Nit).
