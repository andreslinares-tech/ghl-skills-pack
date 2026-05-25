# Plantilla — WF Handoff Bot → Humano (genérico)

> Workflow que se dispara cuando el bot detecta intención de handoff (agendar, pedido humano, etc.) y necesita transferir la conversación a un humano.
> **NO tiene trigger propio** — lo dispara el bot via Bot Action `Trigger Workflow`.
> Memoria `feedback_bot_transfer_ghl.md`: para handoff bot→humano usar este patrón (Trigger Workflow + Stop Bot). Para handoff bot→bot usar Transfer Bot atómico (no este WF).

---

## Sección 1 — Instrucciones manuales UI

### Trigger

| Campo | Valor |
|---|---|
| **Trigger** | (sin trigger — lo dispara el bot) |

> ⚠️ Cuando creás el WF desde la guía AI puede aparecer un **Workflow Trigger from Bot Actions** placeholder. **Eliminarlo** — no es necesario porque el disparador real es la Bot Action.

### Actions en orden

#### 1. Update Opportunity → mover etapa

| Campo | Valor |
|---|---|
| **Action** | Update Opportunity |
| **Pipeline** | (pipeline maestro del cliente) |
| **Stage** | `Lead levanta la mano` o etapa específica del handoff (ej. `Handoff Atena (Agendar)`) |

#### 2. Update Contact Field → setear motivo de handoff

| Campo | Valor |
|---|---|
| **Action** | Update Contact Field |
| **Field** | `handoff_motivo` |
| **Value** | `agendar` / `imagen` / `pedido_humano` / `otro` (según el WF concreto) |

#### 3. Assign User → responsable del canal

| Campo | Valor |
|---|---|
| **Action** | Assign User |
| **User** | {{responsable_canal}} (ej. Emilio para canal compra, Atena para clínica) |

> Si memoria `feedback_asignacion_inmediata_canal.md` aplicó antes (asignación al entrar el lead), usar opción **"skip si ya está asignado"** para no re-asignar.

#### 4. Stop Bot

| Campo | Valor |
|---|---|
| **Action** | Stop Bot |

> Importante: el bot debe pausarse para no interrumpir la conversación humana. Sin Stop Bot, sigue respondiendo.

#### 5. Send Internal Notification

Avisar al humano que tiene un handoff.

| Campo | Valor |
|---|---|
| **Channel** | App Push del usuario asignado |
| **Message** | *"Handoff {{handoff_motivo}}: {{contact.full_name}} ({{contact.phone}}) quiere {{handoff_motivo}}. Detalles: {{contact.tipo_tratamiento}} / {{contact.intent}}."* |

#### 6. Add Tag

| Campo | Valor |
|---|---|
| **Tag** | `handoff_{{motivo}}` (ej. `handoff_agendar`) |

---

## Sección 2 — Prompt para Workflow AI Builder

```
Crea un workflow de handoff bot a humano.

Trigger: NO incluir trigger automático — este workflow lo dispara el bot via Bot Action Trigger Workflow. Si el AI Builder agrega un trigger por defecto Workflow Trigger from Bot Actions, dejarlo así, no agregarle filtros.

Paso 1: Update Opportunity. Pipeline = pipeline maestro. Stage = Lead levanta la mano (o Handoff {{motivo}} según el cliente).

Paso 2: Update Contact Field. Field = handoff_motivo. Value = {{motivo}} (ej. agendar / imagen / pedido_humano).

Paso 3: Assign User al responsable. Skip si ya está asignado para no re-asignar.

Paso 4: Stop Bot. Esto pausa el bot para que no interrumpa la conversación humana.

Paso 5: Send Internal Notification al usuario asignado vía App Push. Message = "Handoff {{motivo}}: {{contact.full_name}} ({{contact.phone}}) quiere {{motivo}}. Detalles importantes del lead: {{contact.tipo_tratamiento}}, {{contact.intent}}, otros campos relevantes". Usar merge tags GHL nativos.

Paso 6: Add Tag con valor handoff_{{motivo}} para reportería.

Paso 7: End workflow.

Importante: NO mandar mensaje al lead desde este WF. El lead ya está esperando respuesta humana. Si querés enviar un "ya te conectamos con un humano", agregar Send Custom Message con prompt suave antes del Stop Bot.
```

---

## Mini-prompt de la Bot Action que dispara este WF

> Lo configurás en `Bot Goals → Setup your Actions → Trigger Workflow` del bot.

Ejemplo para handoff Agendar:
```
Si el paciente intenta sacar turno, agendar o ir presencialmente al consultorio.
```

Ejemplo para handoff pedido humano explícito:
```
Si el cliente pide explícitamente hablar con una persona, asesor, o humano.
```

> Memoria implícita: máximo 5 frases de ejemplo por trigger.

---

## Variantes para crear

A partir de esta plantilla, crear N WFs de handoff distintos según los handoffs del cliente:

| WF | Motivo | Etapa destino | Asignar a |
|---|---|---|---|
| `wf-handoff-agendar` | `agendar` | Handoff (Agendar) | responsable agendamiento |
| `wf-handoff-imagen` | `imagen` | Handoff (Imagen) | responsable triage |
| `wf-handoff-pedido-humano` | `pedido_humano` | Handoff (Humano) | responsable canal |
| `wf-handoff-no-se` | `no_se_responder` | Handoff (Otro) | supervisor |

---

## Cómo se conecta con Human Handover pre-built

Hay 2 formas de handoff bot→humano:

### Custom (este WF)
- Bot Action `Trigger Workflow` → ejecuta este WF
- Útil para handoffs específicos (agendar, imagen, intent particular)
- Configuración: en Bot Goals → Setup Your Actions → Trigger Workflow

### Pre-built del Bot
- Bot Goals → Human Handover scenarios (Human Requested / Lack of Information / Failed to Resolve)
- Aplica tag `transferencia_a_humano` automáticamente
- Hay que crear un WF separado tag-triggered (ver `wf-transferencia-a-humano-tag.md` o similar)

> Cross-ref `~/.claude/skills/_shared/ghl-docs/docs-oficiales/08-human-handover-action.md` para detalle.
