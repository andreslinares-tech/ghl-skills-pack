---
name: comercial-ghl
description: Skill orquestadora que diseña el sistema comercial completo de un cliente Go High Level (GHL/SHARP) nuevo invocando a las sub-skills en orden estructural - pipeline-ghl → custom-fields-ghl → workflows-ghl → bot-pro (existente) → knowledge-base-ghl → whatsapp-templates. Genera la estructura SETUP proceso comercial/ con carpetas numeradas (00-conexion-api, 01-pipeline-comercial, 02-custom-fields-tags-values, 04-bots, 05-knowledge-base, 06-workflows) replicando el patrón de Propiedades Ecuador. Mantiene un PLAN-IMPLEMENTACION.md maestro con fases + diagramas Mermaid + estado por fase. Llama /preflight-ghl antes de operaciones remotas. Cierra con CTA /TEST-BOT-GHL para validación E2E. Disparadores - "/comercial-ghl", "diseñá el sistema completo", "armá el setup comercial de [cliente]", "implementación GHL completa", "ciclo completo del cliente".
---

# comercial-ghl

Skill orquestadora del ciclo completo de implementación comercial GHL.

## Cuándo dispara

- Slash command: `/comercial-ghl <Cliente>`
- Keywords: "diseñá el sistema completo", "armá el setup comercial", "implementación GHL completa", "ciclo completo del cliente"
- Cuando el user arranca un cliente nuevo y quiere el ciclo end-to-end

## Pre-requisitos

1. **Análisis comercial del cliente** disponible (idealmente `<proyecto>/knowledge/analisis-comercial-completo.md`)
2. **Ficha de Síntesis o equivalente** de Reunión 1 (input para `bot-pro`)
3. **País del cliente** definido (define A2P 10DLC + restricciones WhatsApp)
4. **Canal de mensajería elegido** (WhatsApp API / no oficial / mixto)
5. **Plan GHL del cliente** (cualquier plan basta; Unlimited $297/mo solo si va a usar OAuth Marketplace apps)

## Inputs esperados

- Nombre del cliente
- Path del proyecto (ej. `ALCONSULTING/<cliente>/` o `OLYMPUS/olympus-shared/clients/<cliente>/`)
- Tipo de negocio (B2C / B2B — define si usar Workflows Company-based)
- Análisis comercial (markdown)
- Material adicional: conversaciones, info comercial, FAQs, etc.

## Playbook paso a paso

### Paso 0 — Detectar fase del cliente

Buscar en el proyecto del cliente qué ya existe:

| Archivo existe | Fase actual |
|---|---|
| Solo `analisis-comercial-completo.md` | arrancar desde cero |
| `01-pipeline-comercial/pipeline.md` | pipeline ya hecho, seguir con CFs |
| `02-custom-fields/custom-fields.md` | CFs hechos, seguir con workflows |
| `06-workflows/INDEX.md` | WFs hechos, seguir con bot |
| `04-bots/<bot>.md` | bot diseñado, seguir con KB |
| `05-knowledge-base/README.md` | KB hecha, seguir con WhatsApp templates |
| `06-workflows/whatsapp/` | todo completo, ir a fase de testing |

### Paso 1 — Crear estructura SETUP

Si no existe, crear:

```
<proyecto>/SETUP proceso comercial/
├── README.md                     overview del paquete
├── 00-conexion-api/              .env.example + config para PIT
├── 01-pipeline-comercial/        (output pipeline-ghl)
├── 02-custom-fields-tags-values/ (output custom-fields-ghl)
├── 04-bots/                      (output bot-pro existente)
├── 05-knowledge-base/            (output knowledge-base-ghl)
└── 06-workflows/                 (output workflows-ghl + whatsapp-templates)
```

### Paso 2 — Crear/actualizar `PLAN-IMPLEMENTACION.md` maestro

Documento con:
- 10 fases (similar al de Propiedades Ecuador)
- Diagramas Mermaid de la arquitectura del sistema
- Estado por fase (pendiente / en progreso / completo)
- Owners de cada fase (Andrés / cliente / colaborador)
- Cronograma (días esperados por fase)

### Paso 3 — Invocar sub-skills en orden

Orden estructural obligatorio (memoria `feedback_setup_procesos_comerciales.md`):

```
1. /pipeline-ghl <cliente>           → 01-pipeline-comercial/
2. /custom-fields-ghl <cliente>      → 02-custom-fields-tags-values/
3. (orquestadora invoca bot-pro)     → 04-bots/
4. /knowledge-base-ghl <cliente>     → 05-knowledge-base/
5. /workflows-ghl <cliente>          → 06-workflows/
6. /whatsapp-templates <cliente>     → 06-workflows/whatsapp/
```

Entre cada sub-skill, **mostrar al user el output** y pedir confirmación antes de seguir. No ejecutar todo de una.

### Paso 4 — Configurar `00-conexion-api/`

Si el user va a usar modo automático (MCP/Antigravity):
- Generar `.env.example` con `GHL_PIT_TOKEN` + `GHL_LOCATION_ID`
- Agregar `.env` a `.gitignore` automáticamente
- Documentar pasos para obtener PIT (`curso-andres/02b-conexion-antigravity-ghl.md`)
- Sugerir correr `/preflight-ghl` para validar credenciales

### Paso 5 — Documentación cliente-facing

> ⚠️ **REGLA #0** (memoria `feedback_estilo_visual_html_clientfacing.md`): el output HTML cliente-facing **canónico** es `<proyecto>/_diagramas/BLUEPRINT-BOT.html`. **UN solo archivo** que contiene TODO. **NO crear** `PLAN-COMPLETO-VISUAL.html`, `PLAN-IMPLEMENTACION.html` ni similares — son ruido.

Generar:
- `<proyecto>/PLAN-IMPLEMENTACION.md` (en raíz del proyecto, no en SETUP) — para compartir con cliente como `.md`
- **`<proyecto>/_diagramas/BLUEPRINT-BOT.html`** — actualizar/extender el existente con las secciones nuevas:
  1. Hero con datos del cliente
  2. **Pipeline** (kanban con `.stage-card` + zonas)
  3. **Custom Fields + Custom Values + Tags**
  4. **Automatizaciones** (workflows con doble entrega usando `details.wf-card`)
  5. **Bot config completa** (Settings + 3 prompts + Bot Actions + Stop Bot + Add Contact Info + Transfer + Reserva + Follow-up)
  6. **Knowledge Base** (3 KBs)
  7. **WhatsApp Meta** (plantillas como `.template-card`)
  8. **Pricing** al cliente
  9. **Roadmap / fases del proyecto**
  10. **Riesgos + mitigaciones**
  11. **Próximos pasos / Checklist**

> **Estilo visual obligatorio**: Tailwind CDN + Geist fonts + grain pattern + `.pill-*` semánticos + SVG inline (NO Mermaid). Detalle completo en `_shared/ghl-docs/guias-tecnicas/08-estilo-visual-htmls-clientfacing.md`.

> Si el cliente NO tiene `BLUEPRINT-BOT.html` previo, crear uno desde cero **copiando el head + style del BLUEPRINT-BOT.html de GAM/AL Odontología como template**.

> Versionar el BLUEPRINT en su header (v0 → v1 → v2). NO crear archivos paralelos.

> El `publish.sh` debe publicar el `BLUEPRINT-BOT.html` como `index.html` del GitHub Pages — KICKOFF queda como recurso accesible por su nombre.

### Paso 6 — Closing

Al final del ciclo:
- Generar `<proyecto>/SETUP proceso comercial/CHECKLIST-IMPLEMENTACION.md` con todos los pasos para que el implementador (Andrés o colaborador) cargue todo en GHL
- CTA: sugerir correr `/TEST-BOT-GHL` después de cargar bot + KBs para validación E2E
- CTA: sugerir `/preflight-ghl` antes de operaciones remotas

## Outputs

```
<proyecto-cliente>/
├── PLAN-IMPLEMENTACION.md             cliente-facing (markdown)
├── _diagramas/
│   ├── BLUEPRINT-BOT.html             ⭐ canónico cliente-facing (UN solo archivo con TODO)
│   ├── KICKOFF-VISUAL.html            kickoff de R1 (referencia histórica, no se modifica)
│   └── publish.sh                      script que publica BLUEPRINT como index a GitHub Pages
└── SETUP proceso comercial/
    ├── README.md
    ├── CHECKLIST-IMPLEMENTACION.md
    ├── 00-conexion-api/
    ├── 01-pipeline-comercial/
    ├── 02-custom-fields-tags-values/
    ├── 04-bots/
    ├── 05-knowledge-base/
    └── 06-workflows/
```

> **NO generar** `PLAN-COMPLETO-VISUAL.html` ni `PLAN-IMPLEMENTACION.html` ni `SETUP-VISUAL.html`. El BLUEPRINT-BOT.html los reemplaza a todos.

## Referencias al knowledge base

Esta skill consulta **TODO** el knowledge base. Archivos canónicos:

- **Curso completo**: `~/.claude/skills/_shared/ghl-docs/curso-andres/00-introduccion.md` → `08-mensajes-sms-vs-whatsapp-api.md`
- **Doc oficial**: `~/.claude/skills/_shared/ghl-docs/docs-oficiales/INDEX.md`
- **Guías técnicas**: `~/.claude/skills/_shared/ghl-docs/guias-tecnicas/01-07`
- **Patrón de referencia**: `ALCONSULTING/propiedades-ecuador/SETUP proceso comercial/` + `PLAN-IMPLEMENTACION.md`

### Memorias del usuario aplicables

- `feedback_setup_procesos_comerciales.md` — patrón replicable SETUP
- `feedback_visual_default.md` — Mermaid + HTMLs
- `feedback_idioma_espanol_clientes_latam.md` — output cliente-facing en español
- `feedback_copy_button_prompts.md` — botón Copy en HTMLs
- `feedback_versionar_prompts_bots.md` — versionar también workflows complejos
- `feedback_bot_blueprint_descripcion_previa.md` — descripción "Qué hace / Qué NO hace / Handoffs"
- TODAS las demás memorias `feedback_*` GHL (cubren las sub-skills)

## Validación

- Verificar que la estructura `SETUP proceso comercial/` esté completa con todas las carpetas numeradas
- Verificar que `PLAN-IMPLEMENTACION.md` exista y tenga las 10 fases con estado actualizado
- Test E2E: el output del cliente debe permitirle a un implementador externo cargar el sistema en GHL siguiendo solo los archivos generados

## Casos de uso conocidos

Ver `ejemplos/` (a llenar):
- `al-odontologia.md` — caso simple completo (1 bot, 7 WFs, 8 etapas)
- `propiedades-ecuador.md` — caso complejo completo (4 bots, 23 WFs, 13 etapas, 4 canales)
- `nuevo-cliente-template.md` — plantilla de cliente nuevo a partir de Reunión 1
