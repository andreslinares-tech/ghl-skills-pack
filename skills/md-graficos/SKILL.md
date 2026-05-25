---
name: md-graficos
description: >
  Toma un archivo .md y le inyecta estética visual prolija tipo Claude.ai
  artifact: convierte bloques mermaid, descripciones de flows y tablas que
  serían más claras como diagrama, en SVG inline self-contained (sin Tailwind,
  sin JS, sin fonts externas) embebidos directo dentro del .md. Opcionalmente
  genera un .html standalone en `_diagramas/` para presentación client-facing.
  NO hace preguntas — ejecuta directo. Activar cuando Andrés diga: "/md-graficos",
  "armale gráficos a este .md", "pasale md-graficos a [archivo]", "convertí los
  mermaid a SVG", "dale estética visual a este .md", "hacelo bonito como Claude.ai",
  "transformá este .md en artifact".
---

# md-graficos — Inyectar estética visual prolija a un .md

Skill rápido. Toma un `.md` y lo deja con visuales artifact-quality, **sin preguntas**.

## Regla de oro

**NO PREGUNTES NADA.** Andrés explícitamente pidió bypass del AskUserQuestion. Si hay ambigüedad real, asumí los defaults de abajo y arrancá.

Si no podés determinar el target `.md`, preguntá UNA sola vez "¿qué archivo?" y nada más.

## Cuándo activarse

- `/md-graficos <ruta.md>` → procesa ese archivo
- `/md-graficos` (sin arg) → procesa el último `.md` mencionado o editado en la conversación
- "armale gráficos a este .md"
- "pasale md-graficos a [archivo]"
- "convertí los mermaid de este .md a SVG / artifact"
- "dale estética visual a este .md"
- "hacelo bonito como Claude.ai"
- "transformá este .md en artifact"

## Pipeline interno (ejecutar en este orden)

### 1. Escanear el .md

Detectá visuales upgradeables:
1. **Bloques ` ```mermaid `** → candidatos #1 a reemplazo SVG
2. **Listas/descripciones de flows** ("Lead → bot → ...") → candidatos a diagrama nuevo
3. **Tablas con relaciones jerárquicas o categorías paralelas** → candidatos a grid de cards
4. **Listas numeradas de etapas/pasos** → candidatos a stepper visual

**No toques:**
- Tablas de datos puras (referencia/lookup)
- Bullets simples explicativos
- Code blocks reales
- Frontmatter, links, blockquotes

### 2. Generar SVG inline self-contained

**Restricciones técnicas (NO violarlas):**
- Sin Tailwind, sin classes CSS — todo via attributes (`fill=`, `stroke=`, `font-family=`)
- Sin JS, sin `<script>`, sin `<style>` — GitHub sanitizer los descarta
- Fonts solo del system stack:
  - Sans: `-apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif`
  - Serif (italic intros): `Georgia, 'Times New Roman', serif`
- `viewBox` escalable + `width="100%"` para responsive
- `role="img"` + `aria-label="..."` para accesibilidad
- Wrapping: `<div align="center">` con líneas en blanco arriba y abajo

### 3. Paleta default (dark designer muted)

| Categoría | Fill | Stroke | Texto principal | Texto secundario |
|---|---|---|---|---|
| Entrada / neutro | `#2D3748` | `#4A5568` | `#E5E7EB` | `#9CA3AF` |
| Hub / orquestador | `#5B3FA8` | `#8B6FD8` | `#FFFFFF` | `#D6BCFA` |
| Cat 1 (teal) | `#1F4E47` | `#2D8074` | `#E2F4F0` | `#9DCFC4` |
| Cat 2 (red/brown) | `#5A2A21` | `#A04A38` | `#F5DCD2` | `#E0AC9D` |
| Cat 3 (mustard) | `#5C4A1C` | `#A88835` | `#F5E5C2` | `#D6BC7C` |
| Cat 4 (magenta) | `#5A2A47` | `#9F4A7E` | `#F5D8E8` | `#D9A6C5` |
| Persona / responsable | `#1E3A5F` | `#2D5A8E` | `#D6E4F4` | `#9CB6D6` |
| Footer / agregador | `#3D4452` | `#5A6478` | `#E5E7EB` | `#9CA3AF` |
| Conector | stroke `#4A5568`, stroke-width `1.2` | | | |

### 4. Layout standards

- Canvas típico: `1080 × 740` para 4 columnas + 2-3 filas
- Cards: `rx="12" ry="12"` estándar, `rx="14"` para hub/footer
- Card estándar: 240w × 100-120h
- Card hub central: 420w × 76h
- Card entry: 360w × 62h
- Footer agregador: 996w × 64h (full width del grid)
- Gap entre columnas: 12px · Margen lateral: 42px
- 4 columnas → centros en x=162 / 414 / 666 / 918

### 5. Tipografía dentro del SVG

- Intro serif italic: `font-family="Georgia, 'Times New Roman', serif"` `font-style="italic"` `font-size="14"` `fill="#9CA3AF"`
- Subtítulo sans bold: `font-weight="600"` `font-size="15-16"` `fill="#E5E7EB"`
- Card title: `font-weight="600"` `font-size="15"` `fill="<paleta>"`
- Card body: `font-size="12"` `fill="<secundario>"`
- Multi-línea: separar con `<text>` aparte (no `<tspan>`) para control fino del leading

### 6. Standalone HTML (opcional)

**Solo si el usuario pidió** "y también para mostrar al cliente" / "versión client-facing" / "para presentar":
- Crear `_diagramas/<nombre-descriptivo>.html` (crear el directorio si no existe)
- Stack: Tailwind CDN + Geist (Google Fonts) + lucide-icons
- Reusa la paleta de arriba pero con interactividad (hover states, glow violet en hub)
- Single page, fondo `bg-[#0a0a0b]`, max-width `6xl`
- Linkear desde el `.md` con `[ver versión interactiva](./_diagramas/x.html)`

Si NO pidió eso, NO lo generes. Solo reemplazo dentro del `.md`.

## Patrones de visualización por tipo de contenido

| Tipo de contenido detectado | Patrón SVG |
|---|---|
| Flow con ramificación (entrada → hub → N rutas → agregador) | Vertical: entrada → hub → grid N cols → personas → footer |
| Jerarquía (parent → children) | Árbol: parent arriba centrado, hijos en grid abajo |
| Pipeline por zonas/fases | Horizontal con N subgrupos, cada uno con sus etapas verticales adentro |
| Comparación de opciones paralelas | Grid de N columnas con cards iguales, sin conectores, header encima |
| Stepper / cronograma | Línea horizontal con N puntos numerados, label arriba + descripción abajo |
| Tabla con 3-4 categorías relacionadas | Grid de cards con paleta de Cat 1-4 |

## Anti-patrones (NO HAGAS ESTO)

- ❌ Mermaid → Mermaid con mejor tema (no es upgrade real)
- ❌ Tabla de datos pura → SVG (las tablas markdown son mejores para data tabular)
- ❌ Bullets explicativos → SVG (mantenelos como bullets)
- ❌ Preguntar paleta / layout / alcance — asumí defaults
- ❌ SVG con `<style>`, JS, classes Tailwind, fonts CDN — rompe en GitHub
- ❌ Escapar el visual a `.png` exportado — pierde portabilidad del .md
- ❌ Tocar tablas que ya son funcionales / lookup
- ❌ Modificar el contenido textual circundante (solo reemplazás los visuales, el texto se mantiene 1:1)

## Workflow de ejecución

1. Read del `.md` target
2. Identificar visuales upgradeables (lista mental, no pedir confirmación)
3. Para cada uno, generar el SVG según el patrón que matchea
4. Edit del `.md` reemplazando bloque por bloque
5. (Opcional) Write del `.html` standalone si aplicó
6. Reporte corto al usuario:

```
Listo. Reemplacé N visuales en <archivo>.md:
- Mermaid de [X] → SVG artifact (canales/zonas/etc)
- Tabla de [Y] → diagrama de cards
[+ standalone HTML en _diagramas/<nombre>.html si aplicó]

Abrí con Cmd+Shift+V para ver el preview.
```

## Velocidad esperada

- Escaneo + plan interno: ~5 seg
- Generación + reemplazo: ~30-60 seg el primer visual, +20 seg cada extra
- Total típico para un `.md` con 1-2 mermaids: ~1 min

Si tarda más, algo está mal — abortar y reportar.

## Tips de performance al ejecutar

- Si Andrés todavía no activó `/fast`, sugerile en el reporte final: "tip: para próximas usá `/fast` antes de invocarme, va más rápido"
- Hacé los Edit en paralelo si son archivos distintos
- Si el .md tiene >3 mermaids, generá los SVG en una sola pasada mental (todos los layouts juntos) antes de empezar a editar

## Referencia: caso real ya ejecutado

Ver el commit que reemplazó el mermaid de "los 4 canales de intención" en `ALCONSULTING/propiedades-ecuador/DATA-CONSOLIDADA.md` y `PLAN-IMPLEMENTACION.md` por SVG inline (1080×740, paleta muted designer). Es el template que esta skill replica.

Standalone HTML de referencia: `ALCONSULTING/propiedades-ecuador/_diagramas/4-canales-visual.html`.
