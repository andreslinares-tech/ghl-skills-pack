# Bot Action — Add Contact Info (doc oficial GHL)

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000004097-bot-actions-add-contact-info
> **Last updated (oficial):** 6 Mar 2026
> **Fetched:** 2026-05-08

## Qué hace

Captura y almacena automáticamente datos del contact durante la conversación con el bot. Reduce data entry manual extrayendo info como business details, addresses, dates directo de las respuestas del cliente y guardándola en el contact record.

## Casos de uso

- Recolectar info del cliente durante appointment booking flows
- Capturar business details en conversación natural
- Actualizar contact profiles sin re-entry manual

---

## Campos del modal

| Field | Descripción |
|---|---|
| **Action Name** | Identifier custom (ej. *"Update Contact's Date of Birth"*) |
| **Which contact field to be updated** | Dropdown — name, phone, email, business name, date of birth, custom field, etc. |
| **What to update in the field** | Descripción corta del propósito del field |
| **Output Example (Custom Fields Only)** | Mínimo 2 ejemplos del formato esperado |

> ✅ **Tu memoria `feedback_ghl_add_contact_info_format.md` ya documenta estos 4 campos correctamente.** La doc oficial los confirma.

---

## Setup paso a paso

1. Navegar a **AI Agents → Conversation AI → Agents List** y abrir el agent
2. Seleccionar la tab **Bot Goals**
3. Scroll a **Setup your Actions** y elegir **Contact Info**
4. Configurar los 4 campos arriba
5. Click **Save**
6. Actualizar el **Additional Information** prompt del bot para pedir explícitamente los datos

## Setup Example (de la doc oficial)

Para recolectar múltiples campos antes del appointment booking, agregar al prompt:

> *"mandatory instruction: before booking an appointment always start the conversation by asking these question one after another:*
> *1. Ask the customer his name*
> *2. Ask the customer his email*
> *3. Ask the customer his phone*
> *4. Ask the customer his date of birthdate*
> *5. Ask the customer his business name"*

---

## Limitations

- **Solo actualiza campos vacíos** — no overwrite
- **Email y phone se actualizan automáticamente** — no hace falta la action explícita para esos
- **Limitado a cierto número de fields por action** — usar workflows para fields adicionales si excede
- **Cannot overwrite existing values** — si ya hay dato, no lo cambia
- **Requiere prompt instruction explícita** para que funcione (no es automático sin pedirlo en el prompt)

---

## Notas para skills (no parte de la doc)

- **Memoria `feedback_bot_custom_fields_text.md`**: los CFs que llena un bot van como **TEXT** (no dropdown/checkbox), agrupados en carpeta dedicada por bot. Esta limitación importa porque **Output Example** (campo 4) sirve para guiar al bot al formato del TEXT — no a un valor de un enum.
- **Memoria `feedback_ghl_add_contact_info_format.md`**: confirma los 4 campos con el último (Output Example) que es el más olvidado al documentar. La skill `bot-pro` debe siempre incluir los 4.
- **Carpeta dedicada por bot** — al crear los Custom Fields para un cliente, organizar:
  ```
  Custom Fields → 
    📁 Bot Orquestador (carpeta)
       - canal_detectado_text
       - intent_text
    📁 Bot Compra (carpeta)
       - presupuesto_text
       - forma_pago_text
       - es_corredor_text
    ...
  ```
- **Limitación "solo actualiza campos vacíos"** — relevante para conversaciones de seguimiento. Si un contact vuelve y su info cambió (ej. presupuesto subió), Add Contact Info NO va a actualizar. Para ese caso, usar workflow con **Update Contact Field** action.
- **Email y phone automáticos** — no hace falta documentar Add Contact Info actions para esos en el bot blueprint. Solo para los custom fields y los standard fields que NO son email/phone (name, business name, dates).
