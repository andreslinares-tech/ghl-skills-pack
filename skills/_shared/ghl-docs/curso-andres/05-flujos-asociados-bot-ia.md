# Módulo 05 — Flujos asociados al bot de IA (handoffs)

> Transcripción del curso. Cómo Andrés arma los workflows que el bot dispara cuando detecta intent de handoff.

## Caso AL Odontología — 4 condiciones de handoff

| # | Handoff | Cómo se configura |
|---|---|---|
| 1 | **Agendar** | Workflow custom (Trigger Workflow desde bot) |
| 2 | **Imagen recibida** | Workflow custom (Trigger Workflow desde bot) |
| 3 | **Pregunta fuera de KB** | Pre-built en **Human Handover** (`Lack of Information`) |
| 4 | **Pedido explícito de humano** | Pre-built en **Human Handover** (`Human Requested`) |

> *"Por eso únicamente estos dos son los que nos interesaban."*

Los 2 últimos vienen pre-configurados en Bot Goals → Human Handover (ver `docs-oficiales/08-human-handover-action.md`). Los 2 primeros son workflows custom.

---

## Workflow disparado por bot — Handoff Agendar

### Cómo funciona

1. El bot detecta intent ("quiero agendar")
2. El bot ejecuta su Bot Action **Trigger Workflow**
3. El workflow se ejecuta y hace todo lo demás

### Pre-requisito — crear usuario humano

> *"Tienen que crear un usuario, de paso ya que estamos lo dejamos creadito."*

`Configuración → Mi personal → Añadir usuario` — ej. nombre `Atena`, correo, etc.

### Estructura del workflow

#### 1. Trigger — eliminado

> *"¿Por qué no tenemos disparador? Porque el bot lo va a meter automáticamente."*

Al crear el workflow desde la guía AI puede aparecer un **Workflow Trigger from Bot Actions** placeholder. Hay que **eliminarlo** porque el disparador real es la Bot Action del bot.

#### 2. Update Opportunity

| Campo | Valor |
|---|---|
| Pipeline | Pipeline de ventas |
| Stage | `Lead levanta la mano` (o similar) |

Mover el lead a la etapa correspondiente.

#### 3. Update Contact Field

| Campo | Valor |
|---|---|
| Field | `Handoff` (custom field) |
| Value | `Agendar` |

#### 4. Assign User

Asignar a Atena (la responsable humana).

#### 5. Stop Bot

Pausar el bot para que no siga interrumpiendo la conversación humana.

#### 6. Internal Notification

Avisar a Atena por SMS / WhatsApp / push:

> *"Hola {{user.first_name}}, {{contact.full_name}} con teléfono {{contact.phone}} quiere agendar tratamiento {{tipo_tratamiento}}."*

#### 7. Add Tag

Agregar tag `handoff_agendar` para reportería.

---

## Crear el workflow desde dentro del bot

### Vincular workflow → Bot Action

`AI Agents → Conversation AI → Lista de agentes → [bot] → Bot Goals → Setup your Actions → Trigger Workflow`

### Configuración del Trigger Workflow

| Campo | Valor |
|---|---|
| **Workflow** | Seleccionar el workflow creado (ej. "Handoff Agendar") |
| **Mini-prompt** | Cuándo dispara |

Ejemplo de mini-prompt:
> *"Si el paciente intenta sacar turno, agendar o ir presencialmente al clínico."*

> *"Esto tiene un mini prompt de cuando inicia el flujo de trabajo, que va a iniciar cuando el paseo termine."*

### Tip cuando no aparezca el workflow

> *"A veces lo toma o no. Sacar una captura de pantalla y se la dan a la IA y le dicen 'decime que tengo que poner acá'."*

---

## Handoff Imagen

Mismo patrón que Handoff Agendar, pero:

- **Mini-prompt**: *"Cuando el lead envía foto, video, audio extenso, archivos junto al bot. Aplica especialmente a fotos clínicas o radiografías."*
- **Mensaje al humano**: *"Hola {{user.first_name}}, {{contact.full_name}} con teléfono {{contact.phone}} envió una imagen, por favor contactalo."*
- No mueve a etapa (en este caso) — solo notifica.

> *"Como pueden ver la estructura es prácticamente la misma."*

---

## Workflow disparado por TAG — "Transferencia a humano"

Los handoffs pre-built (Human Requested + Lack of Information) **agregan automáticamente la tag `transferencia_a_humano`** al contact.

Esto permite armar un workflow que dispara al detectar esa tag:

### Trigger — Tag Added

| Campo | Valor |
|---|---|
| Trigger | **Tag Added** |
| Tag | `transferencia_a_humano` |

### Actions

- Send Internal Notification: *"{{contact.first_name}} levantó la mano, por favor contactarlo"*
- Redirect: a contacto + usuario asignado

### Quirk operativo

> *"A veces la plataforma no agarra las etiquetas o algo. Yo siempre la borro y la vuelvo a agregar."*

Cuando la tag se queda "pegada" (visible pero no dispara), workaround:
1. Click sobre la tag
2. Borrarla
3. Volverla a agregar

> *"Detalles ahí de la jerga."*

---

## Por qué este orden estructural

> *"Es tan importante primero crear el pipeline porque fíjense que el pipeline hace referencia a los campos personalizados y las automatizaciones a su vez hacen referencia al pipeline. No podemos tener uno sin el otro."*

```
Pipeline → CFs → Automatizaciones → Bot
   ↑          ↑          ↑
   └─ Refs ───┴──── Refs ┴── Refs
```

---

## Notas para skills

- **Skill `workflows-ghl`** debe generar **2 tipos** de workflows del bot:
  1. **Custom triggered** — donde el bot tiene Bot Action explícita (ej. Trigger Workflow para Agendar). El workflow no tiene trigger propio, lo dispara el bot.
  2. **Tag triggered** — donde el bot agrega tag automáticamente (handovers pre-built) y un workflow externo escucha esa tag.

- **Patrón canónico de Handoff custom** (extraído del módulo):
  ```
  1. (sin trigger — lo dispara el bot)
  2. Update Opportunity → mover etapa
  3. Update Contact Field → setear handoff motivo
  4. Assign User → responsable canal
  5. Stop Bot
  6. Internal Notification → avisar humano
  7. Add Tag → para reportería
  ```
  La skill debe replicar esta estructura para cada handoff custom del cliente.

- **Memoria `feedback_bot_transfer_ghl.md`**: para handoff bot→bot usar **Transfer Bot action atómica**. Para handoff bot→humano usar este patrón de Trigger Workflow + Stop Bot. Distinción importante.

- **Memoria `feedback_versionar_prompts_bots.md`**: los mini-prompts de Trigger Workflow también deben versionarse. Si el cliente cambia "agendar turno" → "reservar visita", crear `<bot>-vN+1.md` con el mini-prompt actualizado.

- **Memoria `feedback_orquestador_sin_tags.md`** — el orquestador no usa tags para derivar (usa Transfer Bot atómico). Pero los handoffs pre-built del Human Handover SÍ usan tags (`transferencia_a_humano`) — y eso está bien porque la tag dispara reportería, no routing.

- **Cross-ref doc oficial**:
  - Stop Bot config — ver `docs-oficiales/03-conversation-ai-flow-builder.md` (Bot Goals → Stop Bot condition)
  - Human Handover pre-built — ver `docs-oficiales/08-human-handover-action.md` (3 scenarios prebuilt)
  - Add Contact Info para `tipo_tratamiento`/`motivo_consulta` — ver `docs-oficiales/06-bot-actions-add-contact-info.md`
