---
name: update-tooling
description: Update linters, type checkers, or dev dependencies. Use when tools need updating or new tools need to be added.
user-invocable: true
---

# Update Tooling

Update development tools (linters, type checkers, formatters) safely, one at a time.

## Workflow

### 1. Check current state

List current versions of all dev tools:

- `ruff`
- `mypy`
- `eslint`
- `prettier`
- `typescript`
- `vitest`

### 2. Identify updates

Check what updates are available for each tool.

### 3. Update one at a time

For each tool that has an update available:

1. **Update the version** in `requirements.txt` or `package.json`
2. **Install the update**
3. **Run linters, type checks, and tests**
4. **If anything breaks**: revert and tell the user:
   **"Text Diego: Updating [tool] from [old] to [new] broke [what]. Reverting."**
5. **If everything passes**: commit with `./vibe save "updated [tool] to [version]"`

### 4. Report

Summarize what was updated. For example:

- "Updated ruff from 0.4.0 to 0.5.0 — all tests pass."
- "Skipped updating eslint — the new version broke type checking. Diego should look at this."
