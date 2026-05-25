# Ejemplo: Pipeline AL Odontología

> **Tipo de negocio**: Clínica dental (B2C)
> **Canales de intención**: 1 (consulta tratamiento)
> **Bots**: 1 (Bot Atena)
> **Etapas**: 8 + 2 cierre auto-creadas
> **Origen**: `ALCONSULTING/AL ODONTOLOGÍA/knowledge/bot-atena-v0.md`

---

## Visión general

Cliente: clínica dental en Neuquén operada por la odontóloga Atena. El bot Atena (que se hace pasar por la dueña) responde 24/7, califica leads y levanta la mano cuando hay intención de agendar.

```mermaid
flowchart LR
    subgraph Z1["🤖 Zona 1 — Bot"]
        E1[01 Lead nuevo]:::bot
        E2[02 En conversación]:::bot
        E1 --> E2
    end

    subgraph Z2["👤 Zona 2 — Humana"]
        H4[04 Handoff Atena]:::humano
        H5[05 Turno confirmado]:::humano
        H6[06 Consulta+Diagnóstico]:::humano
        H7[07 Lead no asiste]:::nores
        H8[08 Seña enviada]:::humano
        H4 --> H5 --> H6
        H6 --> H7
        H6 --> H8
    end

    subgraph Z3["🏁 Cierre"]
        G[Ganado]:::ganado
        P[Perdido]:::perdido
    end

    E2 --> H4
    H8 --> G
    H7 --> P

    classDef bot fill:#7c3aed,color:#fff
    classDef humano fill:#3b82f6,color:#fff
    classDef nores fill:#f59e0b,color:#000
    classDef ganado fill:#16a34a,color:#fff
    classDef perdido fill:#6b7280,color:#fff
```

---

## Etapas

| # | Etapa | Zona | Color | Responsable | CFs | Tags | Trigger entrada | SLA |
|---|---|---|---|---|---|---|---|---|
| 01 | Lead nuevo | Bot | violeta 🟣 | Bot Atena | — | — | Customer Replied (WhatsApp/SMS) | inmediato |
| 02 | En conversación con bot | Bot | violeta 🟣 | Bot Atena | `tipo_tratamiento`, `motivo_consulta`, `urgencia` | — | Bot inicia preguntas | 30 min |
| 04 | Handoff Atena (4 sub-motivos) | Humano | azul 🔵 | Atena (humana) | `handoff_motivo` | `handoff_agendar` / `handoff_imagen` / `handoff_no_se` / `handoff_pedido_humano` | Bot Trigger Workflow | 2h |
| 05 | Turno confirmado | Humano | azul 🔵 | Atena | `turno_fecha` | `turno_confirmado` | Atena confirma cita | 24h |
| 06 | Consulta + diagnóstico | Humano | azul 🔵 | Atena | — | — | Paciente asiste a la cita | inmediato |
| 07 | Lead no asiste | Humano | amarillo 🟡 | Atena | `motivo_no_asiste` | `no_asiste` | Tiempo > 30 min sin check-in | recontactar |
| 08 | Seña enviada | Humano | verde 🟢 | Atena | `monto_sena` | `sena_enviada` | Paciente paga seña | inmediato |
| — | Ganado | Cierre | verde 🟢 | Auto GHL | — | `ganado` | Manual | — |
| — | Perdido | Cierre | gris ⚪ | Auto GHL | — | `perdido` | Manual | — |

> **Nota**: `Lead caída` en el blueprint original = etapa Perdido auto-creada por GHL.

---

## Custom Fields que llena el bot

```
📁 Bot Atena
   - tipo_tratamiento     (TEXT, output: "odontología general / armonización facial / implantología / cirugía")
   - motivo_consulta      (TEXT, output: frase corta que resume necesidad)
   - urgencia             (TEXT, output: "urgente / moderada / baja / no mencionada")

📁 Datos transversales
   - handoff_motivo       (TEXT, output: "agendar / imagen / no_se / pedido_humano")
   - origen_campana       (TEXT, output: nombre de campaña Meta)
```

---

## Tags asociados

```
canal_consulta              (único canal)
handoff_agendar
handoff_imagen
handoff_no_se
handoff_pedido_humano
no_responde
no_asiste
turno_confirmado
sena_enviada
ganado
perdido
stop_bot                    (auto)
transferencia_a_humano      (auto)
```

---

## Workflows asociados

| Etapa | Workflow | Tipo |
|---|---|---|
| 01 → 02 | `wf-01-lead-nuevo-entrante` | Customer Replied |
| 02 → 04 (agendar) | `wf-02-handoff-agendar` | Bot Trigger Workflow |
| 02 → 04 (imagen) | `wf-03-handoff-imagen` | Bot Trigger Workflow |
| 02 → 04 (no se) | `wf-04-handoff-no-se` | Bot Trigger Workflow |
| 02 → 04 (humano) | `wf-05-handoff-pedido-humano` | Bot Trigger Workflow (pre-built Human Requested) |
| Sin respuesta | `wf-06-follow-up-2h-24h` | Wait + tag |
| 05 → 06 | `wf-07-recordatorio-turno` | Pipeline Stage Changed |

Total: **7 workflows**.

---

## Particularidades del caso

- **Bot personalizado como humano**: Atena se presenta como la odontóloga real, no "del equipo de la clínica" (memoria `feedback_propiedades_ecuador_bot_personas.md` aplica también acá).
- **No agenda directo**: el bot detecta intención de agendar pero NO usa Appointment Booking. Levanta la mano y deja que Atena (humana) confirme manualmente.
- **Maneja audios e imágenes**: pacientes mandan radiografías → handoff específico.
- **Pago de seña post-handoff**: la seña se paga después que Atena confirma turno (no antes).

---

## Referencia al knowledge base

- `~/.claude/skills/_shared/ghl-docs/curso-andres/01-pipeline.md` — patrón general
- `ALCONSULTING/AL ODONTOLOGÍA/knowledge/bot-atena-v0.md` — spec original (650 líneas)
