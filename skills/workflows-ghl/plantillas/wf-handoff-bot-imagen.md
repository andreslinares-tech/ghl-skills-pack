# Plantilla — WF Handoff por Imagen recibida

> Variante específica del handoff bot→humano cuando el cliente envía una **imagen** al bot.
> Caso típico: clínicas (radiografías), inmobiliarias (fotos de propiedad), e-commerce (fotos de productos para identificar).
> Cumple memoria `feedback_bot_blueprint_descripcion_previa.md` — handoffs documentados explícitamente en el blueprint del bot.

---

## Sección 1 — Instrucciones manuales UI

### Trigger

| Campo | Valor |
|---|---|
| **Trigger** | (sin trigger — lo dispara el bot via Bot Action) |

### Actions en orden

#### 1. Update Contact Field → marcar tipo de handoff

| Campo | Valor |
|---|---|
| **Field** | `handoff_motivo` |
| **Value** | `imagen` |

#### 2. Assign User → responsable triage

| Campo | Valor |
|---|---|
| **User** | {{responsable_triage}} (en clínicas: doctora; en inmobiliaria: agente de zona) |

#### 3. Stop Bot

#### 4. Send Internal Notification con foco en imagen

| Campo | Valor |
|---|---|
| **Channel** | App Push (preferido — incluye preview de imágenes) |
| **Message** | *"📷 Imagen recibida — {{contact.full_name}} ({{contact.phone}}) envió una imagen. Por favor revisar y contactar."* |

> Nota: GHL guarda el adjunto en la conversation. El responsable debe abrir la conversation desde la notificación para ver la imagen.

#### 5. Add Tag

| Tag | Uso |
|---|---|
| `handoff_imagen` | reportería |

#### 6. (Opcional) Move pipeline stage

Algunos clientes mueven a una etapa específica. Otros (como AL Odontología) **NO mueven etapa** porque la imagen no implica que el lead avance — solo es una marca de "este lead necesita atención humana ahora".

---

## Sección 2 — Prompt para Workflow AI Builder

```
Crea un workflow para handoff cuando el bot recibe una imagen del cliente.

Trigger: NO incluir trigger — lo dispara el bot via Bot Action Trigger Workflow.

Paso 1: Update Contact Field. Field = handoff_motivo. Value = imagen.

Paso 2: Assign User al responsable de triage o zona. Si ya está asignado, skip.

Paso 3: Stop Bot para no interrumpir el triage humano.

Paso 4: Send Internal Notification. Channel = App Push (importante porque permite ver preview). Message = "📷 Imagen recibida — {{contact.full_name}} ({{contact.phone}}) envió una imagen. Detalles del lead: {{contact.tipo_tratamiento}}, {{contact.intent}}. Por favor abrir la conversación para ver la imagen y contactar al lead".

Paso 5: Add Tag handoff_imagen para reportería.

Paso 6: End workflow.

NO incluir Update Opportunity — la imagen no implica avance de etapa. NO mandar mensaje al cliente — el lead espera respuesta humana, mandar mensaje del bot puede confundir.
```

---

## Mini-prompt de la Bot Action que dispara este WF

```
Cuando el cliente envía una foto, video, audio extenso, o archivo. Aplica especialmente a fotos clínicas, radiografías, fotos de propiedades, productos, o documentos.
```

---

## Por qué un WF separado y no uno genérico

Distinguir handoffs por motivo permite:
1. **Reportería diferenciada**: cuántos leads se manejan por imagen vs por intent verbal
2. **Asignación a personas distintas**: triage por imagen va al especialista visual; intent verbal va al SDR
3. **Mensajería interna específica**: "📷 imagen" vs "🤝 humano solicitado"

Si el cliente solo tiene 1 tipo de handoff, sí se puede consolidar en un único WF genérico.
