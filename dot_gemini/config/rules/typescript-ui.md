---
trigger: glob
globs: "*.ts, *.tsx, package.json"
---
# TypeScript & UI Conventions
- Strict TypeScript (`noImplicitAny`, no `any`, no unsafe casts). Prefer discriminated unions over optional-field bags.
- Keep UI components minimal and uncluttered; separate state/logic hooks from presentation.
- Use Playwright (`npx playwright test`) for repeatable E2E/acceptance tests and `ui-verifier` for visual checks.
