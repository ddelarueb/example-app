#!/usr/bin/env bash
# auto-lint.sh — PostToolUse hook for Write|Edit
# Automatically formats files after Claude writes or edits them.
# Runs async so it doesn't block Claude.

set -euo pipefail

INPUT=$(cat)

# Extract the file path from the tool input
FILE_PATH=$(echo "$INPUT" | jq -r '.tool_input.file_path // .tool_input.file // empty')

if [ -z "$FILE_PATH" ]; then
  exit 0
fi

# Find the project root (look for .claude/ directory)
PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"

# Python files: run ruff
if [[ "$FILE_PATH" == *.py ]]; then
  if command -v ruff &>/dev/null; then
    ruff format "$FILE_PATH" 2>/dev/null || true
    ruff check --fix "$FILE_PATH" 2>/dev/null || true
  elif [ -f "$PROJECT_DIR/backend/.venv/bin/ruff" ]; then
    "$PROJECT_DIR/backend/.venv/bin/ruff" format "$FILE_PATH" 2>/dev/null || true
    "$PROJECT_DIR/backend/.venv/bin/ruff" check --fix "$FILE_PATH" 2>/dev/null || true
  fi
fi

# TypeScript/TSX/JavaScript files: run prettier and eslint
if [[ "$FILE_PATH" == *.ts || "$FILE_PATH" == *.tsx || "$FILE_PATH" == *.js || "$FILE_PATH" == *.jsx ]]; then
  FRONTEND_DIR="$PROJECT_DIR/frontend"
  if [ -d "$FRONTEND_DIR/node_modules" ]; then
    (cd "$FRONTEND_DIR" && npx prettier --write "$FILE_PATH" 2>/dev/null || true)
    (cd "$FRONTEND_DIR" && npx eslint --fix "$FILE_PATH" 2>/dev/null || true)
  fi
fi

exit 0
