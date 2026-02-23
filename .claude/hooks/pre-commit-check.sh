#!/usr/bin/env bash
# pre-commit-check.sh — PreToolUse hook for Bash commands
# Runs type checks (mypy + tsc) before git commits.
# Only triggers on commands containing "git commit".

set -euo pipefail

INPUT=$(cat)

COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if [ -z "$COMMAND" ]; then
  exit 0
fi

# Only trigger on git commit commands
if ! echo "$COMMAND" | grep -qE 'git\s+commit'; then
  exit 0
fi

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
ERRORS=""

# Run mypy on backend (if it exists)
if [ -d "$PROJECT_DIR/backend" ]; then
  if [ -f "$PROJECT_DIR/backend/.venv/bin/mypy" ]; then
    MYPY_OUTPUT=$("$PROJECT_DIR/backend/.venv/bin/mypy" "$PROJECT_DIR/backend/main.py" 2>&1) || {
      ERRORS="${ERRORS}Backend type check (mypy) failed:\n${MYPY_OUTPUT}\n\n"
    }
  fi
fi

# Run tsc on frontend (if it exists)
if [ -d "$PROJECT_DIR/frontend" ] && [ -d "$PROJECT_DIR/frontend/node_modules" ]; then
  TSC_OUTPUT=$(cd "$PROJECT_DIR/frontend" && npx tsc --noEmit 2>&1) || {
    ERRORS="${ERRORS}Frontend type check (tsc) failed:\n${TSC_OUTPUT}\n\n"
  }
fi

# If there were errors, block the commit
if [ -n "$ERRORS" ]; then
  echo "{\"hookSpecificOutput\":{\"hookEventName\":\"PreToolUse\",\"permissionDecision\":\"deny\",\"permissionDecisionReason\":\"Type checks failed. Fix these errors before committing:\\n${ERRORS}\"}}"
  exit 2
fi

exit 0
