# Ejemplo: Workflows AL Odontología

> **Total: 7 workflows**
> Caso simple — 1 bot (Atena), 1 canal, sin paralelización
> Origen: `ALCONSULTING/AL ODONTOLOGÍA/knowledge/bot-atena-v0.md`

---

## INDEX

| # | Workflow | Carpeta | Trigger |
|---|---|---|---|
| 01 | Lead nuevo entrante | Bot | Customer Replied (WhatsApp/SMS) |
| 02 | Handoff Atena (Agendar) | Bot | Bot Trigger Workflow |
| 03 | Handoff Atena (Imagen) | Bot | Bot Trigger Workflow |
| 04 | Handoff Atena (No sé) | Bot | Bot Trigger Workflow |
| 05 | Handoff Atena (Pedido Humano) | Bot | Tag Added: `transferencia_a_humano` (pre-built) |
| 06 | Follow-up 2h y 24h | Proceso comercial | Tag Added: `no_responde` |
| 07 | Recordatorio turno confirmado | Proceso comercial | Pipeline Stage Changed → `Turno confirmado` |

Canal: WhatsApp no oficial (SMS) según `bot-atena-v0.md` — el cliente arrancó así para simplificar.

---

## WF 01 — Lead nuevo entrante

### Sección 1 — Manual UI

**Trigger**: Customer Replied | Reply Channel: SMS

**Actions**:
1. Send SMS: bienvenida
   ```
   Hola {{contact.first_name}}, soy Atena de la clínica 👋

   ¿En qué te puedo ayudar hoy? Limpieza, ortodoncia, blanqueamiento, urgencia...
   ```
2. Wait for Contact Reply (Reply To = SMS, timeout 2h)
3. **Si responde**: Trigger Bot Atena
4. **Si NO responde** (timeout): Add Tag `no_responde` + Update Opportunity → `Lead no responde`

### Sección 2 — Prompt AI Builder

```
Crea un workflow de inicio del bot Atena.

Trigger: Customer Replied. Filtro: Reply Channel = SMS.

Paso 1: Send SMS de bienvenida con merge tags directos. Mensaje: "Hola {{contact.first_name}}, soy Atena de la clínica. ¿En qué te puedo ayudar hoy? Limpieza, ortodoncia, blanqueamiento, urgencia...". Usar variables nativas GHL.

Paso 2: Wait for Contact Reply. IMPORTANTE: Reply To = SMS explícito. Timeout = 2 horas.

Paso 3: Branch SI respondió → Trigger Bot Atena (la action que activa el bot Conversation AI).

Paso 4: Branch NO respondió (timeout) → Add Tag no_responde + Update Opportunity moviéndolo a stage Lead no responde + End.

No incluir actions adicionales. Mantener el WF simple, este es solo el punto de entrada.
```

---

## WF 02 — Handoff Agendar

### Sección 1 — Manual UI

**Trigger**: (sin trigger — lo dispara el bot via Bot Action `Trigger Workflow`)

**Actions**:
1. Update Opportunity → stage `Handoff Atena (Agendar)`
2. Update Contact Field → `handoff_motivo` = `agendar`
3. Assign User → Atena (humana)
4. Stop Bot
5. Send Internal Notification (App Push a Atena):
   ```
   📅 Handoff agendar: {{contact.full_name}} ({{contact.phone}}) quiere agendar.
   Tratamiento: {{contact.tipo_tratamiento}}.
   Motivo: {{contact.motivo_consulta}}.
   ```
6. Add Tag `handoff_agendar`

### Sección 2 — Prompt AI Builder

```
Crea un workflow de handoff agendar.

Trigger: NO incluir trigger automático — este WF lo dispara el bot Atena via Bot Action Trigger Workflow.

Paso 1: Update Opportunity. Pipeline = pipeline maestro AL Odontología. Stage = Handoff Atena (Agendar).

Paso 2: Update Contact Field handoff_motivo = agendar.

Paso 3: Assign User a Atena (humana). Skip si ya está asignado.

Paso 4: Stop Bot.

Paso 5: Send Internal Notification a Atena via App Push. Message = "📅 Handoff agendar: {{contact.full_name}} ({{contact.phone}}) quiere agendar. Tratamiento: {{contact.tipo_tratamiento}}. Motivo: {{contact.motivo_consulta}}. Urgencia: {{contact.urgencia}}".

Paso 6: Add Tag handoff_agendar.

Paso 7: End.

Mini-prompt para la Bot Action que dispara este WF: "Si el paciente intenta sacar turno, agendar, o ir presencialmente al consultorio".
```

---

## WF 03 — Handoff Imagen

### Sección 1 — Manual UI

**Trigger**: (sin trigger — bot lo dispara)

**Actions**:
1. Update Contact Field → `handoff_motivo` = `imagen`
2. Assign User → Atena
3. Stop Bot
4. Send Internal Notification (App Push):
   ```
   📷 Imagen recibida: {{contact.full_name}} ({{contact.phone}}) envió una imagen.
   Tratamiento consultado: {{contact.tipo_tratamiento}}.
   Por favor abrir la conversación para ver la imagen.
   ```
5. Add Tag `handoff_imagen`

### Sección 2 — Prompt AI Builder

```
Crea un workflow de handoff por imagen recibida.

Trigger: NO incluir trigger — bot lo dispara via Bot Action Trigger Workflow.

Paso 1: Update Contact Field handoff_motivo = imagen.

Paso 2: Assign User a Atena (skip si ya asignado).

Paso 3: Stop Bot.

Paso 4: Send Internal Notification via App Push. Message = "📷 Imagen recibida: {{contact.full_name}} ({{contact.phone}}) envió una imagen. Tratamiento consultado: {{contact.tipo_tratamiento}}. Por favor abrir la conversación para ver la imagen".

Paso 5: Add Tag handoff_imagen.

Paso 6: End.

NO incluir Update Opportunity — la imagen no implica avance de etapa. NO mandar mensaje al cliente.

Mini-prompt para la Bot Action: "Cuando el paciente envía foto, video, audio extenso, o archivo. Aplica especialmente a fotos clínicas, radiografías, dolor".
```

---

## WF 04 — Handoff "No sé"

### Sección 1 — Manual UI

**Trigger**: (sin trigger)

**Actions**:
1. Update Contact Field → `handoff_motivo` = `no_se`
2. Assign User → Atena
3. Stop Bot
4. Send Internal Notification: *"❓ Atena necesita ayuda con {{contact.full_name}}. El bot no supo responder. Última pregunta: {{contact.last_message}}."*
5. Add Tag `handoff_no_se`

### Sección 2 — Prompt AI Builder

```
Crea un workflow de handoff cuando el bot no sabe responder.

Trigger: NO incluir.

Paso 1: Update Contact Field handoff_motivo = no_se.
Paso 2: Assign User a Atena (skip si ya).
Paso 3: Stop Bot.
Paso 4: Send Internal Notification. Message = "❓ Atena necesita ayuda con {{contact.full_name}} ({{contact.phone}}). El bot no supo responder. Última pregunta del paciente: {{contact.last_message}}".
Paso 5: Add Tag handoff_no_se.
Paso 6: End.

Mini-prompt Bot Action: "Cuando no tengas información para responder o el paciente pregunte algo fuera de tu KB".
```

---

## WF 05 — Handoff Pedido Humano (pre-built)

### Sección 1 — Manual UI

**Trigger**: Tag Added → `transferencia_a_humano` (auto-aplicada por Human Handover pre-built del bot)

**Actions**:
1. Borrar la tag y volver a aplicarla (quirk del módulo 05 — *"a veces se queda pegada"*)
2. Update Opportunity → stage `Handoff Atena (Humano)`
3. Update Contact Field → `handoff_motivo` = `pedido_humano`
4. Assign User → Atena
5. Send Internal Notification: *"🤝 {{contact.full_name}} pidió hablar con humano."*

### Sección 2 — Prompt AI Builder

```
Crea workflow de transferencia a humano triggered por tag.

Trigger: Tag Added. Tag = transferencia_a_humano.

Paso 1: Remove Tag transferencia_a_humano + Add Tag transferencia_a_humano (quirk de GHL para asegurar que dispare).

Paso 2: Update Opportunity. Stage = Handoff Atena (Humano).

Paso 3: Update Contact Field handoff_motivo = pedido_humano.

Paso 4: Assign User a Atena (skip si ya).

Paso 5: Send Internal Notification. Message = "🤝 {{contact.full_name}} ({{contact.phone}}) pidió hablar con humano. Detalles: {{contact.tipo_tratamiento}}, {{contact.motivo_consulta}}".

Paso 6: End.

Importante: Este WF se dispara automáticamente por la tag que aplica el Human Handover pre-built del bot. No requiere Trigger Workflow Bot Action.
```

---

## WF 06 — Follow-up 2h y 24h

Ver `plantillas/wf-follow-up-2h-24h.md` aplicado a SMS (no oficial) con mensajes en español.

---

## WF 07 — Recordatorio turno confirmado

### Sección 1 — Manual UI

**Trigger**: Pipeline Stage Changed → `Turno confirmado`

**Actions**:
1. Wait until 24h antes del turno
2. Send SMS recordatorio:
   ```
   Hola {{contact.first_name}}, te recordamos tu turno mañana en la clínica.
   Tratamiento: {{contact.tipo_tratamiento}}.
   ¡Te esperamos! 🦷
   ```
3. Wait until 2h antes del turno
4. Send SMS recordatorio final
5. End

### Sección 2 — Prompt AI Builder

```
Crea un workflow de recordatorio de turno confirmado.

Trigger: Pipeline Stage Changed. Pipeline = maestro. Stage = Turno confirmado.

Paso 1: Wait until 24h antes del field {{contact.turno_fecha}}.

Paso 2: Send SMS. Message = "Hola {{contact.first_name}}, te recordamos tu turno mañana en la clínica. Tratamiento: {{contact.tipo_tratamiento}}. ¡Te esperamos!".

Paso 3: Wait until 2h antes del turno.

Paso 4: Send SMS final. Message = "{{contact.first_name}}, te esperamos en 2 horas. Avisanos si necesitás reprogramar".

Paso 5: End.
```

---

## Carpetas en GHL

```
📁 Bot
   ├── 01 Lead nuevo entrante
   ├── 02 Handoff Atena (Agendar)
   ├── 03 Handoff Atena (Imagen)
   ├── 04 Handoff Atena (No sé)
   └── 05 Handoff Atena (Pedido Humano)

📁 Proceso comercial
   ├── 06 Follow-up 2h y 24h
   └── 07 Recordatorio turno confirmado
```
