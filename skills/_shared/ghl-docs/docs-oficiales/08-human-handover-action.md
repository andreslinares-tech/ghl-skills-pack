# Human Handover Action — doc oficial GHL

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000005615-conversation-ai-human-handover-action
> **Last updated (oficial):** 3 Jul 2025
> **Fetched:** 2026-05-08

## Qué hace

Transfiere conversaciones del bot a humanos del equipo cuando se disparan condiciones específicas. Sirve para:

- Prevenir frustración cuando el bot no puede resolver issues complejos
- Manejar pedidos directos de hablar con persona
- Gestionar misunderstandings o failures repetidos
- Mantener escalación seamless entre automatización y live support

## 3 escenarios prebuilt (triggers)

| Escenario | Descripción |
|---|---|
| **Human Requested** | El user pide explícitamente hablar con humano |
| **Lack of Information** | El AI no encuentra info relevante en su KB |
| **Failed to Resolve Issue** | Después de 2 retries fallidos |

---

## Setup paso a paso

### Step 1 — Navegar a Bot Goals

1. Click **AI Agents** desde sub-account
2. Click **Conversation AI** tab
3. Click bot **Name** o **Three Dots → Edit**
4. Click **Bot Goals** tab
5. Scroll a **Setup Your Actions** y click **Human Handover** button

### Step 2 — Seleccionar prebuilt scenarios

#### Human Requested
- **Enable Scenario** toggle
- Agregar custom phrases con **+ Add Example Phrase** button
- Ejemplos: *"I want to talk to a human"* | *"Can someone real help me?"* | *"Connect me to a person"*

#### Lack of Information
- **Enable Scenario** toggle
- Dispara cuando el AI no puede encontrar info relevante

#### Failed to Resolve Issue
- **Enable Scenario** toggle
- Dispara después de **máximo 2 retries**

### Step 3 — Post-handover configuration

| Field | Descripción |
|---|---|
| **Assign Conversation to a User** | Seleccionar usuario específico; opcionalmente skip si el contact ya tiene asignado |
| **Final Message** | Mensaje custom antes del handover (ej. *"Thank you! Someone from the team will get back to you."*) |
| **Bot Pause Behaviour** | Timer en **Days / Hours / Minutes** para reanudar el bot |
| **Create a Task** | Crea task automáticamente con **Due time: 24 horas** desde el trigger |
| **Create Tags** | Agrega tags al contact (default: `human_handover`) |

---

## Integración con workflows / notifications / assigned users

### Notifications

Configurar staff notifications en **Settings → My Staff → Edit → Notification Settings**:

Habilitar:
- *"When a conversation gets assigned to me"*
- *"When a task gets assigned to me"*
- Click **Save**

> Staff recibe alertas instantáneas cuando ocurre handover (si los settings están habilitados).

### Workflow integration

Cuando dispara handover:
1. Conversation se asigna al user especificado
2. Task creada con 24h deadline
3. Bot pausa por la duración configurada
4. Contact recibe el final message
5. Tag aplicado para reportería/automatización

---

## Limitations

- **Máximo 3 handover actions per bot**
- **Bot pause** soporta solo **Days / Hours / Minutes** (no semanas, no segundos)
- **Failed to Resolve Issue** limitado a **2 retries máximos**
- Si no hay team member asignado, la conversation queda **unassigned** hasta que un staff la claim

---

## Notas para skills (no parte de la doc)

- **Patrón estándar de Andrés**: en todo bot habilitar los 3 scenarios prebuilt con tu memoria `feedback_asignacion_inmediata_canal.md` aplicada — el user asignado debe ser el responsable del canal (ej. canal compra → Emilio).

- **Memoria `feedback_asignacion_inmediata_canal.md`**: todo WF Routing canal_<X> debe asignar user apenas entra el lead, no solo cuando califica. Esto se complementa con **Assign Conversation to a User** del Human Handover — el user ya estaba asignado por el WF de routing, así que el handover **no debería re-asignar** (usar el toggle "skip si ya está asignado").

- **Bot pause behaviour**: para clínicas/inmobiliarias, sugerencia default = 24 horas. Si el cliente responde fuera de horario, el bot debe poder retomar al día siguiente. La skill `bot-pro` debe documentar esta config por defecto.

- **Final Message**: en español cliente-facing (memoria `feedback_idioma_espanol_clientes_latam.md`). Ej: *"¡Gracias! En breve te contactará alguien del equipo."*

- **Create Task con 24h**: asegura que la conversation no queda perdida si el user asignado no la mira. Tu memoria sobre asignación inmediata + esto = redundancia útil.

- **Memoria `feedback_bot_blueprint_descripcion_previa.md`**: el blueprint del bot debe abrir con "Qué hace / Qué NO hace / Handoffs". Los handoffs aquí son los 3 scenarios prebuilt + cualquier Transfer Bot action. La skill debe listar los 3 explícitamente.

- **Custom phrases para Human Requested** — al armar el bot blueprint, sugerir lista en español:
  - "quiero hablar con una persona"
  - "atiéndame alguien real"
  - "necesito hablar con un humano"
  - "operadora"
  - "asesor"
  - (variantes regionales según el cliente)
