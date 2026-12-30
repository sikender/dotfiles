---
trigger: glob
globs: "*.py, pyproject.toml"
---
# Python Conventions
- Use `uv` for environments/execution (`uv run ...`) and `ruff` for linting + formatting.
- Use modern Python 3.12+ typing (`X | Y`, `collections.abc`, dataclasses/Pydantic) and `pytest` for TDD.
