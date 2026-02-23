#!/usr/bin/env bash
# setup-git.sh — Configure git for first-time users
set -euo pipefail

echo "=== Git Configuration ==="
echo ""

# Check if git user.name is set
CURRENT_NAME=$(git config --global user.name 2>/dev/null || echo "")
if [ -z "$CURRENT_NAME" ]; then
    echo "Git needs to know your name (this appears on your saves)."
    read -rp "Enter your full name: " USER_NAME
    git config --global user.name "$USER_NAME"
    echo "✓ Name set to: $USER_NAME"
else
    echo "✓ Name already set: $CURRENT_NAME"
fi

echo ""

# Check if git user.email is set
CURRENT_EMAIL=$(git config --global user.email 2>/dev/null || echo "")
if [ -z "$CURRENT_EMAIL" ]; then
    echo "Git also needs your email address."
    read -rp "Enter your email: " USER_EMAIL
    git config --global user.email "$USER_EMAIL"
    echo "✓ Email set to: $USER_EMAIL"
else
    echo "✓ Email already set: $CURRENT_EMAIL"
fi

echo ""

# Set some sensible defaults
git config --global init.defaultBranch main
git config --global pull.rebase false

echo "✓ Git is configured and ready!"
