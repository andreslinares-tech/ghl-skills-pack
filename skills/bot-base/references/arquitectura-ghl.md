# Arquitectura de Conversation AI en Go High Level / SHARP

## Versiones del producto

GHL ha iterado Conversation AI en 3 versiones. Saber cuál está usando el cliente define qué le podés ofrecer.

### V1 — Configure Intent (legacy)

- Un solo bot por subcuenta.
- Prompt monolítico en un solo campo.
- Una sola Knowledge Base compartida.
- Feature "Bot Trial" en pestaña separada.

Si un prompt tiene todo en un bloque sin separar Role/Task/Guidelines, probablemente viene de V1 y hay que portarlo a V2.

### V2 — Bot Goals (actual, default para cuentas modernas)

- **Múltiples bots por subcuenta** (ej: un bot para Q&A general, otro para appointment booking).
- Prompt dividido en 3 campos separados en la UI: **Personality Prompt**, **Objective**, **Additional Information**.
- **Bot Actions** como módulos separados: Appointment Booking, Trigger Workflow, Add Contact Info, Stop Bot.
- **Test Your Bot** integrado dentro de Bot Goals (ya no es pestaña aparte).
- **Transfer Employee Post Appointment Booking**: al terminar un Bot Action, se puede pasar la conversación a otro bot del mismo sistema.

V2 es donde trabajamos por default. Si el cliente está en V1, el primer paso es crear un bot nuevo en V2 y migrar el prompt.

### V3 — Guided Form (beta, sin prompt)

- Cero prompt. El usuario define objetivos en lenguaje natural (ej: "pide nombre", "pide email", "pregunta qué servicio le interesa") y el sistema los encadena.
- Brand Profile opcional: nombre del negocio, tipo, tono, idioma.
- "Skip if already filled" para no repetir preguntas que ya están en el contacto.
- Additional Instructions como campo libre para matices finos.

V3 es útil para bots de captura simple. Para lead qualification con criterio de cierre, upsells, o lógica condicional, V2 sigue siendo superior porque permite Script Flow explícito.

---

## Las 3 pestañas del bot (V2)

Cuando abrís un bot en GHL, ves 3 tabs:

### Bot Settings

- Bot name
- Bot type (Conversation AI normal vs workflow bot)
- Idioma
- Canales activos (WhatsApp, SMS, FB Messenger, IG DM, webchat)
- Initial Message (mensaje que siempre envía al iniciar conversación con un contacto nuevo)
- Behavior type

### Bot Training

- Asignación de Knowledge Bases desde el dropdown
- Máximo **7 KBs asignables por bot**
- Las KBs se crean en la sección separada "Knowledge Base" del menú izquierdo (hasta **15 KBs** por subcuenta)
- Cada KB acepta entrenamiento vía URLs y FAQs manuales (upload de archivos está en roadmap)
- Multi-KB permite que un mismo bot se entrene en fuentes distintas sin polución — ej: Bot A con KB-ofertas + KB-proceso; Bot B con KB-FAQ general

**Nota**: la KB "original" de cuentas viejas no se puede borrar — es la que usan los workflow bots legacy. El soporte multi-KB para workflow bots llega después.

### Bot Goals

- **Prompt section**: los 3 campos (Personality, Objective, Additional Information)
- **Setup your Actions**: configurar los Bot Actions
- **Test Your Bot**: sandbox para probar el prompt antes de deployar

---

## Bot Status (estado del bot por contacto)

Un bot puede estar en 3 estados para un contacto específico:

| Estado | Qué significa |
|---|---|
| **Active** | Responde todos los mensajes entrantes |
| **Sleep / Snooze** | Pausado temporalmente — por acción manual del staff, por un workflow, o por límites de mensajes |
| **Inactive** | Apagado para ese contacto hasta que se reactive manualmente |

**Sleep Timer**: se puede definir cuándo "despierta" el bot automáticamente (desde 5-10 minutos hasta indefinido).

Se gestiona desde el message composer de la pestaña Conversations, contacto por contacto.

Para apagado global condicional ("apagar el bot cuando staff responde manualmente"), se usa el workflow action **"Update Conversation AI Bot and Status"** — no el Stop Bot del bot.

---

## Transfer Employee Post Appointment Booking

Feature dentro del Bot Action "Appointment Booking". Permite que, al cerrar una cita, el bot pase la conversación a **otro bot** de la misma subcuenta.

Caso de uso típico: Bot 1 hace lead qualification → agenda call → transfiere a Bot 2 que hace nurturing/recordatorios hasta el día de la cita.

Se configura seleccionando el bot destino desde un dropdown dentro del Bot Action de Appointment Booking.

---

## AI Message Details (debugging)

En la vista de Conversations hay un icono "Response Info" en cada mensaje del bot. Al clickearlo muestra:

- Prompt completo que generó la respuesta
- Intent detectado
- Knowledge Base / data sources usadas
- Chat History relevante considerada
- Function calls ejecutadas

Útil para debuggear por qué el bot respondió algo raro. Desde ahí también se puede **editar la KB en caliente** si se detecta que una FAQ está mal entrenada — el fix se refleja en tiempo real.

---

## Mobile (beta)

Conversation AI funciona en las apps mobile de HighLevel y LeadConnector, pero el setup inicial siempre se hace en desktop. Dos modos:

- **Autopilot**: responde automáticamente con delay configurable
- **Suggestive**: el staff ve un borrador sugerido y lo aprueba/edita antes de enviar

Cambio entre modos solo desde desktop. Canales soportados en mobile: WhatsApp, FB Messenger, IG DM.
