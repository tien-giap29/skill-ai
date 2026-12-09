#!/usr/bin/env bash
# Cài toàn bộ skill trong repo cho Claude Code, Codex, Gemini CLI, Antigravity + subagent cho Claude Code
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
for dest in "$HOME/.claude/skills" "$HOME/.codex/skills" "$HOME/.gemini/skills" "$HOME/.gemini/antigravity/skills"; do
  mkdir -p "$dest"
  cp -r "$DIR/skills/." "$dest/"
  echo "Đã cài $(ls "$DIR/skills" | wc -l) skill vào $dest"
done
mkdir -p "$HOME/.claude/agents"
cp "$DIR/agents/"*.md "$HOME/.claude/agents/"
echo "Đã cài $(ls "$DIR/agents" | wc -l) subagent vào $HOME/.claude/agents"
echo "Khởi động lại Claude Code / Codex / Gemini để nhận skill mới."
