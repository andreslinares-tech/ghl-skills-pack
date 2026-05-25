# Ejemplo: Workflows Propiedades Ecuador

> **Total: 23 workflows**
> Caso complejo — 4 bots, 4 canales, 13 etapas
> Paralelizado con subagents (5 batches × 4-5 WFs cada uno)
> Origen: `ALCONSULTING/propiedades-ecuador/`

---

## INDEX consolidado

### Carpeta Bot (10 WFs)

| # | Workflow | Trigger |
|---|---|---|
| 01 | Lead nuevo entrante | Customer Replied (WhatsApp API) |
| 02 | Handoff Compra (Cita coordinada) | Bot Trigger Workflow (Bot Compra) |
| 03 | Handoff Captación (Captura completa) | Bot Trigger Workflow (Bot Captación) |
| 04 | Handoff Alianza (Validación corredor) | Bot Trigger Workflow (Bot Alianza) |
| 05 | Handoff Requerimiento (Briefing capturado) | Bot Trigger Workflow (Bot Requerimiento) |
| 06 | Transferencia a humano (pre-built tag) | Tag Added: `transferencia_a_humano` |
| 07 | Bifurcación interna canal Compra | (interno del Bot Compra via AI Splitter) |
| 08 | Validación anti-corredor | Tag Added: `validar_corredor` |
| 09 | Validación cédula compra | Tag Added: `pidiendo_cedula` |
| 10 | Stop Bot — descartado por bot | Tag Added: `descartado` |

### Carpeta Proceso comercial (13 WFs)

| # | Workflow | Trigger |
|---|---|---|
| 11 | Asignación inmediata | Contact Created |
| 12 | Routing canal compra → Emilio | Tag Added: `canal_compra` |
| 13 | Routing canal captación → Katerin | Tag Added: `canal_captacion` |
| 14 | Routing canal alianza → Katerin | Tag Added: `canal_alianza` |
| 15 | Routing canal requerimiento → Katerin | Tag Added: `canal_requerimiento` |
| 16 | Visita agendada → recordatorios | Pipeline Stage Changed: `Visita agendada` |
| 17 | Visita realizada → seguimiento | Pipeline Stage Changed: `Visita realizada` |
| 18 | Negociación → notificación supervisor | Pipeline Stage Changed: `Negociación` |
| 19 | Exclusividad firmada (canal Captación) | Pipeline Stage Changed: `Exclusividad firmada` |
| 20 | Sin exclusividad (perdido captación) | Pipeline Stage Changed: `Sin exclusividad` |
| 21 | Follow-up 2h y 24h | Tag Added: `no_responde` |
| 22 | Revisar 90 días (oportunidad futura) | Wait + Tag: `oportunidad_futura` |
| 23 | Cierre ganado (compra) | Pipeline Stage Changed: Won |

---

## Notas de implementación específicas

### Bots como personas (memoria `project_propiedades_ecuador_bot_personas.md`)

Los bots se hacen pasar por:
- Bot Compra = **Emilio** (closer)
- Bot Orquestador / Captación / Alianza / Requerimiento = **Katherine Alfaro**

En las notificaciones internas, mencionar el nombre del bot que disparó:
```
"Lead Emilio levantó la mano: ..." (Bot Compra)
"Lead Katherine derivó a captación: ..." (Bot Captación)
```

### WhatsApp API oficial

El cliente usa Meta API → cada WF que envía mensaje al lead requiere **bloque Plantilla WhatsApp API** anexo (memoria `feedback_whatsapp_api_oficial.md`):

```
Plantilla Meta:
  Nombre: <name>_es
  Categoría: Utility (default) / Marketing (si es promocional)
  Idioma: Spanish
  Cuerpo: <body con {{1}}, {{2}}>
  Variables: {{1}} = contact.first_name, etc.
```

### Asignación inmediata (memoria `feedback_asignacion_inmediata_canal.md`)

WFs 12-15 (routing por canal) asignan al responsable **al detectar el canal**, no al calificar. Si el lead deja de responder, queda asignado igual y el responsable decide.

### Validación anti-corredor

WFs 08 y 09 son críticos para prevenir cross-channel impersonation por brokers externos (riesgo identificado en el `analisis-comercial-completo.md`):

- **WF 08 — Validación anti-corredor**: si tag `validar_corredor` se aplica, asignar a Katerin (no Emilio) para que ella revise antes de pasar al closer.
- **WF 09 — Validación cédula**: cuando el bot Compra pide cédula, este WF marca el field `cedula_validada=pending` y notifica al equipo.

### Bifurcación interna canal Compra

WF 07 es **interno del Bot Compra** (no es un workflow estándar de GHL — es una AI Splitter dentro del bot que decide entre "interesa esta propiedad" → ruta Emilio vs "busca otra" → ruta Katerin).

---

## Estrategia de paralelización (5 subagents)

Para generar los 23 WFs, la skill `workflows-ghl` lanzó subagents:

| Batch | Agent | WFs asignados |
|---|---|---|
| 1 | Subagent A | 01-05 (entrada + handoffs bot) |
| 2 | Subagent B | 06-10 (bot — pre-built + validaciones) |
| 3 | Subagent C | 11-15 (routing + asignación) |
| 4 | Subagent D | 16-20 (etapas humanas) |
| 5 | Subagent E | 21-23 (follow-up + cierre) |

Cada subagent recibe:
- El pipeline del cliente (input)
- Los CFs del cliente
- Las plantillas de `workflows-ghl/plantillas/`
- Las memorias relevantes

Después la skill consolida en `INDEX.md` y valida coherencia (mismas variables, mismos tags, mismos custom values).

---

## Variables custom values usadas

```
{{custom_values.correo_de_salida}}      = info@propiedadesecuador.com
{{custom_values.nombre_remitente}}      = Propiedades Ecuador
{{custom_values.link_calendario_emilio}} = https://calendly.com/emilio/...
{{custom_values.link_calendario_katerin}} = https://calendly.com/katerin/...
{{custom_values.direccion_oficina}}     = Av. ... Guayaquil
{{custom_values.telefono_contacto}}     = +593 ...
{{custom_values.nombre_negocio}}        = Propiedades Ecuador
```

> Memoria `feedback_custom_values_correo_salida.md`: Custom Values centralizan info constante. Si cambia el email de Emilio, se cambia en un solo lugar.

---

## Carpetas en GHL

```
📁 Bot
   ├── 01 Lead nuevo entrante
   ├── 02 Handoff Compra (Cita)
   ├── 03 Handoff Captación
   ├── 04 Handoff Alianza
   ├── 05 Handoff Requerimiento
   ├── 06 Transferencia a humano
   ├── 07 (AI Splitter — interno del Bot Compra)
   ├── 08 Validación anti-corredor
   ├── 09 Validación cédula
   └── 10 Stop Bot descartado

📁 Proceso comercial
   ├── 11 Asignación inmediata
   ├── 12 Routing canal compra
   ├── 13 Routing canal captación
   ├── 14 Routing canal alianza
   ├── 15 Routing canal requerimiento
   ├── 16 Visita agendada → recordatorios
   ├── 17 Visita realizada → seguimiento
   ├── 18 Negociación
   ├── 19 Exclusividad firmada
   ├── 20 Sin exclusividad
   ├── 21 Follow-up 2h y 24h
   ├── 22 Revisar 90 días
   └── 23 Cierre ganado
```

---

## Detalle de los 23 WFs

> Para mantener este archivo manejable, solo se listan en el INDEX. Cada WF se genera por la skill cuando se invoca `/workflows-ghl Propiedades-Ecuador`, usando las plantillas de `workflows-ghl/plantillas/` con doble entrega (manual + AI Builder).
>
> El detalle completo va a `<proyecto>/SETUP proceso comercial/06-workflows/wf-XX-<nombre>.md` (un archivo por WF).
