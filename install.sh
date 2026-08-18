#!/usr/bin/env bash
# Установка скилла end-session для Claude Code
# Существующий SKILL.md не затирается — сохраняется резервная копия.
set -euo pipefail

DEST_DIR="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}/end-session"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$SCRIPT_DIR/skills/end-session/SKILL.md"

if [[ ! -f "$SRC" ]]; then
  echo "Не найден $SRC — запускайте скрипт из корня репозитория" >&2
  exit 1
fi

mkdir -p "$DEST_DIR"

if [[ -f "$DEST_DIR/SKILL.md" ]]; then
  BACKUP="$DEST_DIR/SKILL.md.bak.$(date +%Y%m%d%H%M%S)"
  cp "$DEST_DIR/SKILL.md" "$BACKUP"
  echo "Существующий скилл сохранён в: $BACKUP"
fi

cp "$SRC" "$DEST_DIR/SKILL.md"
chmod 644 "$DEST_DIR/SKILL.md"

echo "Установлено: $DEST_DIR/SKILL.md"
echo "Готово. В конце рабочей сессии используйте /end-session"
