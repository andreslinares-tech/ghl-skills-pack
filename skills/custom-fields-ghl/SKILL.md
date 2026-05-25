---
name: custom-fields-ghl
description: Genera el schema de Custom Fields y Custom Values para un cliente Go High Level — todos TEXT, agrupados en carpetas dedicadas por bot, con naming canónico snake_case. Distingue Contact CFs (nivel registro individual) de Opportunity CFs (nivel deal) y Custom Values (constantes a nivel subaccount como correo_de_salida, link_calendario). Modo dual - documental (markdown listo para carga manual UI) + automático (vía MCP/Antigravity con PIT token, payload JSON con header Version 2023-02-21). Pre-check obligatorio con /preflight-ghl antes del modo automático. Disparadores - "/custom-fields-ghl", "armá los custom fields", "creá los CFs del bot", "schema de campos", "agregá los custom values".
---

# custom-fields-ghl

Skill para diseñar y cargar (manual o automático) los Custom Fields y Custom Values de un cliente GHL.

## Cuándo dispara

- Slash command: `/custom-fields-ghl <Cliente>`
- Keywords: "armá los custom fields", "creá los CFs", "schema de campos", "agregá los custom values"
- Cuando el pipeline ya está diseñado y el user necesita los CFs antes de armar workflows/bot

## Pre-requisitos

1. **Pipeline diseñado** (output de `pipeline-ghl`) — para saber qué CFs llena cada etapa
2. **Bots identificados** — para crear una carpeta de CFs por bot
3. Para modo automático: `.env` con `GHL_PIT_TOKEN` + `GHL_LOCATION_ID` válidos
4. Para modo automático: `/preflight-ghl` debe pasar

## Inputs esperados

- Lista de bots del cliente (orquestador + especialistas, o solo uno)
- Pipeline con etapas + qué dato captura cada una
- Modo deseado: documental (default) o automático

## Playbook paso a paso

### Paso 1 — Detectar modo (documental vs automático)

- Buscar `<proyecto>/.env` con `GHL_PIT_TOKEN` y `GHL_LOCATION_ID`
- Si existe → ofrecer modo automático (con confirmación del user)
- Si no existe → modo documental por defecto

### Paso 2 — Diseñar Custom Values (subaccount-level)

**Lista canónica obligatoria** (memoria `feedback_custom_values_correo_salida.md`):

| Custom Value | Uso |
|---|---|
| `correo_de_salida` | email remitente para todos los workflows |
| `nombre_remitente` | nombre que aparece en From |
| `direccion_oficina` | dirección física en footer |
| `link_calendario` | URL para agendar |
| `link_whatsapp` | wa.me link para CTAs |
| `telefono_contacto` | teléfono general |
| `nombre_negocio` | nombre comercial |
| `horario_atencion` | string operativo |

### Paso 3 — Diseñar Contact Custom Fields por bot

Carpeta-por-bot (memoria `feedback_bot_custom_fields_text.md`):

```
📁 Bot Orquestador
   - canal_detectado_text
   - intent_text
📁 Bot [Especialista 1]
   - <campo_1>_text
   - <campo_2>_text
📁 Bot [Especialista N]
   - ...
📁 Datos transversales
   - handoff_motivo
   - origen_campana
```

**Reglas obligatorias**:
- Tipo: **Single Line Text** siempre (no dropdown, no multi-line)
- Naming: snake_case sin tildes
- Cada campo con **Output Example** (memoria `feedback_ghl_add_contact_info_format.md`) — lista de variantes esperadas separadas por `/`

### Paso 4 — Diseñar Opportunity Custom Fields

Solo cuando aplique. Naming: `opportunity.<snake>`. Ejemplos típicos:
- `opportunity.presupuesto` (MONETARY si aplica, TEXT si lo llena bot)
- `opportunity.urgencia`
- `opportunity.fuente_atribucion`

### Paso 5 — Generar `custom-fields.md`

Documento con:
- Lista completa de CFs por carpeta
- Tipo (siempre TEXT cuando lo llena bot)
- Output Example
- Para cada CF: en qué workflow / bot action se llena
- Bloque JSON payload listo para carga API (modo automático)

### Paso 6 — Generar `custom-values.md`

Documento con:
- Lista de Custom Values con valor sugerido + valor actual (si lo conoce el user)
- Variables que los referencian en workflows / mensajes

### Paso 7 — Generar `tags.md`

Lista de tags estándar derivados del pipeline + handoffs:
- `canal_<X>` por canal de intención
- `handoff_<motivo>` por motivo de handoff
- `stop_bot`, `transferencia_a_humano` (auto-generados por bot)
- `no_responde` para tracking

### Paso 8 — Modo automático (opcional)

Si el user confirma modo automático:
1. Correr `/preflight-ghl` — abortar si falla
2. Crear carpetas en GHL UI primero (manual — quirk del módulo 02b del curso)
3. Pedirle al user que pegue el JSON al MCP de GHL para crear los campos via API
4. Validar que los CFs aparezcan refrescando GHL

## Outputs

```
<proyecto-cliente>/SETUP proceso comercial/02-custom-fields-tags-values/
├── custom-fields.md
├── custom-values.md
├── tags.md
└── payload-api.json     (solo si modo automático)
```

## Referencias al knowledge base

- `curso-andres/02-custom-fields.md` — TEXT por bot + carpetas
- `curso-andres/02b-conexion-antigravity-ghl.md` — método PIT/MCP para modo automático
- `curso-andres/07-emails-y-custom-values.md` — Custom Values vs Custom Fields
- `docs-oficiales/06-bot-actions-add-contact-info.md` — los 4 campos del modal
- `guias-tecnicas/03-arquitectura-tecnica-api-customfields-marketplace.md` — payload JSON exacto
- `guias-tecnicas/05-reporte-maestro-ecosistema-ghl.md` — endpoint API V2 + Version header
- `guias-tecnicas/06-developer-marketplace-api-v2.md` — naming `<model>.<snake>`

### Memorias del usuario aplicables

- `feedback_bot_custom_fields_text.md` — TEXT + carpeta por bot
- `feedback_ghl_add_contact_info_format.md` — 4 campos del modal incluyendo Output Example
- `feedback_custom_values_correo_salida.md` — Custom Values canónicos

## Validación

- Verificar que cada CF tenga su Output Example (no omitir el 4to campo)
- Verificar naming snake_case sin tildes
- Verificar que la carpeta-por-bot esté respetada
- En modo automático: refrescar GHL UI y confirmar que los campos aparecen en sus carpetas

## Casos de uso conocidos

Ver `ejemplos/` (a llenar):
- `al-odontologia.md` — 6 CFs (tipo_tratamiento, motivo_consulta, urgencia, etc.)
- `propiedades-ecuador.md` — CFs por canal (4 carpetas, ~20 CFs total)
