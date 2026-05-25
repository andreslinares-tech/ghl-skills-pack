# Ejemplo: Pipeline Propiedades Ecuador

> **Tipo de negocio**: Inmobiliaria (B2C multicanal)
> **Canales de intención**: 4 (compra, captación, alianza, requerimiento)
> **Bots**: 4 (orquestador + 3 especialistas)
> **Etapas**: 13 + 2 cierre auto-creadas
> **Origen**: `ALCONSULTING/propiedades-ecuador/knowledge/analisis-comercial-completo.md`

---

## Visión general

Inmobiliaria ecuatoriana liderada por Katerin Alfaro (admin/captadora) y Emilio Córdoba (gerente/closer). 40 propiedades en exclusividad. **El desafío estructural clave** es que un mismo anuncio genera 4 tipos de respuestas distintos que requieren rutas comerciales completamente distintas.

```mermaid
flowchart TB
    subgraph Z1["🤖 Zona 1 — Filtrado por bot"]
        E1[01 Lead nuevo]:::bot
        E2[02 En conversación]:::bot
        E3[03 Calificado]:::bot
        E4[04 Cita agendada]:::bot
        E5[05 Descartado]:::bot
        E1 --> E2 --> E3 --> E4
        E2 --> E5
    end

    subgraph Z2["👤 Zona 2 — Gestión humana"]
        H6[06 Atención virtual]:::humano
        H7[07 Visita agendada]:::humano
        H8[08 Visita realizada]:::humano
        H9[09 Negociación]:::humano
        H10[10 Seguimiento]:::seg
        H11[11 No calificado]:::nores
        H12[12 Oportunidad futura]:::humano
        H6 --> H7 --> H8 --> H9
        H9 --> H10
        H8 --> H11
        H8 --> H12
    end

    subgraph Z3["🏁 Cierre"]
        C13[13 Exclusividad firmada]:::ganado
        C14[Sin exclusividad]:::perdido
        G[Ganado]:::ganado
        P[Perdido]:::perdido
    end

    E4 --> H6
    H9 --> G
    H9 --> P
    H10 --> C13
    H10 --> C14

    classDef bot fill:#7c3aed,color:#fff
    classDef humano fill:#3b82f6,color:#fff
    classDef seg fill:#f59e0b,color:#000
    classDef nores fill:#9ca3af,color:#fff
    classDef ganado fill:#16a34a,color:#fff
    classDef perdido fill:#6b7280,color:#fff
```

---

## 4 canales de intención

| Canal | Descripción | Responsable | Bot especialista |
|---|---|---|---|
| **Lead comprador** | Quiere invertir o comprar una propiedad listada | Emilio | Bot Compra |
| **Captación** | Propietario quiere vender con la inmobiliaria | Katerin | Bot Captación |
| **Alianza** | Corredor externo propone trabajo conjunto | Katerin | Bot Alianza |
| **Requerimiento** | Cliente busca propiedad específica no listada | Katerin (deriva a Emilio si match) | Bot Requerimiento |

### Regla crítica de ruteo (canal Lead comprador)

Bifurcación interna:
- **"Sí, me interesa esta propiedad" → Ruta Emilio**: coordina visita o Zoom, da info técnica de suelo, pide cédula por seguridad
- **"No, busco otra diferente" → Ruta Katerin**: captura requerimiento, busca en inventario, deriva a Emilio si encuentra match

Ambas rutas con **validación anti-corredor**: pregunta si es comprador directo o intermediario.

---

## Etapas detalladas

### Zona 1 — Filtrado por bot (vacía cada 24h)

| # | Etapa | Color | Bot que llena CFs | Tags |
|---|---|---|---|---|
| 01 | Lead nuevo | violeta | Orquestador | — |
| 02 | En conversación | violeta | Orquestador → Especialista | — |
| 03 | Calificado | violeta | Especialista (las 3 preguntas) | `canal_X`, `calificado` |
| 04 | Cita agendada | violeta | Especialista | `cita_agendada` |
| 05 | Descartado | gris | Bot (corredor sospechoso, sin presupuesto, no responde) | `descartado_motivo` |

### Zona 2 — Gestión humana

| # | Etapa | Color | Responsable | Cuándo entra |
|---|---|---|---|---|
| 06 | Atención Virtual | azul | Emilio (compra) | Después de Zoom/llamada virtual |
| 07 | Visita agendada | azul | Responsable | Cuando se agenda visita presencial |
| 08 | Visita realizada | azul | Responsable | Post visita |
| 09 | Negociación | azul | Emilio | Oferta en curso o contrato firma |
| 10 | Seguimiento | amarillo | Responsable | Nurturing activo |
| 11 | No calificado | gris | Responsable | Revisar en 90 días |
| 12 | Oportunidad futura | azul | Responsable | Crédito bancario pendiente |

### Zona 3 — Cierre

| # | Etapa | Color | Tipo | Aplica a canal |
|---|---|---|---|---|
| 13 | Exclusividad firmada | verde | Salida ganada | Captación |
| — | Sin exclusividad | gris | Salida perdida | Captación |
| — | Ganado | verde | Auto GHL | Compra (venta cerrada) |
| — | Perdido | gris | Auto GHL | Compra (compró con otra) |

---

## Custom Fields por bot

```
📁 Bot Orquestador
   - canal_detectado        (TEXT: "compra / captacion / alianza / requerimiento")
   - bifurcacion_compra     (TEXT: "interesa_propiedad_listada / busca_otra")

📁 Bot Compra
   - presupuesto            (TEXT)
   - forma_pago             (TEXT: "cash / credito / mixto")
   - es_corredor_directo    (TEXT: "directo / intermediario")
   - cedula_validada        (TEXT: "si / no")

📁 Bot Captación
   - tipo_propiedad         (TEXT: "casa / departamento / terreno / oficina")
   - zona_propiedad         (TEXT)
   - estado_legal           (TEXT)
   - es_propietario_real    (TEXT: "si / no")

📁 Bot Alianza
   - propiedad_referida     (TEXT)
   - corredor_data          (TEXT: nombre + matricula)
   - formalidad_acordada    (TEXT)

📁 Bot Requerimiento
   - tipo_activo_buscado    (TEXT)
   - zona_buscada           (TEXT)
   - presupuesto_buscador   (TEXT)
   - uso_proyectado         (TEXT)

📁 Datos transversales
   - handoff_motivo         (TEXT)
   - origen_campana         (TEXT)
```

---

## Tags

```
canal_compra
canal_captacion
canal_alianza
canal_requerimiento

calificado
cita_agendada
descartado_corredor
descartado_sin_presupuesto

handoff_compra
handoff_captacion
handoff_alianza
handoff_requerimiento

visita_agendada
visita_realizada
negociacion
seguimiento_activo
oportunidad_futura
exclusividad_firmada
sin_exclusividad

stop_bot                    (auto)
transferencia_a_humano      (auto)
```

---

## Workflows asociados

23 workflows totales según el plan de implementación. Estructura general:

| Categoría | Workflows |
|---|---|
| **Routing canales** | wf-routing-compra, wf-routing-captacion, wf-routing-alianza, wf-routing-requerimiento |
| **Asignación inmediata** | wf-asignar-emilio (compra), wf-asignar-katerin (captacion+alianza+requerimiento) |
| **Handoffs bot** | wf-handoff-compra-cita, wf-handoff-captacion-completo, wf-handoff-alianza, wf-handoff-requerimiento |
| **Follow-up** | wf-follow-up-2h, wf-follow-up-24h, wf-revisar-90-dias |
| **Etapas humanas** | wf-visita-agendada, wf-visita-realizada, wf-negociacion, wf-exclusividad-firmada |
| **Notificaciones** | wf-notificar-emilio-cita, wf-notificar-katerin-captacion |
| **Validaciones** | wf-validar-cedula, wf-validar-corredor |

---

## Particularidades del caso

- **4 bots arquitectura**: orquestador único de entrada + 3 especialistas vía Transfer Bot atómico
- **Bifurcación interna canal Compra**: única que requiere AI Splitter (no Transfer Bot)
- **Bots como personas**: Bot Compra = "Emilio" (closer), Orquestador + Captación + Alianza + Requerimiento = "Katherine Alfaro" (memoria `project_propiedades_ecuador_bot_personas.md`)
- **Validación anti-corredor**: crítico el campo `es_corredor_directo` antes de avanzar
- **Inventario via Tables CSV**: 40 propiedades cargadas como CSV en KB (memoria reciente del módulo 07 de la guía técnica)
- **KB transversal compartida**: horarios, oficinas en Guayaquil, licencias, videos, análisis legal, CMA, FAQs

---

## Referencia al knowledge base

- `ALCONSULTING/propiedades-ecuador/knowledge/analisis-comercial-completo.md` — fuente primaria
- `ALCONSULTING/propiedades-ecuador/PLAN-IMPLEMENTACION.md` — master plan 10 fases
- `~/.claude/skills/_shared/ghl-docs/curso-andres/01-pipeline.md` — patrón general
- Memoria `project_propiedades_ecuador_estado.md` — snapshot del progreso
