# Pipeline Comercial — {{nombre_cliente}}

> **Cliente**: {{nombre_cliente}}
> **Tipo de negocio**: {{tipo_negocio}}
> **Canales de intención**: {{n_canales}}
> **Bots**: {{n_bots}} (orquestador + especialistas)
> **Generado**: {{fecha}}

---

## Visión general

Pipeline maestro organizado en **3 zonas funcionales** (memoria operativa de Andrés):

```mermaid
flowchart LR
    subgraph Z1["Zona 1 — Filtrado por bot 🤖"]
        E1[Lead nuevo]:::bot --> E2[En conversación]:::bot
        E2 --> E3[Calificado]:::bot
        E3 --> E4[Cita agendada]:::bot
        E2 --> E5[Descartado]:::bot
    end

    subgraph Z2["Zona 2 — Gestión humana 👤"]
        H1[Atención virtual]:::humano --> H2[Visita agendada]:::humano
        H2 --> H3[Visita realizada]:::humano
        H3 --> H4[Negociación]:::humano
        H4 --> H5[Seguimiento]:::humano
    end

    subgraph Z3["Zona 3 — Cierre 🏁"]
        C1[Ganado]:::ganado
        C2[Perdido]:::perdido
    end

    Z1 --> Z2 --> Z3

    classDef bot fill:#7c3aed,color:#fff,stroke:#a78bfa,stroke-width:2px
    classDef humano fill:#3b82f6,color:#fff,stroke:#93c5fd,stroke-width:2px
    classDef ganado fill:#16a34a,color:#fff,stroke:#86efac,stroke-width:2px
    classDef perdido fill:#6b7280,color:#fff,stroke:#9ca3af,stroke-width:2px
```

---

## Catálogo de etapas

| # | Etapa | Zona | Color | Responsable | CFs que llena | Tags asociados | Trigger entrada | SLA |
|---|---|---|---|---|---|---|---|---|
| 01 | {{nombre_etapa_1}} | Bot | violeta 🟣 | Bot {{nombre_bot}} | {{cfs_1}} | `canal_{{canal_1}}` | Lead entrante | 2h |
| 02 | {{nombre_etapa_2}} | Bot | violeta 🟣 | Bot | {{cfs_2}} | — | Bot inicia conversación | 4h |
| 03 | {{nombre_etapa_3}} | Bot | violeta 🟣 | Bot | {{cfs_3}} | `calificado` | Bot completa preguntas | 24h |
| 04 | {{nombre_etapa_4}} | Humano | azul 🔵 | {{responsable}} | — | `handoff_{{motivo}}` | Bot Trigger Workflow | 2h |
| 05 | {{nombre_etapa_5}} | Humano | azul 🔵 | {{responsable}} | — | — | Asesor confirma | 24h |
| 06 | {{nombre_etapa_6}} | Humano | azul 🔵 | {{responsable}} | — | — | Visita realizada | 48h |
| 07 | {{nombre_etapa_7}} | Humano | amarillo 🟡 | {{responsable}} | `seguimiento_motivo` | `seguimiento` | Sin respuesta 24h | 90 días |
| 08 | Ganado | Cierre | verde 🟢 | {{responsable}} | `monto_cerrado` | `ganado` | Manual | — |
| 09 | Perdido | Cierre | gris ⚪ | {{responsable}} | `motivo_perdida` | `perdido` | Manual | — |

> ⚠️ **Won y Lost se crean automáticamente en GHL** (doc oficial pipelines step-by-step). NO crear manualmente las etapas finales — solo documentarlas en el listado.

---

## Tags estándar

### Tags de canal
```
canal_{{canal_1}}
canal_{{canal_2}}
canal_{{canal_3}}
canal_{{canal_4}}
```

### Tags de handoff
```
handoff_{{motivo_1}}
handoff_{{motivo_2}}
handoff_{{motivo_3}}
```

### Tags de estado bot
```
no_responde
stop_bot                     (auto-generado por Bot Action)
transferencia_a_humano       (auto-generado por Human Handover)
```

### Tags operativos
```
calificado
seguimiento
ganado
perdido
```

---

## Custom Fields asociados

> Ver `02-custom-fields-tags-values/custom-fields.md` para schema completo.

Resumen rápido por carpeta de bot:
- **Bot Orquestador**: `canal_detectado`, `intent`
- **Bot {{Especialista_1}}**: {{cfs_especialista_1}}
- **Bot {{Especialista_N}}**: {{cfs_especialista_N}}
- **Datos transversales**: `handoff_motivo`, `origen_campana`

---

## Workflows asociados

> Ver `06-workflows/INDEX.md` para catálogo completo de los WFs.

Resumen de qué WF dispara qué:

| Etapa entrada | Workflow disparador | Tipo |
|---|---|---|
| Lead nuevo | `wf-01-lead-nuevo-entrante` | Trigger: Customer Replied |
| Calificado | `wf-02-routing-canal` | Trigger: Pipeline Stage Changed |
| Handoff agendar | `wf-03-handoff-agendar` | Trigger: Bot Action |
| Handoff imagen | `wf-04-handoff-imagen` | Trigger: Bot Action |
| Sin respuesta | `wf-05-follow-up-2h-24h` | Trigger: Wait + tag |
| ... | ... | ... |

---

## Notas de implementación

- **Naming**: español para nombres de etapas (cliente-facing). Términos técnicos GHL (Trigger, Action, etc.) en inglés.
- **Múltiples pipelines**: si el cliente requiere varios pipelines (B2C + B2B, distintos servicios), generar uno por cada o consolidar según volumen.
- **Etapas de error**: `Lead no responde` se agrega como etapa visible para tracking de leads que no contestaron la bienvenida.
- **Won/Lost**: GHL los crea automáticamente. Documentar las "salidas" del pipeline (Ganado / Perdido / Exclusividad firmada / Sin exclusividad) pero NO crearlos como etapas a configurar.

---

## Archivo HTML kanban

Ver `pipeline.html` (mismo directorio) para el kanban visual con cards numeradas, trigger violeta, SLA amarillo, fields celestes — listo para abrir en navegador.
