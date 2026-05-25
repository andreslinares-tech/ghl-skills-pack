# Transfer Bot Action — doc oficial GHL

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000005371-conversation-ai-transfer-bot-action
> **Last updated (oficial):** 11 Nov 2025
> **Fetched:** 2026-05-08

## Qué hace

Redirige conversaciones según lógica o triggers a uno de **4 destinos**:

1. **Live Chat** (humano)
2. **Workflow** (automatización)
3. **Another Bot** (handoff bot→bot)
4. **Conversation Inbox**

Es el puente entre automatización y live engagement para handoffs sin fricción.

## Cuándo usarla

- **Escalación** — rutear a live agents cuando la automatización no alcanza
- **Especialización** — derivar a bots topic-specific (sales vs support, o orquestador → especialista)
- **Automatización** — disparar workflows para tareas post-chat (booking, follow-ups)
- **Routing** — asignar a agents/teams específicos según expertise

---

## Campos de configuración

| Field | Descripción |
|---|---|
| **Transfer Type Dropdown** | Seleccionar destino: Live Chat / Workflow / Another Bot / Agent |
| **Destination Selection** | Elegir el bot, workflow, agent o team específico |
| **Optional Tags** | Aplicar tags antes del transfer (para tracking) |
| **Fallback Actions** | Configurar comportamiento si el transfer falla |

---

## Setup paso a paso

1. Navegar a **AI Agents** desde sidebar izquierdo
2. **Conversation AI → AI Agents** y abrir el bot
3. Abrir **Bot Goals** y click **Transfer Bot**
4. Elegir transfer type del dropdown
5. Customizar settings (tags, fallbacks)
6. Click **Save**

---

## Características clave

✅ **Chat history se preserva** entre transfers — *"the full conversation transcript is retained and visible to both bots and agents"*

✅ **Conditional routing disponible** — usar Condition Steps antes del transfer

✅ **Delay capability** — insertar Wait Steps antes del transfer

✅ **Context carries over by default** — no se pierde el contexto

⚠️ **Plan-dependent** — disponibilidad puede variar por subscription level

---

## FAQ

| Pregunta | Respuesta |
|---|---|
| ¿Qué pasa si no hay agents disponibles? | Falls back a bot steps, message delivery, o retry |
| ¿Se preserva history del transfer? | Sí, en Conversations inbox |
| ¿Filtros de agent? | Sí, soporta condiciones tipo "agent online only" |

---

## Notas para skills (no parte de la doc)

- ✅ **Tu memoria `feedback_bot_transfer_ghl.md` está validada por la doc oficial**: para handoff bot→bot en V2 usar **Transfer Bot action atómica**, no workflow con stop/activate. La doc confirma que **el chat history se preserva automáticamente** y que **el contexto carries over by default** — exactamente lo que decís en tu memoria.

- ✅ **Tu memoria `feedback_orquestador_sin_tags.md`**: el orquestador no aplica tags `canal_X` para derivar — coincide con que Transfer Bot es atómico. La doc menciona Optional Tags pero **para tracking, no para routing** — tu memoria está bien.

- **Patrón Propiedades Ecuador (4 bots)**:
  ```
  Bot Orquestador
     ├─ Transfer Bot → Bot Compra (canal "lead comprador")
     ├─ Transfer Bot → Bot Captación (canal "captación")
     ├─ Transfer Bot → Bot Alianza (canal "alianza")
     └─ Transfer Bot → Bot Requerimiento (canal "requerimiento")
  ```
  Cada Transfer Bot lleva tag opcional `canal_<X>` solo para reportería. La derivación es por la action, no por el tag.

- **Memoria `feedback_bot_transfer_ghl.md`**: máximo 5 frases de ejemplo por transfer. La doc no menciona este límite explícito (es práctica tuya por experiencia). Mantener en la skill `bot-pro`.

- **Workflows quedan solo para tareas paralelas** (mover pipeline + asignar user) — coincide con tu memoria. La doc menciona que Transfer Bot puede tener Workflow como destino, pero eso es para **disparar automatización adicional**, no para hacer el handoff per se.

- **Fallback Actions** — campo importante que la skill debe documentar siempre. Si el agent objetivo está offline o el bot destino no responde, el fallback evita conversaciones colgadas.
