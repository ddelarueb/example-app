#!/usr/bin/env bash
# setup-node.sh — Install Node.js dependencies for the frontend
set -euo pipefail

FRONTEND_DIR="${1:-.}/frontend"

if [ ! -d "$FRONTEND_DIR" ]; then
    echo "✗ Frontend directory not found at $FRONTEND_DIR"
    exit 1
fi

echo "=== Node.js Setup ==="
echo ""

# Install dependencies
if [ ! -d "$FRONTEND_DIR/node_modules" ]; then
    echo "→ Installing Node packages (this may take a minute)..."
    (cd "$FRONTEND_DIR" && npm install --silent)
    echo "✓ Node packages installed"
else
    echo "✓ Node packages already installed"
fi

# Verify
echo ""
echo "Verification:"
node --version
(cd "$FRONTEND_DIR" && npx vitest --version 2>/dev/null) && echo "✓ vitest ready" || echo "⚠ vitest not found"
echo ""
echo "✓ Node.js setup complete!"
