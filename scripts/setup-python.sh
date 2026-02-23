#!/usr/bin/env bash
# setup-python.sh — Create Python virtual environment and install dependencies
set -euo pipefail

BACKEND_DIR="${1:-.}/backend"

if [ ! -d "$BACKEND_DIR" ]; then
    echo "✗ Backend directory not found at $BACKEND_DIR"
    exit 1
fi

echo "=== Python Setup ==="
echo ""

# Create virtual environment
if [ ! -d "$BACKEND_DIR/.venv" ]; then
    echo "→ Creating virtual environment..."
    python3 -m venv "$BACKEND_DIR/.venv"
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi

# Install dependencies
if [ -f "$BACKEND_DIR/requirements.txt" ]; then
    echo "→ Installing Python packages..."
    "$BACKEND_DIR/.venv/bin/pip" install --quiet -r "$BACKEND_DIR/requirements.txt"
    echo "✓ Python packages installed"
fi

# Verify
echo ""
echo "Verification:"
"$BACKEND_DIR/.venv/bin/python" --version
"$BACKEND_DIR/.venv/bin/python" -m pytest --version 2>/dev/null && echo "✓ pytest ready" || echo "⚠ pytest not found"
echo ""
echo "✓ Python setup complete!"
