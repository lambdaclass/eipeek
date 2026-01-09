#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE_LINE="source \"$SCRIPT_DIR/eipeek.sh\""

# Detect shell config file
if [[ -n "$ZSH_VERSION" ]] || [[ "$SHELL" == *"zsh"* ]]; then
  CONFIG_FILE="$HOME/.zshrc"
else
  CONFIG_FILE="$HOME/.bashrc"
fi

# Check if already installed
if grep -q "eipeek.sh" "$CONFIG_FILE" 2>/dev/null; then
  echo "eipeek is already installed in $CONFIG_FILE"
  exit 0
fi

# Add source line
echo "" >> "$CONFIG_FILE"
echo "# eipeek - Ethereum Improvement Proposal utilities" >> "$CONFIG_FILE"
echo "$SOURCE_LINE" >> "$CONFIG_FILE"

echo "Installed eipeek to $CONFIG_FILE"
echo "Run 'source $CONFIG_FILE' or restart your terminal to use it."
