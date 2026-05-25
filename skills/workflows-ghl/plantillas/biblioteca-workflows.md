# Biblioteca de Workflows — catálogo de WFs comunes

> Mapa rápido de qué WF usar para qué situación. La skill `workflows-ghl` consulta este archivo para decidir qué plantilla replicar.

---

## Categorías

### 1. Workflows del bot (entrada y handoffs)

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-01-lead-nuevo-entrante` | Customer Replied (canal=WhatsApp/SMS) | (custom — módulo 03 del curso) | siempre, primer WF de todo cliente |
| `wf-handoff-bot-agendar` | (sin trigger — bot lo llama) | `wf-handoff-bot-humano.md` | cuando el bot detecta intención de agendar |
| `wf-handoff-bot-imagen` | (sin trigger — bot lo llama) | `wf-handoff-bot-imagen.md` | cuando el cliente envía imagen |
| `wf-handoff-bot-pedido-humano-explicito` | (sin trigger — bot lo llama) | `wf-handoff-bot-humano.md` | bot detecta pedido directo de humano |
| `wf-transferencia-a-humano-tag` | Tag Added: `transferencia_a_humano` | (similar a handoff genérico) | dispara cuando el bot aplica la tag automáticamente (Human Handover pre-built) |

### 2. Workflows de routing

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-routing-canal-X` | Tag Added: `canal_X` | `wf-routing-canal.md` | cliente con múltiples canales (1 WF por canal) |
| `wf-asignacion-inmediata` | Contact Created | `wf-asignacion-inmediata.md` | siempre, para no perder leads |

### 3. Workflows por etapa del pipeline

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-stage-{{etapa}}` | Pipeline Stage Changed | (custom — módulo 04 del curso) | uno por etapa relevante donde se quiera disparar acción |
| `wf-lead-no-responde` | Tag Added: `no_responde` | (variante de stage change) | mover a etapa de descarte + cerrar |

### 4. Workflows de seguimiento

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-follow-up-2h-24h` | Tag Added: `no_responde` o Wait | `wf-follow-up-2h-24h.md` | siempre, prevenir leads perdidos |
| `wf-revisar-90-dias` | Wait + Tag: `oportunidad_futura` | (variante long-tail) | leads de baja prioridad |
| `wf-recordatorio-cita` | Wait antes de cita agendada | (variante) | recordatorios pre-cita |

### 5. Workflows de validación

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-validar-cedula-compra` | Tag Added: `pidiendo_cedula` | (custom — anti-corredor) | inmobiliarias con riesgo de impersonation |
| `wf-validar-corredor` | Update Contact Field: `es_corredor` | (custom) | distinguir directo vs intermediario |

### 6. Workflows de cierre

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-ganado` | Pipeline Stage Changed → Won | (custom — celebrar + reportería) | cierre exitoso |
| `wf-perdido` | Pipeline Stage Changed → Lost | (custom — encuesta de salida) | cierre no exitoso |
| `wf-exclusividad-firmada` | Update Contact Field: `exclusividad_firmada=si` | (custom — solo Captación) | inmobiliarias canal Captación |

### 7. Workflows de notificaciones internas

| WF | Trigger | Plantilla | Cuándo usar |
|---|---|---|---|
| `wf-notificar-equipo-lead-vip` | Tag Added: `vip` | (custom Slack/SMS) | leads de alto ticket |
| `wf-notificar-supervisor-stuck` | Stale Opportunity | (custom — escalación) | leads que se enfriaron |

---

## Patrón de doble entrega aplicable a todos

> Memoria `feedback_workflow_ai_builder_ghl.md`: cada WF se entrega con (1) instrucciones manuales UI + (2) prompt para Workflow AI Builder de GHL en bloque corrido 150-400 palabras.

Las plantillas listadas arriba ya tienen ambas secciones.

---

## Carpetas en GHL

> Memoria del módulo 04 del curso: separar workflows en 2 carpetas en GHL UI:

```
📁 Proceso comercial
   - wf-asignacion-inmediata
   - wf-routing-canal-*
   - wf-stage-*
   - wf-follow-up-*
   - wf-ganado / wf-perdido
   - notificaciones internas

📁 Bot
   - wf-01-lead-nuevo-entrante
   - wf-handoff-* (bot-triggered)
   - wf-transferencia-a-humano-tag
```

---

## Cuándo paralelizar con subagents

Memoria del SKILL.md de `workflows-ghl`: si el cliente tiene **>10 workflows** → paralelizar.

Estrategia:
- Lanzar 4-5 subagents en paralelo
- Cada uno arma 4-5 WFs según categoría
- Después consolidar en `INDEX.md`

Para Propiedades Ecuador (23 WFs): 5 subagents × 4-5 WFs cada uno.
Para AL Odontología (7 WFs): secuencial.

---

## Validación pre-output

Antes de devolver al user, la skill debe verificar:
- [ ] Cada WF tiene **doble entrega** (manual + AI Builder)
- [ ] Variables consistentes (`{{contact.first_name}}`, `{{custom_values.X}}`)
- [ ] Si hay Send WhatsApp + canal API → bloque "Plantilla WhatsApp API" anexo (memoria `feedback_whatsapp_api_oficial.md`)
- [ ] Si Wait for Contact Reply → Reply To explícito = WhatsApp (quirk)
- [ ] WFs de bot-triggered NO tienen trigger automático
- [ ] WFs de etapa SÍ tienen Pipeline Stage Changed con stage exacto
- [ ] Carpetas correctas (Proceso comercial vs Bot)
- [ ] `INDEX.md` con catálogo final
