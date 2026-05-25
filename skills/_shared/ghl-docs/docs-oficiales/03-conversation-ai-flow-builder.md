# Conversation AI Flow Builder — doc oficial GHL

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000006515-conversation-ai-flow-builder
> **Last updated (oficial):** 10 Apr 2026
> **Fetched:** 2026-05-08

## Qué es

> *"A visual tool used to design structured, goal-oriented conversations for your AI bot."*

Es un **builder visual** parecido a Automations Workflow builder pero opera distinto en ejecución y trigger logic.

## Distinción clave: Flow-Based Bots vs Unassigned Bots

| Característica | Flow-Based Bot | Unassigned Bot |
|---|---|---|
| Asignado a un flow | ✅ exclusivamente | ❌ |
| Disponible en Conversation AI Trigger (workflows) | ❌ | ✅ |
| Puede usar Flow Builder | ✅ | ❌ |

> *Esto significa que un bot Flow-Based NO se puede llamar desde un workflow estándar.*

## Cómo acceder

`AI Agents → Conversation AI → Create Bot button → Create New Bot button (Flow Based Builder)`

## Setup en 3 fases

### Fase 1 — Bot Settings tab

- **Name the bot** — identifier descriptivo
- **Set Bot Status** — switch a **Auto Pilot**
- **Select communication channels** — habilitar/deshabilitar SMS, Instagram, Facebook, etc.
- **Set max messages** — recomendado ~100 para conversaciones extendidas
- **Save the bot settings**

### Fase 2 — Bot Goals tab

Establece **personalidad e intent globales** (se aplican a todas las flow actions).

#### Configure Tone
- Seleccionar uno o más keywords (ej. "friendly and confident")

#### Define Personality & Style
- Frases descriptivas con merge fields
- Ej: `{{ai.business_name}}`

#### Describe Intent
- Especificar objetivos de conversación con merge fields
- Ej: `{{ai.goals}}`

#### Provide Business Context
- Guidelines explícitas + ejemplos
- Ej: *"avoid: How may I assist you today?, use: Hey, how's it going?"*

#### Set Unique Conditions
- **Stop Bot** — frenar flow ante vulgar language o "stop" command
- **Human Handover** — transferir a humano cuando el bot no tiene respuesta
- **Auto Followup** — *Coming soon*

#### Toggle Appointment Options
- **Cancel** — permitir cancellations
- **Reschedule** — permitir rescheduling

> Save Bot Goals antes de continuar.

### Fase 3 — Launch Flow Builder

`Bot Goals tab → Click Launch Flow Builder button`

Indicador visual: aparece "Back to Conversation AI" y "Test Bot" (NO "Workflow").

---

## Componentes del Flow

### Trigger único: "Chat Initiated"

> *"The default trigger is Chat Initiated. This trigger is the only way to start the flow."*

Custom Triggers solo disparan después que el contacto llega a un nodo **[END]**.

### Tipos de nodos

**Nodos [END]**:
> *"[END] nodes... mean the end of the objectives, not the end of the flow/chat."*

La conversación continúa sin objetivos a menos que se termine explícitamente con la action **End Conversation**.

### Transitions & Branching

Conexiones entre actions = camino de la conversación. Usar **If/Else conditionals** para rutear según trigger:
- Branch Workflow Trigger Is Chat Initiated
- Branch Workflow Trigger is Custom Trigger 1/2/3

---

## AI Actions disponibles

Click en el ícono **+** para agregar actions. Todas las actions heredan el contexto de Bot Goals.

### Capture Information (Qualify)

Loopea autónomamente hasta cumplir objective o llegar a exit condition.

| Field | Descripción |
|---|---|
| **Describe the objective** | Max 500 chars (ej. "determine the name of the user") |
| **Update contact field** | Mapeo opcional a campo Contact (ej. First Name) |
| **Additional instructions** | Contexto y reglas de soporte |
| **Response example** | Especificar formato (ej. "Specify USD currency: $#,###") |
| **Skip objective if field is already filled out** | Auto-skip si Contact ya tiene el dato |
| **Maximum attempts** | Integer; bot frena después de X attempts |
| **Don't proceed if criteria not met** | Termina el flow con closing message |
| **Add a tag** | Aplica tag al completar (ej. `[AI qualified]`) |

### Book Appointment

Loopea hasta cumplir objective o exit clear (ej. "I don't want to book").

| Field | Descripción |
|---|---|
| **Enter the prompt for calendar booking** | Mensaje de incentivo |
| **Select calendar** | Dropdown |
| **Appointment Booked** | Branch de éxito |
| **Appointment not booked** | Branch de fracaso |

### End Conversation

Termina el flow definitivamente.

| Field | Descripción |
|---|---|
| **End custom message** | Mensaje literal (AI no modifica) |
| **Reactivate after bot** | Checkbox para reactivación delayed |
| **Reactivate after value** | Cantidad de tiempo |
| **Reactivate after unit** | hours/days/etc. |

### AI Splitter

Analiza data existente; **no envía mensajes ni captura info**.

| Field | Descripción |
|---|---|
| **Description** | Lógica de branching (ej. "What type of car does the Contact own?") |
| **No condition met** | Branch catchall por default |
| **Branches** | Múltiples opciones para AI routing |

### AI Message

Ejecución única; genera respuesta basada en contexto.

| Field | Descripción |
|---|---|
| **Enter the prompt for the message** | Describir el tipo de mensaje deseado |
| **Wait for contact reply** | Checkbox para pausar pendiente respuesta |

### Custom Message

Ejecución única; **texto literal sin modificación**.

| Field | Descripción |
|---|---|
| **Enter the message** | Texto exacto |
| **Wait for contact reply** | Checkbox |

### Transfer Bot

Transfiere contact a otro bot; **sale del flow permanentemente**.

> *"This will transfer the contact to a different bot and exit this flow; it will not return."*

| Field | Descripción |
|---|---|
| **Select bot to transfer to** | Dropdown |

### Continue Conversation

Habilita freeform chat en nodos [END].

| Field | Descripción |
|---|---|
| **Additional instructions** | Guidelines para diálogo post-objective |

---

## AI Triggers

### Chat Initiated (default)
Único punto de entrada. No customizable.

### Custom Triggers
- **Disponibilidad**: hasta 3 custom triggers por flow
- **Cuándo disparan**: solo después que el contact llega a [END] node (mid-flow no soportado todavía)
- **Configuración**:
  - **Choose Custom Trigger** — opciones pre-built o creación custom
  - **Describe the trigger condition** — descripción en lenguaje natural
  - **Priority** — escala 1-10 (mayor = dispara primero)
  - **Sensitivity**:
    - **Low** — improbable que rompa el flow
    - **Medium** — AI decide si rompe
    - **High** — casi siempre rompe para disparar

### Cambiar el path de un Custom Trigger

1. Click **break link icon** abajo del Custom Trigger
2. En el modal, click **Remove Path** button
3. Click action deseada (las aceptables se highlightean en verde)

---

## Best practices (según la doc)

- Usar **Capture Information** para qualification — loop automático hasta cumplir criteria
- Setear **realistic max attempts** — evitar bot frustrante
- Combinar triggers con **If/Else** para routing sofisticado sin complejidad
- Aprovechar **Bot Goals context** — todas las actions heredan personalidad e intent
- Usar **Transfer Bot estratégicamente** — separar paths con contextos conflictivos
- En Bot Goals: **estilo de comunicación explícito**, evitar instrucciones vagas, dar ejemplos concretos

## Limitations

1. **Single Entry Point** — solo "Chat Initiated" arranca el flow
2. **Custom Trigger Timing** — solo disparan en [END] nodes (mid-flow coming)
3. **No Return from Transfer** — transfer a otro bot sale permanentemente (a menos que haya reverse transfer)
4. **[END] Node Behavior** — llegar a [END] no detiene el chat — requiere **End Conversation** action explícita
5. **Bot Status Lock** — flow-based bots no pueden usar Conversation AI Trigger en workflows
6. **Auto Followup** — *Coming soon*

## Notas operativas clave

> *"The Capture & Qualify action and Book Appointment action will loop autonomously until it achieves its objective or an exit criteria is reached."*

> *"Other message actions will just send the one message without trying to achieve anything."*

---

## FAQs

| Pregunta | Respuesta |
|---|---|
| ¿Otro trigger que no sea Chat Initiated? | No. Es el único entry point. |
| ¿[END] node detiene la conversación? | No. Termina solo el objective path. Usar **End Conversation** para detener definitivamente. |
| ¿Qué actions loopean hasta completar? | **Capture Information (Qualify)** y **Book Appointment**. |
| ¿AI Message vs Custom Message? | AI Message = generación context-aware. Custom Message = texto literal. |
| ¿Transfer entre bots mid-flow? | Sí, con **Transfer Bot** action. El contact sale del flow original permanentemente. |

---

## Notas para skills (no parte de la doc)

- **Architecture choice**: para clientes tipo Propiedades Ecuador (4 bots: orquestador + 3 especialistas) — el orquestador puede ser **Flow-Based** con **Transfer Bot actions** hacia los especialistas. Los especialistas pueden ser unassigned para que se llamen también desde workflows.
- **Memoria `feedback_bot_transfer_ghl.md`**: tu patrón de handoff bot→bot usa **Transfer Bot action atómica** — coincide con la doc oficial. Ya validado.
- **Memoria `feedback_orquestador_sin_tags.md`**: el orquestador no aplica tags `canal_X` para derivar. Coincide con que Transfer Bot es atómico, no necesita tags intermedios.
- **Custom Triggers limitados a 3** — relevante para diseñar el orquestador. Si tenés 4 canales (compra, captación, alianza, requerimiento), no entran 4 custom triggers en un solo flow → mejor usar **AI Splitter** action que sí permite múltiples branches.
- **Memoria `feedback_bot_blueprint_descripcion_previa.md`**: el blueprint de bot debe abrir con "Qué hace / Qué NO hace / Handoffs". Los handoffs aquí son las **Transfer Bot actions** + condiciones de Human Handover en Bot Goals.
