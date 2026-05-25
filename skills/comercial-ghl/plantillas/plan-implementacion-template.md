# PLAN-IMPLEMENTACION — {{nombre_cliente}}

> Master plan paso a paso para implementar el sistema comercial completo en GHL.
> Generado por skill `comercial-ghl` el {{fecha}}.

---

## Visión general

```mermaid
flowchart TB
    F1[Fase 1<br/>Discovery + Análisis]
    F2[Fase 2<br/>Pipeline]
    F3[Fase 3<br/>Custom Fields + Values]
    F4[Fase 4<br/>Workflows]
    F5[Fase 5<br/>Bot Conversation AI]
    F6[Fase 6<br/>Knowledge Base]
    F7[Fase 7<br/>WhatsApp Templates]
    F8[Fase 8<br/>Testing pre-launch]
    F9[Fase 9<br/>Go-live]
    F10[Fase 10<br/>Post-launch monitoring]

    F1 --> F2 --> F3 --> F4 --> F5 --> F6 --> F7 --> F8 --> F9 --> F10
```

---

## Datos del cliente

| | |
|---|---|
| **Nombre** | {{nombre_cliente}} |
| **Tipo de negocio** | {{tipo_negocio}} |
| **País** | {{pais}} |
| **Canales de mensajería** | {{canales}} |
| **Plan GHL** | {{plan_ghl}} |
| **Owner Inflect** | Andrés |
| **Inicio** | {{fecha_inicio}} |

---

## Fase 1 — Discovery + Análisis comercial

**Owner**: Andrés + cliente
**Estado**: {{estado_f1}}
**Fecha**: {{fecha_f1}}

### Entregables
- [ ] Reunión 1 (template `00-introduccion.md` del curso)
- [ ] Transcripción Fathom + cruce con preguntas
- [ ] Documento `analisis-comercial-completo.md` en `<proyecto>/knowledge/`

### Outputs guardados en
`<proyecto>/knowledge/`

---

## Fase 2 — Pipeline

**Owner**: skill `pipeline-ghl`
**Estado**: {{estado_f2}}
**Skill invocada**: `/pipeline-ghl {{nombre_cliente}}`

### Entregables
- [ ] `01-pipeline-comercial/pipeline.md` — etapas + 3 zonas + tabla
- [ ] `01-pipeline-comercial/pipeline.html` — kanban visual

---

## Fase 3 — Custom Fields + Custom Values + Tags

**Owner**: skill `custom-fields-ghl`
**Estado**: {{estado_f3}}
**Skill invocada**: `/custom-fields-ghl {{nombre_cliente}}`

### Entregables
- [ ] `02-custom-fields-tags-values/custom-fields.md`
- [ ] `02-custom-fields-tags-values/custom-values.md`
- [ ] `02-custom-fields-tags-values/tags.md`
- [ ] `02-custom-fields-tags-values/payload-api.json` (si modo automático)

### Pre-check
- [ ] `/preflight-ghl` OK (si modo automático)

---

## Fase 4 — Workflows

**Owner**: skill `workflows-ghl`
**Estado**: {{estado_f4}}
**Skill invocada**: `/workflows-ghl {{nombre_cliente}}`

### Entregables
- [ ] `06-workflows/INDEX.md` — catálogo
- [ ] `06-workflows/wf-XX-<nombre>.md` (uno por WF)
- [ ] Doble entrega en cada WF (manual UI + AI Builder prompt)

### Si > 10 WFs → paralelización con subagents

---

## Fase 5 — Bot Conversation AI

**Owner**: skill `bot-pro` (existente)
**Estado**: {{estado_f5}}
**Skill invocada**: bot-pro con Ficha de Síntesis + Reunión 2

### Entregables (5 del bot-pro)
- [ ] Prompts (3 campos)
- [ ] Base de Conocimiento
- [ ] Configuración Técnica
- [ ] Pruebas Pre-Launch
- [ ] Checklist Implementación

### Outputs en
`<proyecto>/SETUP proceso comercial/04-bots/`

---

## Fase 6 — Knowledge Base

**Owner**: skill `knowledge-base-ghl`
**Estado**: {{estado_f6}}
**Skill invocada**: `/knowledge-base-ghl {{nombre_cliente}}`

### Entregables
- [ ] FAQs manuales
- [ ] Tables CSV (si aplica)
- [ ] Web Crawler config
- [ ] Pre-launch checklist KB

---

## Fase 7 — WhatsApp Templates

**Owner**: skill `whatsapp-templates`
**Estado**: {{estado_f7}}
**Skill invocada**: `/whatsapp-templates {{nombre_cliente}}`

### Entregables (según canal)
- [ ] Plantillas Meta (si WhatsApp API oficial)
- [ ] Mensajes SMS (si no oficial)
- [ ] Calculadora de costos
- [ ] Pricing al cliente documentado

---

## Fase 8 — Testing pre-launch

**Owner**: Andrés
**Estado**: {{estado_f8}}
**Tools**: `/TEST-BOT-GHL`, smoke tests manuales

### Checklist
- [ ] `/preflight-ghl` OK
- [ ] CFs cargados en GHL
- [ ] Pipeline visible en Opportunities
- [ ] Workflows cargados (manual o vía AI Builder)
- [ ] Bot configurado y testeado en simulador
- [ ] KBs cargadas y status "Active"
- [ ] Plantillas WhatsApp aprobadas (si API)
- [ ] `/TEST-BOT-GHL` pasa (3 casos A/B/C)

---

## Fase 9 — Go-live

**Owner**: Andrés + cliente
**Estado**: {{estado_f9}}

### Checklist
- [ ] Cliente conectó número WhatsApp / canal
- [ ] DNS / dominios configurados (si aplica)
- [ ] Equipo cliente entrenado en uso de la plataforma
- [ ] Plan de respuesta a primeros leads (24h post-launch)

---

## Fase 10 — Post-launch monitoring

**Owner**: Andrés + cliente
**Estado**: {{estado_f10}}
**Frecuencia**: revisión semanal primeras 4 semanas

### Métricas
- Volumen leads/día
- % conversión bot → handoff
- % handoffs respondidos en SLA
- Thumbs Down en AI Response Info
- Carga por user (si Round Robin)

### Acciones recurrentes
- Revisar Thumbs Down → corregir KB chunks o FAQs
- Revisar leads sin respuesta → ajustar follow-up SLAs
- Versionar prompts de bot si se ajustan (memoria `feedback_versionar_prompts_bots.md`)

---

## Riesgos identificados

{{riesgos_especificos_cliente}}

---

## Cronograma estimado

| Fase | Días estimados |
|---|---|
| 1 — Discovery | 1-2 |
| 2 — Pipeline | 0.5 |
| 3 — CFs | 0.5 |
| 4 — Workflows | 1-2 |
| 5 — Bot | 1 |
| 6 — KB | 0.5 |
| 7 — WhatsApp | 0.5 |
| 8 — Testing | 1 |
| 9 — Go-live | 0.5 |
| 10 — Monitoring | continuo |
| **Total** | **6-9 días + monitoring** |
