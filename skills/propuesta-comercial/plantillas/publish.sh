#!/usr/bin/env bash
# Publica la propuesta de Tu Asesor Financiero a GitHub Pages.
#   index.html              ← landing selector v1.0 vs v2.0
#   propuesta-v1.0.html     ← versión Esencial
#   propuesta-v2.0.html     ← versión Recomendada
#
# URL final:
#   https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/
#   https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/propuesta-v1.0.html
#   https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/propuesta-v2.0.html
#
# Uso:
#   cd "TU ASESOR FINANCIERO/"
#   ./publish.sh ["mensaje opcional de commit"]
#
# Idempotente: crea el repo si no existe, clona si no está local, actualiza si ya está.

set -euo pipefail

REPO_NAME="tu-asesor-financiero-propuesta"
REPO_OWNER="andreslinares-tech"
REPO_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}.git"
LIVE_URL="https://${REPO_OWNER}.github.io/${REPO_NAME}/"
DIR="$(cd "$(dirname "$0")" && pwd)"
SRC_INDEX="$DIR/index.html"
SRC_V1="$DIR/propuesta-v1.0-tu-asesor-financiero.html"
SRC_V2="$DIR/propuesta-v2.0-tu-asesor-financiero.html"
WORK_DIR="$DIR/.publish"

# 1. Validar sources
for f in "$SRC_INDEX" "$SRC_V1" "$SRC_V2"; do
  if [ ! -f "$f" ]; then
    echo "❌ No encuentro $f"
    exit 1
  fi
done

# 2. Crear repo si no existe (idempotente)
if ! gh repo view "${REPO_OWNER}/${REPO_NAME}" >/dev/null 2>&1; then
  echo "→ Creando repo público ${REPO_OWNER}/${REPO_NAME} ..."
  gh repo create "${REPO_OWNER}/${REPO_NAME}" \
    --public \
    --description "Propuesta comercial Tu Asesor Financiero × ALCONSULTING (mentoring 1 mes, 5 sesiones)" \
    >/dev/null
  echo "✓ Repo creado."
fi

# 3. Clonar si no existe localmente, o actualizar
if [ ! -d "$WORK_DIR/.git" ]; then
  echo "→ Clonando repo en .publish/ ..."
  rm -rf "$WORK_DIR" 2>/dev/null || true
  git clone "$REPO_URL" "$WORK_DIR" >/dev/null 2>&1 || {
    # Repo nuevo y vacío — inicializar
    mkdir -p "$WORK_DIR"
    cd "$WORK_DIR"
    git init -b main >/dev/null 2>&1
    git remote add origin "$REPO_URL"
  }
else
  echo "→ Actualizando repo público local ..."
  git -C "$WORK_DIR" pull --rebase >/dev/null 2>&1 || true
fi

# 4. Copiar HTMLs con nombres limpios
cp "$SRC_INDEX" "$WORK_DIR/index.html"
cp "$SRC_V1" "$WORK_DIR/propuesta-v1.0.html"
cp "$SRC_V2" "$WORK_DIR/propuesta-v2.0.html"

# 5. Detectar si hay cambios
cd "$WORK_DIR"
if [ -z "$(git status --porcelain)" ]; then
  echo "✓ Sin cambios — los docs ya están al día en producción."
  echo "🔗 $LIVE_URL"
  exit 0
fi

# 6. Commit + push
COMMIT_MSG="${1:-Update propuesta — $(date +'%Y-%m-%d %H:%M')}"
git add -A
git commit -m "$COMMIT_MSG" >/dev/null

# Setear branch main si es repo nuevo
git branch -M main 2>/dev/null || true
git push -u origin main >/dev/null 2>&1 || git push >/dev/null 2>&1

# 7. Activar GitHub Pages si es primera vez (idempotente)
PAGES_STATUS=$(gh api "repos/${REPO_OWNER}/${REPO_NAME}/pages" 2>/dev/null || echo "404")
if echo "$PAGES_STATUS" | grep -q "404\|Not Found"; then
  echo "→ Activando GitHub Pages ..."
  gh api -X POST "repos/${REPO_OWNER}/${REPO_NAME}/pages" \
    -f source[branch]=main \
    -f source[path]=/ \
    >/dev/null 2>&1 || echo "  (Pages ya activa o se activará automáticamente)"
fi

echo "✓ Publicado."
echo "🔗 Landing:    $LIVE_URL"
echo "🔗 v1.0:       ${LIVE_URL}propuesta-v1.0.html"
echo "🔗 v2.0:       ${LIVE_URL}propuesta-v2.0.html"
echo "   (GitHub Pages tarda ~30-60 segundos en propagar el cambio en el primer deploy)"
