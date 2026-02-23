#!/usr/bin/env bash
# guard-system.sh — PreToolUse hook for Bash commands
# Blocks dangerous commands that target outside the project directory.
# Allows all operations inside the project (git-tracked = recoverable).

set -euo pipefail

# Read the JSON input from stdin
INPUT=$(cat)

# Extract the command being run
COMMAND=$(echo "$INPUT" | jq -r '.tool_input.command // empty')

if [ -z "$COMMAND" ]; then
  exit 0
fi

# Block: sudo
if echo "$COMMAND" | grep -qE '(^|\s|;|&&|\|\|)sudo\s'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: sudo is not allowed. If you need elevated permissions, text Diego."}}'
  exit 2
fi

# Block: git push --force / -f
if echo "$COMMAND" | grep -qE 'git\s+push\s+.*(-f|--force)'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: Force push is not allowed. Use regular git push."}}'
  exit 2
fi

# Block: modifying shell config files
if echo "$COMMAND" | grep -qE '(~|/Users/[^/]+)/\.(zshrc|bashrc|bash_profile|profile)'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: Cannot modify shell config files. Text Diego if you need system changes."}}'
  exit 2
fi

# Block: accessing sensitive directories
if echo "$COMMAND" | grep -qE '(~|/Users/[^/]+)/\.(ssh|aws|gnupg)/'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: Cannot access sensitive directories (.ssh, .aws, .gnupg)."}}'
  exit 2
fi

# Block: piping curl/wget to shell
if echo "$COMMAND" | grep -qE '(curl|wget)\s.*\|\s*(bash|sh|zsh|eval)'; then
  echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":"Blocked: Cannot pipe downloaded content to a shell. Text Diego if you need to install something."}}'
  exit 2
fi

# Everything else is allowed
exit 0
