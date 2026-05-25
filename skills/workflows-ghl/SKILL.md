---
name: workflows-ghl
description: Diseña los workflows (automatizaciones) de un cliente Go High Level con la doble entrega de Andrés - instrucciones manuales UI + prompt corrido optimizado para el Workflow AI Builder de GHL. Cubre todos los workflows típicos - lead nuevo entrante, routing por canal, asignación inmediata al responsable, follow-up 2h/24h, handoffs bot→humano (agendar, imagen, transferencia), workflows por etapa del pipeline. Cuando son más de 10 workflows paraleliza con subagents (4-5 WFs cada uno). Diferencia mensajes SMS (merge tags directos) vs WhatsApp API (variables posicionales {{1}}). Disparadores - "/workflows-ghl", "armá los workflows", "creá los flujos", "agregá WF de [X]", "automatización de etapa [Y]".
---

# workflows-ghl

Skill para diseñar y documentar los workflows de un cliente GHL siguiendo el patrón doble-entrega de Andrés.

## Cuándo dispara

- Slash command: `/workflows-ghl <Cliente>`
- Keywords: "armá los workflows", "creá los flujos", "agregá WF de [X]", "automatización de [etapa]"
- Cuando ya existe `01-pipeline-comercial/pipeline.md` y el user pide el siguiente entregable

## Pre-requisitos

1. **Pipeline ya diseñado** (output de `pipeline-ghl`) o pegado por el user
2. **Custom fields ya identificados** (output de `custom-fields-ghl`) — al menos los nombres
3. **Canal de comunicación definido** — WhatsApp API oficial / WhatsApp no oficial (SMS) / Email
4. Si el cliente tiene bots, los handoffs custom requieren saber qué bot dispara qué WF

## Inputs esperados

- Pipeline del cliente (markdown o HTML)
- Lista de bots configurados (orquestador + especialistas)
- Canal de mensajería principal
- Lista de responsables (usuarios GHL) por canal
- Custom values existentes (al menos `correo_de_salida`, `nombre_remitente`)

## Playbook paso a paso

### Paso 1 — Catalogar workflows necesarios

A partir del pipeline y los bots, identificar TODOS los WFs que necesita el cliente. Categorías típicas:

| Categoría | Ejemplos |
|---|---|
| **Bot — entrada** | Lead nuevo entrante (módulo 03 del curso) |
| **Bot — handoffs custom** | Handoff Agendar, Handoff Imagen, Handoff [intent específico] |
| **Bot — pre-built handoffs** | Transferencia a humano (tag-triggered) |
| **Pipeline — por etapa** | una WF por etapa relevante (Pipeline Stage Changed) |
| **Routing — por canal** | uno por canal de intención (en clientes multi-canal) |
| **Follow-up** | seguimiento 2h, 24h, día siguiente |
| **Notificaciones internas** | alertas al equipo en eventos críticos |

### Paso 2 — Decidir si paralelizar

Si el catálogo tiene **>10 workflows** → paralelizar con subagents (4-5 WFs por agent). Si <=10 → secuencial.

### Paso 3 — Generar cada WF con doble entrega

Por cada workflow, generar el archivo `wf-XX-<nombre>.md` con dos secciones:

#### Sección 1 — Instrucciones manuales UI

Paso a paso para configurar a mano en GHL:
- Trigger exacto (con filtros)
- Cada action en orden
- Mapeo de variables
- Custom fields a actualizar
- Tags a agregar
- Si involucra mensajes: detallar el cuerpo según canal (SMS o WhatsApp API)

#### Sección 2 — Prompt para Workflow AI Builder

Bloque corrido de 150-400 palabras (memoria `feedback_workflow_ai_builder_ghl.md`) que el user pega en el AI Builder de GHL. Orden obligatorio de 10 pasos:

1. Trigger
2. Filtros del trigger
3. Wait inicial si aplica
4. Condicionales If/Else principales
5. Actions de comunicación (mensaje al cliente)
6. Actions de notificación interna
7. Update Contact Field si aplica
8. Update Opportunity (mover etapa)
9. Add Tag para reportería
10. Stop / End

Variables siempre con merge tags GHL nativos (`{{contact.first_name}}`, `{{custom_values.correo_de_salida}}`, etc.).

### Paso 4 — Diferenciar SMS vs WhatsApp API

Por canal:
- **SMS**: mensaje completo con merge tags directos
- **WhatsApp API**: bloque adicional "Plantilla WhatsApp API" (memoria `feedback_whatsapp_api_oficial.md`) con `{{1}}`, `{{2}}` + mapeo a contact fields

### Paso 5 — Asignación inmediata al responsable

Toda WF de routing canal_X debe asignar user **apenas entra el lead**, no solo cuando califica (memoria `feedback_asignacion_inmediata_canal.md`).

### Paso 6 — Carpetas

Separar workflows en 2 carpetas según el patrón del módulo 04:
- `Proceso comercial` (workflows de etapas humanas)
- `Bot` (workflows que dispara el bot o que reaccionan a tags del bot)

### Paso 7 — Generar `INDEX.md` maestro

Catálogo de todos los WFs creados con: número, nombre, trigger, carpeta, descripción 1-línea.

## Outputs

```
<proyecto-cliente>/SETUP proceso comercial/06-workflows/
├── INDEX.md                          catálogo maestro
├── wf-01-lead-nuevo-entrante.md      (con doble entrega)
├── wf-02-routing-canal-compra.md
├── wf-03-handoff-agendar.md
├── wf-04-follow-up-2h-24h.md
├── ...
└── wf-NN-<nombre>.md
```

## Referencias al knowledge base

Todas en `~/.claude/skills/_shared/ghl-docs/`:

- **Curso operativo**:
  - `curso-andres/03-automatizacion-inicio-bot.md` — flujo lead nuevo + WhatsApp/SMS templates
  - `curso-andres/04-automatizaciones-etapas-pipeline.md` — patrón Pipeline Stage Changed
  - `curso-andres/05-flujos-asociados-bot-ia.md` — handoffs custom + tag-triggered
  - `curso-andres/07-emails-y-custom-values.md` — emails con `{{custom_values.X}}`
  - `curso-andres/08-mensajes-sms-vs-whatsapp-api.md` — formato de variables

- **Doc oficial**: `docs-oficiales/02-workflow-ai-assistant.md` — AI Assistant features

- **Catálogo MAESTRO**: `guias-tecnicas/04-manual-maestro-workflows-gpt5.md` — 100+ triggers, 30+ actions

### Memorias del usuario aplicables

- `feedback_workflow_ai_builder_ghl.md` — formato del prompt corrido (150-400 palabras, orden 10 pasos)
- `feedback_bot_transfer_ghl.md` — Transfer Bot atómico, no workflow con stop/activate
- `feedback_orquestador_sin_tags.md` — orquestador no usa tags para derivar
- `feedback_versionar_prompts_bots.md` — versionar también workflows complejos
- `feedback_copy_button_prompts.md` — botón Copy en HTMLs
- `feedback_whatsapp_api_oficial.md` — anexar bloque Plantilla después del prompt
- `feedback_asignacion_inmediata_canal.md` — Assign User apenas entra
- `feedback_custom_values_correo_salida.md` — siempre `{{custom_values.correo_de_salida}}` en email
- `feedback_merge_tags_sms_vs_whatsapp_api.md` — formato variables por canal
- `feedback_idioma_espanol_clientes_latam.md` — español cliente-facing
- `feedback_visual_default.md` — Mermaid si hay flujos complejos

## Validación

Test caso AL Odontología: la skill debe generar 7 WFs (lead nuevo, handoffs ×4, follow-up, seña enviada). Comparar contra `bot-atena-v0.md`.

Test caso Propiedades Ecuador: 23 WFs (con paralelización por subagents). Comparar contra `propiedades-ecuador/SETUP proceso comercial/06-workflows/`.

## Casos de uso conocidos

Ver `ejemplos/`:
- `al-odontologia.md` — 7 WFs (caso simple)
- `propiedades-ecuador.md` — 23 WFs (caso complejo, paralelizado)
