#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VSCODE_DIR="$SCRIPT_DIR/vscode"
EXTENSIONS_DIR="$HOME/.vscode/extensions"

echo "Installing Sydney VSCode extension..."

cd "$VSCODE_DIR"
npm install

mkdir -p "$EXTENSIONS_DIR"
ln -sfn "$VSCODE_DIR" "$EXTENSIONS_DIR/sydney-lang"

echo "Done. Restart VSCode to activate."
echo "  Linked: $EXTENSIONS_DIR/sydney-lang -> $VSCODE_DIR"
