#!/usr/bin/env bash
# Instala las skills del pack en ~/.claude/skills/
set -e

SRC="$(cd "$(dirname "$0")" && pwd)/skills"
DEST="$HOME/.claude/skills"

if [ ! -d "$SRC" ]; then
  echo "❌ No encuentro $SRC. ¿Estás corriendo el script desde la raíz del repo?"
  exit 1
fi

mkdir -p "$DEST"

echo "📦 Instalando skills en $DEST"
echo

for skill in "$SRC"/*/; do
  name=$(basename "$skill")
  if [ -d "$DEST/$name" ]; then
    echo "  ⚠️  $name ya existe — respaldando a $name.bak.$(date +%s)"
    mv "$DEST/$name" "$DEST/$name.bak.$(date +%s)"
  fi
  cp -R "$skill" "$DEST/"
  echo "  ✅ $name"
done

echo
echo "✨ Listo. Abrí Claude Code en cualquier proyecto y probá: /comercial-ghl"
