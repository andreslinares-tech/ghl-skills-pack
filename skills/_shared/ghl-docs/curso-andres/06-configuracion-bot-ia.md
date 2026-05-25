# Módulo 06 — Configuración 100% del bot de IA

> Transcripción del curso. Configuración completa del bot Atena en AL Odontología.
> Cierra todo lo de los módulos 01-05.

## Setup completo del bot — checklist

```
1. Bot Settings (canal, modelo, comportamiento)
2. Bot Goals (3 campos del prompt)
3. Trigger Workflows (handoffs custom)
4. Stop Bot (condiciones de despedida)
5. Add Contact Info (custom fields a llenar)
6. Reserva de citas (si aplica)
7. Auto Follow-Up (seguimiento automático)
8. Transfer Bot (si hay multi-bot)
```

---

## Pre-requisito: documentación del bot

Antes de configurar, escribir la **descripción del bot** con:
- Qué hace (responde 24/7, FAQs, levanta mano)
- Qué NO hace (no agenda, no da precios, no interpreta fotos)
- Handoffs (4 condiciones en AL Odontología)

> *"Es muy importante tener el contexto de qué quiere la persona."*

> ✅ Coincide con tu memoria `feedback_bot_blueprint_descripcion_previa.md`: todo blueprint abre con "Qué hace / Qué NO hace / Handoffs".

---

## 1. Bot Settings

| Campo | Valor recomendado | Notas |
|---|---|---|
| **Bot Name** | `Bot Atena` | identifier interno |
| **Idioma** | Español Argentina (o región del cliente) | |
| **Canal** | WhatsApp / SMS / Instagram / Facebook / Widget Chat / Live Chat | en AL: solo WhatsApp/SMS |
| **Modo** | **Auto Pilot** | (vs Sugerencia que es para entrenamiento) |
| **Nombre comercial** | default del subaccount o override | |
| **Tiempo de respuesta** | 1-10 segundos | dejar default |
| **Máximo interacciones** | **25** | Andrés lo baja para ahorrar tokens |
| **Imágenes** | habilitado | |
| **Nota de voz** | habilitado | |
| **Bot duerme cuando** | lead manda manual / sale automatización | |
| **Reactiva en** | **2 horas** | configurable |
| **Estilo de respuesta** | **Equilibrado** | (vs Conciso / Detallado) |

> *"Generalmente se dejan 25 [interacciones] como para que no nos quemen los tokens."*

> *"Yo siempre suelo dejarlo equilibrado, dependiendo el nicho."*

### Sobre el modo Sugerencia

> *"El bot me dice qué le podría responder, te da como sugerencias, las tocas y te las responde. Si no estás entrenando a alguien, no tiene mucho sentido."*

Sugerencia es para co-piloto humano. Auto Pilot es para producción real.

---

## 2. Bot Goals — 3 campos del prompt

`Bot Goals tab → Prompt Section`

### Modelo de IA recomendado

| Modelo | Recomendación |
|---|---|
| **GPT-4.1** | ⭐ default recomendado |
| GPT-4.1 mini | alternativa más barata |
| GPT-5 | ❌ "repite, algunos detalles ahí que mucho no me han gustado" |
| GPT-6.4 | disponible |

> *"Con lo que estuve pimponiendo con Claude me decía que el 4.1 es como el mejor."*

### Mensaje de bienvenida

Lo dispara el **Workflow 1** (módulo 03), no el bot directamente. El bot toma control después de que el lead responde a la bienvenida.

### Estructura del prompt en 3 campos

#### Campo 1 — Personalidad

- Tono (amable / empático / amistoso / profesional / serio)
- Tuteo o usted
- Para quién trabaja (rol, marca)
- "Mantener siempre asistencia humana, no dejes hallazgos, sabé lo que te dicen"

#### Campo 2 — Objetivo

- Qué tiene que lograr el bot
- Cómo captura los datos
- Cómo responde preguntas (consultar KB)
- Para qué llamar al humano

> *"Básicamente el objetivo del bot es llevar a la persona a que quiera agendar."*

#### Campo 3 — Información adicional (reglas + contexto)

- Respuestas cortas
- Esperar respuesta del paciente
- Nunca inventar información
- No tutee / sí tutee
- Contexto: quién sos, qué hacés, info de la marca

> *"Es muy muy muy importante."*

> ✅ Coincide con la doc oficial: `docs-oficiales/03-conversation-ai-flow-builder.md` documenta los mismos 3 campos en Bot Goals (Personality, Intent, Business Context).

---

## 3. Trigger Workflows (handoffs custom)

Configurar los workflows custom del módulo 05 desde acá.

`Bot Goals → Setup your Actions → Trigger Workflow`

| Campo | Valor |
|---|---|
| **Workflow** | seleccionar (ej. `Handoff Agendar`) |
| **Mini-prompt** | cuándo dispara |
| **Máximo triggers** | 5 (default GHL) |

> Memoria `feedback_bot_transfer_ghl.md`: máximo 5 frases de ejemplo por transfer. Aplica también acá.

---

## 4. Stop Bot

`Setup your Actions → Stop Bot`

### Condiciones default

| Condición | Pre-built | Acción |
|---|---|---|
| **Se despide** | ✅ | termina la conversación |
| **No interesado** | ✅ | termina con mensaje final |

### Para "No interesado"

| Campo | Valor |
|---|---|
| **Frases de ejemplo** | "no me interesa", "ya no quiero", "no gracias", etc. |
| **Mensaje final** | *"Listo, ningún problema. Para cuando vos quieras."* |
| **Reactivar bot** | ❌ no reactivar |
| **Crear etiqueta** | `stop_bot` automática |

### Tip importante

> *"Acá no va a configurar Stop Bot con condition pedido humano. Esto te lo marca como para que no se te crucen los bots."*

GHL avisa visualmente cuando hay overlap entre Stop Bot y Human Handover. **No usar Stop Bot para "pedido de humano"** — usar Human Handover en su lugar (porque el segundo asigna user, crea task, etc., el primero solo detiene).

---

## 5. Add Contact Info (custom fields)

`Setup your Actions → Contact Info`

### Por qué importa el orden

> *"¿Saben por qué creamos primero los campos personalizados? Para esto justamente, para tomar la información del contacto."*

Los Custom Fields creados en módulo 02 se asignan a Add Contact Info actions del bot.

### Ejemplo AL Odontología

#### Action 1: Tipo de tratamiento

| Campo (UI) | Valor |
|---|---|
| **Action Name** | "Actualizar tipo de tratamiento" |
| **Which contact field to be updated** | `tipo_tratamiento` |
| **What to update** | "En este campo guarda el tipo de tratamiento que motiva la consulta del paciente. Los valores son: odontología general, armonización facial, implantología, cirugía. Si es más específico, mapealo al más cercano." |
| **Output Example** | *"odontología general / armonización facial / implantología"* |

#### Action 2: Motivo de consulta

| Campo (UI) | Valor |
|---|---|
| **Action Name** | "Actualizar motivo de consulta" |
| **Which contact field** | `motivo_consulta` |
| **What to update** | "Texto libre. Frases cortas que resumen la necesidad completa del paciente." |
| **Output Example** | *"Quiere implantes para reemplazar muelas de arriba / Tiene dolor en una muela hace 3 días / Consulta por blanqueamiento dental"* |

#### Action 3: Urgencia

| Campo (UI) | Valor |
|---|---|
| **Action Name** | "Actualizar urgencia" |
| **Which contact field** | `urgencia` |
| **What to update** | "Sobre tiempo o dolor. Categorías: urgente, moderada, baja, no mencionada." |
| **Output Example** | *"Urgente / Moderada / Baja / No mencionada"* |

> ✅ Confirma tu memoria `feedback_ghl_add_contact_info_format.md`: 4 campos del modal. **Output Example** es lista de variantes esperadas, separadas por `/`.

---

## 6. Reserva de citas (Appointment Booking)

> En AL Odontología NO se usa (el bot levanta la mano, no agenda). Documentado para casos donde el bot SÍ agenda.

`Setup your Actions → Appointment Booking`

| Campo | Valor |
|---|---|
| **Calendario** | seleccionar del dropdown |
| **Pausar bot después** | sí / no |
| **Activar workflow después** | sí / no |
| **Transferir a empleado** | sí / no |
| **Anular o reprogramar citas** | toggle |
| **Mandar link en lugar de agendar** | toggle |

> *"Hay gente que prefiere que el link, que esté el link del calendario, porque en el calendario podemos tener toda la estructura para un formulario."*

---

## 7. Auto Follow-Up (seguimiento automático)

`Setup your Actions → Auto Follow-Up`

### Setup recomendado

> *"Como buena práctica, habilito todo el seguimiento automático."*

| Trigger | Action |
|---|---|
| Lead deja de responder | Mensaje a las **2 horas** (generado por IA) |
| Sigue sin responder | Mensaje al día siguiente |
| El lead dice "hablame después" | Seguimiento a las 2 horas |

### Configuración de horario

| Campo | Valor recomendado |
|---|---|
| **Horario** | 9 a 7pm (lunes a viernes) |
| **Días** | Lunes a viernes |
| **Sábado/domingo** | (deshabilitar si no atienden) |

### Conmutación de canal — IMPORTANTE

| Canal entrada | Limitación | Workaround |
|---|---|---|
| **Instagram** | máximo 3 días para responder | conmutar a SMS si tenés número |
| **WhatsApp API** | 24h para responder libre, después solo plantillas | seguimiento a las **23h max** |
| **WhatsApp no oficial / SMS** | sin límite estricto | follow-up libre |

> *"Si vos lo cambiás a SMS, que es WhatsApp no oficial, le podés seguir mandando mensajes en caso de tener el número."*

> *"No se la compliquen mucho, la última vez que lo desactivaron se volvieron locos."*

---

## 8. Transfer Bot (multi-bot)

> En AL Odontología NO aplica (un solo bot). Documentado para casos como Propiedades Ecuador (4 bots).

`Setup your Actions → Transfer Bot`

| Campo | Valor |
|---|---|
| **Bot destino** | dropdown |
| **Condición** | bajo qué situación transferir |

Casos típicos:
- Bot de FAQ → Bot de agendamiento
- Bot orquestador → Bot especialista (Propiedades Ecuador)

> ✅ Cross-ref `docs-oficiales/07-transfer-bot-action.md` para la doc oficial completa.

---

## Cierre del módulo

> *"Con toda esta infraestructura ustedes pueden tranquilamente armar y estructurar un bot de inteligencia artificial. Oficial 10 de 10."*

---

## Notas para skills

- **Skill `bot-pro`** ya existe. Después de procesar este módulo, puede actualizarse para:
  - Reflejar el modelo recomendado (GPT-4.1, no 5)
  - Default 25 max interactions
  - Default reactivación 2h
  - Default modo Equilibrado
  - Estructura de los 3 campos del prompt (Personalidad / Objetivo / Información adicional)
  - Tip "no usar Stop Bot para pedido humano"

- **Skill `comercial-ghl` (orquestadora futura)** debe seguir el orden estructural:
  ```
  Pipeline → CFs → Workflows etapa → Bot vacío →
  Workflows handoff → Bot Goals → Trigger Workflows asociar →
  Stop Bot → Add Contact Info → Auto Follow-Up
  ```

- **Conmutación de canal en Auto Follow-Up** — la skill debe preguntar por canal de entrada y configurar el follow-up según las limitaciones de ese canal.

- **Memoria `feedback_workflow_ai_builder_ghl.md`** — el módulo 06 menciona que el sistema (Antigravity + Claude + KB de GHL) genera el prompt del bot. Esto valida tu doble entrega: además del prompt cliente-facing en español, hay un prompt operativo para AI Builder.

- **Cross-ref doc oficial**:
  - Bot Settings — `docs-oficiales/03-conversation-ai-flow-builder.md` Phase 1
  - Bot Goals — `docs-oficiales/05-bot-goals-complete-guide.md` + Phase 2 del Flow Builder
  - Transfer Bot — `docs-oficiales/07-transfer-bot-action.md`
  - Human Handover (las pre-built de "pregunta fuera de KB" + "pedido humano") — `docs-oficiales/08-human-handover-action.md`
  - Add Contact Info — `docs-oficiales/06-bot-actions-add-contact-info.md`

- **Modelo recomendado GPT-4.1** — esto es práctica del autor, no doc oficial. Puede cambiar con el tiempo. La skill debe documentar como "default sugerido" pero permitir override.
