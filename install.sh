#!/usr/bin/env bash
# Установка скилла trust-check (S.T.)
set -e
DIR="${1:-$HOME/.claude/skills/trust-check}"
mkdir -p "$DIR"
cp -R "$(dirname "$0")/skills/trust-check/." "$DIR/"
chmod +x "$DIR/scripts/"*.py 2>/dev/null || true
echo "Установлено в $DIR"
python3 "$DIR/scripts/trust_check.py" --demo >/dev/null && echo "Проверка пройдена"
