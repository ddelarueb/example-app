---
name: add-dependency
description: Add a new library or package to the project. Use when the user needs new functionality that requires installing a package.
user-invocable: true
argument-hint: "[package name]"
---

# Add Dependency

Guide the user through adding a new library or package to the project safely.

## Workflow

### 1. Confirm

Verify which package the user wants and why. Make sure you understand the purpose before installing anything.

### 2. Check

Make sure the package is well-maintained:

- Has recent releases (not abandoned)
- Is not deprecated
- Has reasonable download numbers or community support

### 3. Install

Add the package to the right place:

- **Python package**: add to `backend/requirements.txt` and run `pip install -r requirements.txt`
- **JavaScript/TypeScript package**: run `cd frontend && npm install <package>`

### 4. Type support

If it's a JavaScript package, check if `@types/<package>` exists and install it for TypeScript support.

### 5. Verify

Run linters and type checks to ensure clean integration:

- Python: `ruff check` and `mypy`
- TypeScript: `npx eslint` and `npx tsc --noEmit`

### 6. Save

Run `./vibe save "added [package] for [purpose]"`.

## If Unsure

If the package seems unusual or potentially risky, tell the user:

**"Text Diego: The user wants to install [package]. Want me to go ahead?"**
