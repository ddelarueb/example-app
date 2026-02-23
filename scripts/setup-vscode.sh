#!/usr/bin/env bash
# setup-vscode.sh — Configure VS Code settings for the project
set -euo pipefail

PROJECT_DIR="${1:-.}"

echo "=== VS Code Setup ==="
echo ""

# Create .vscode directory
mkdir -p "$PROJECT_DIR/.vscode"

# Write settings
cat > "$PROJECT_DIR/.vscode/settings.json" << 'SETTINGS'
{
  "editor.formatOnSave": true,
  "editor.defaultFormatter": "esbenp.prettier-vscode",
  "[python]": {
    "editor.defaultFormatter": "charliermarsh.ruff"
  },
  "python.defaultInterpreterPath": "./backend/.venv/bin/python",
  "typescript.tsdk": "./frontend/node_modules/typescript/lib",
  "files.exclude": {
    "**/__pycache__": true,
    "**/.mypy_cache": true,
    "**/.ruff_cache": true,
    "**/node_modules": true
  }
}
SETTINGS

echo "✓ VS Code settings written to $PROJECT_DIR/.vscode/settings.json"
echo ""

# Recommend extensions
echo "Recommended VS Code extensions:"
echo "  • Python (ms-python.python)"
echo "  • Ruff (charliermarsh.ruff)"
echo "  • ESLint (dbaeumer.vscode-eslint)"
echo "  • Prettier (esbenp.prettier-vscode)"
echo ""
echo "→ To install them, open VS Code and press Cmd+Shift+X, then search for each."
echo ""
echo "✓ VS Code setup complete!"
