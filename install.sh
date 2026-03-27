#!/bin/bash
set -e

SKILLS_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

echo "Installing idea-counsel skills to $SKILLS_DIR..."

for dir in idea-counsel idea-counsel-contrarians idea-counsel-engineers idea-counsel-investors idea-counsel-outsiders idea-counsel-product-craft idea-counsel-users idea-counsel-visionaries; do
  cp -r "$dir" "$SKILLS_DIR/"
  echo "  ✓ $dir"
done

echo ""
echo "Done. Use /idea-counsel in Claude Code to get started."
