---
name: pipeline-ghl
description: Diseña el pipeline comercial completo en Go High Level (GHL/SHARP) para un cliente nuevo a partir del análisis comercial — etapas, zonas funcionales (bot/humano/cierre), colores, descripciones, custom fields asociados. Genera pipeline.md + pipeline.html con kanban horizontal de cards numeradas (trigger violeta, SLA amarillo, fields celestes). Disparadores - "/pipeline-ghl", "armá el pipeline de [cliente]", "diseñá el embudo comercial", "creá el pipeline kanban", "etapas del pipeline para [X]".
---

# pipeline-ghl

Skill para diseñar el pipeline comercial completo de un cliente GHL siguiendo la metodología de Andrés (curso módulo 01 + memoria del kanban visual).

## Cuándo dispara

- Slash command: `/pipeline-ghl <Cliente>`
- Keywords: "armá el pipeline", "diseñá el embudo", "creá el pipeline kanban", "etapas del pipeline"
- También cuando el user pega el análisis comercial de un cliente nuevo y pide el primer entregable de la fase comercial

## Pre-requisitos

1. **Análisis comercial del cliente** disponible — idealmente el archivo `knowledge/analisis-comercial-completo.md` o equivalente del proyecto del cliente
2. Si no hay análisis comercial, la skill **pregunta** al user antes de proceder (no inventa etapas)
3. La skill `bot-pro` no es pre-requisito (el pipeline se diseña antes que los bots según el orden estructural)

## Inputs esperados

- Nombre del cliente
- Path del proyecto del cliente (ej. `ALCONSULTING/<cliente>/`) o el análisis comercial pegado en el chat
- Opcional: si hay 1 o N pipelines (default = 1 maestro)
- Opcional: el canal de comunicación principal (WhatsApp API / SMS) — para colorear zonas

## Playbook paso a paso

### Paso 1 — Detectar análisis comercial

Buscar en `<proyecto>/knowledge/analisis-comercial-completo.md` o equivalente. Si no existe, pedir al user.

### Paso 2 — Identificar canales y responsables

Del análisis comercial extraer:
- ¿Cuántos canales de intención hay? (ej. Propiedades Ecuador = 4)
- ¿Quién es responsable de cada uno?
- ¿Hay sub-rutas dentro de un canal?

### Paso 3 — Mapear etapas a 3 zonas funcionales

Aplicar el patrón de Andrés (`curso-andres/01-pipeline.md` + `analisis-comercial-completo.md` Propiedades Ecuador):

- **Zona 1 — Filtrado por bot** (color violeta): lead nuevo → en conversación → calificado → cita agendada → descartado
- **Zona 2 — Gestión humana** (color azul/celeste): atención virtual → visita agendada → visita realizada → negociación → seguimiento → no calificado → oportunidad futura
- **Zona 3 — Cierre** (verde / gris): ganado → exclusividad firmada → perdido → sin exclusividad

### Paso 4 — Decidir custom fields asociados

Por cada etapa, identificar qué CFs deben llenarse (input para `custom-fields-ghl`).

### Paso 5 — Generar `pipeline.md`

Documento markdown con:
- Tabla de etapas con: número, nombre, zona, color, responsable, CFs que llena, descripción
- Lista de tags asociados (`canal_X`, `handoff_Y`, etc.)
- Diagrama Mermaid del flujo entre etapas

### Paso 6 — Generar `pipeline.html` kanban

HTML standalone con CSS embebido. Layout horizontal con cards (memoria `feedback_pipeline_visual_kanban.md`):
- Card por etapa con número grande
- Trigger en banda violeta arriba
- SLA en banda amarilla
- Fields que llena en banda celeste
- Descripción en cuerpo
- Botón "Copiar" arriba a la derecha (memoria `feedback_copy_button_prompts.md`)

### Paso 7 — Won/Lost — NO listar como etapas a crear

Según la doc oficial GHL (`docs-oficiales/01-pipelines-step-by-step.md`), Won y Lost se crean automáticamente. Solo documentarlas como salidas.

## Outputs

```
<proyecto-cliente>/SETUP proceso comercial/01-pipeline-comercial/
├── pipeline.md                    documento técnico
├── pipeline.html                  kanban visual standalone
└── etapas-detalle.md              opcional: detalle por etapa con CFs y tags
```

## Referencias al knowledge base

Todas en `~/.claude/skills/_shared/ghl-docs/`:

- **Curso operativo**: `curso-andres/01-pipeline.md` (cómo lo arma Andrés en GHL/SHARP)
- **Doc oficial**: `docs-oficiales/01-pipelines-step-by-step.md` (UI exacta + Won/Lost automáticos)
- **Catálogo trigger**: `guias-tecnicas/04-manual-maestro-workflows-gpt5.md` (Pipeline Stage Changed)

### Memorias del usuario aplicables

- `feedback_pipeline_visual_kanban.md` — formato kanban horizontal obligatorio
- `feedback_copy_button_prompts.md` — botón Copy en HTMLs entregables
- `feedback_idioma_espanol_clientes_latam.md` — output cliente-facing en español, términos GHL en inglés
- `feedback_visual_default.md` — Mermaid + HTML standalone para flujos

## Validación

El user puede verificar el output abriendo:
1. `pipeline.md` en VSCode con preview Mermaid (`Cmd+Shift+V`) — debe mostrar el flujo claro
2. `pipeline.html` directo en navegador — debe mostrar kanban horizontal con cards numeradas

Test de comparación: si el cliente es AL Odontología, el output debe coincidir con las 8 etapas de `bot-atena-v0.md`. Si es Propiedades Ecuador, debe coincidir con las 13 etapas de `analisis-comercial-completo.md`.

## Casos de uso conocidos

Ver `ejemplos/`:
- `al-odontologia.md` — caso simple (8 etapas, 1 bot)
- `propiedades-ecuador.md` — caso complejo (13 etapas, 3 zonas, 4 canales)
