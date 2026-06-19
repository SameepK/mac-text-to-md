#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"
BIN_DIR="$HOME/.local/bin"
SERVICES_DIR="$HOME/Library/Services"
WORKFLOW_NAME="Convert to Markdown.workflow"

mkdir -p "$BIN_DIR"
mkdir -p "$SERVICES_DIR"

install -m 755 "$ROOT_DIR/scripts/text-to-md.sh" "$BIN_DIR/text-to-md"

if [ -d "$SERVICES_DIR/$WORKFLOW_NAME" ]; then
  rm -rf "$SERVICES_DIR/$WORKFLOW_NAME"
fi

cp -R "$ROOT_DIR/$WORKFLOW_NAME" "$SERVICES_DIR/"

echo "Installed text-to-md to $BIN_DIR/text-to-md"
echo "Installed service to $SERVICES_DIR/$WORKFLOW_NAME"
echo
echo "Next steps:"
echo "1. Open System Settings > Keyboard > Keyboard Shortcuts > Services"
echo "2. Enable \"Convert to Markdown\" under Text"
echo "3. Optional: assign a shortcut (e.g. Cmd+Shift+M)"
echo
echo "Usage:"
echo "- Select text in any app"
echo "- Right-click > Services > Convert to Markdown"
echo "- Or use your keyboard shortcut"
echo "- Choose where to save the .md file"
