# Bot Actions — Configuración campo por campo

Los Bot Actions son módulos dentro de **Bot Goals > Setup your Actions** que ejecutan lógica determinística cuando se cumple una condición durante la conversación. Son lo que conecta el bot con el resto del CRM.

Cuatro Bot Actions disponibles:

1. Appointment Booking
2. Trigger a Workflow
3. Add Contact Info
4. Stop Bot

---

## 1. Appointment Booking

### Qué hace
Reserva una cita en un calendario del CRM cuando el bot detecta intención de agendar.

### Dónde se configura
El Bot Action de Appointment Booking dentro de Bot Goals sirve para **V2 puro**. Pero cuando el bot vive dentro de un workflow (flujo automatizado), se usa el **Workflow Action "Appointment Booking Conversation AI"** que es distinto.

### Campos del Workflow Action
| Campo | Qué poner |
|---|---|
| **Calendar** | Calendario donde se van a bookear las citas. Desde él se fetchean los slots disponibles. |
| **Personality Prompt** | Igual que el Personality del bot — persona, tono, estilo. |
| **Objective Prompt** | El script específico para el booking (ej: "tu objetivo es agendar una llamada de 30 min con el equipo de ventas"). |
| **Additional Information Prompt** | Guidelines + contexto + mandatory instruction de captura de datos. |
| **Max Messages** | Máximo de mensajes que el bot envía intentando cerrar el booking antes de salir por el branch "Appointment Not Booked". Rango: 5-25. **Default recomendado: 15**. |
| **Time Out** | Tiempo que el bot espera respuesta del contacto antes de mandarlo al branch "Time Out". |
| **Channel** | SMS / WhatsApp / FB / IG. |
| **Skip confirmation message** (checkbox) | Si se tilda, el bot NO manda el mensaje de confirmación post-booking. En ese caso hay que poner el mensaje en el branch "Appointment Booked" del workflow. |

### Branches de salida del Workflow Action
- **Appointment Booked**: cita agendada con éxito
- **Appointment Not Booked**: se alcanzó Max Messages sin cerrar
- **Time Out**: el contacto dejó de responder

**Patrón recomendado**: en el branch "Time Out", usar `GoTo` action para devolver al contacto al mismo Appointment Booking action con un mensaje de follow-up. Esto hace que el bot reintente la cita sin perder el lead.

### Transfer Employee Post Appointment Booking
Disponible en la versión V2 del Bot Action (no en el workflow action clásico). Permite transferir la conversación a otro bot cuando se cierra la cita. Útil para pasar de bot-de-ventas a bot-de-nurturing-pre-cita.

---

## 2. Trigger a Workflow

### Qué hace
Dispara un workflow del CRM cuando el bot detecta una condición específica en la conversación (ya sea dicha por el usuario o por el propio bot).

### Cuándo usarlo
Cualquier acción compleja que no se puede expresar como una pregunta simple. Ejemplos:

- Cliente pide pagar una suscripción → dispara workflow que manda link de Stripe
- Cliente dice "quiero cancelar" → dispara workflow que notifica a retention team
- Cliente da su fecha de nacimiento → dispara workflow que corre lógica de elegibilidad

### Campos
| Campo | Qué poner |
|---|---|
| **Action Name** | Nombre interno del Bot Action (ej: "Trigger pago suscripción"). |
| **Workflow** | Seleccionar el workflow a disparar desde el dropdown. Debe estar **publicado**. |
| **Trigger Condition** | Descripción en lenguaje natural de la condición que activa el workflow. Ej: "El cliente expresa interés en pagar una suscripción mensual" o "El cliente pide cancelar su cuenta". La IA reconoce la condición y dispara cuando la detecta. |

### Reglas de configuración
- **Máximo 5 triggers por bot**.
- La trigger condition puede activarse desde mensajes del usuario **o del bot**.
- No duplicar la misma trigger condition en el mismo bot — si dos conditions son muy similares, la IA no sabe cuál elegir.
- La condition debe ser **específica**. "El cliente está interesado" es muy vago. "El cliente pide agendar una demo gratuita de 15 minutos" es específico.

### Interacción con el prompt
La condition se activa **naturalmente** si el script del Objective lleva la conversación hacia ella. Ejemplo:

- Condition: "El cliente quiere agendar una cita"
- El Objective debe tener un paso tipo: "Después de confirmar interés, pregunta: '¿Te gustaría agendar una llamada con el equipo?'"

Sin ese paso en el Objective, la condition no se va a activar porque el bot nunca lleva al usuario a expresarla.

---

## 3. Add Contact Info

### Qué hace
Actualiza campos del contacto en el CRM con información capturada durante la conversación.

### Límite crítico
**Solo actualiza campos vacíos.** Si el contacto ya tiene ese campo rellenado, el Add Contact Info NO lo sobreescribe.

Excepción: **email y phone se actualizan automáticamente** en background — para esos dos campos no hace falta configurar Add Contact Info. Sí hace falta preguntarlos en el prompt.

### Dónde se accede
AI Agents > Conversation AI > Agents List > [abrir agent] > Bot Goals > Setup your Actions > Add Contact Info.

### Campos
| Campo | Qué poner |
|---|---|
| **Action Name** | Nombre interno, ej: "Actualizar Date of Birth". |
| **Which contact field to be updated** | Dropdown con los campos del contacto — name, business name, DOB, custom fields, etc. |
| **What to update in the field** | Descripción corta de qué representa el campo. Ej para DOB: "Esta es la fecha de nacimiento del contacto". Ej para business name: "Este es el nombre del negocio del contacto". Esto ayuda a la IA a generar la pregunta correcta. |

### Regla crítica de integración con el prompt

**El Bot Action Add Contact Info no pregunta por sí mismo.** Solo guarda la respuesta si el bot la captura. Para que el bot pregunte, el **Additional Information** del prompt debe tener una mandatory instruction explícita (ver `captura-datos.md`).

Sin esa instrucción en el prompt, el Add Contact Info queda configurado pero nunca se ejecuta.

### Límite de cantidad
Add Contact Info permite mapear un número limitado de campos al mismo tiempo. Si hay que capturar muchos campos, la solución es:

1. Capturar los críticos con Add Contact Info
2. Para los demás, usar un Trigger Workflow que lleve al contacto a un workflow con múltiples "Update Contact Field" actions internas

---

## 4. Stop Bot

### Qué hace
Detiene automáticamente las respuestas del bot cuando se cumple una trigger condition. Previene conversaciones circulares del tipo "gracias" → "de nada, ¿algo más?" → "no" → "ok, que tengas buen día" → "gracias" → ...

### Casos de uso
- Usuario se despide ("chao", "gracias por todo", "hasta luego")
- Usuario dice explícitamente que no le interesa
- Usuario pide hablar con un humano

### Campos
| Campo | Qué poner |
|---|---|
| **Scenario Name** | Nombre interno, ej: "Despedida" o "No interesado". |
| **Trigger Condition** | Descripción de cuándo detenerse. Ej: "El usuario se despide de la conversación" o "El usuario expresa que no está interesado en el producto". |
| **Examples** | Frases reales que ejemplifican la condition. Ej para despedida: "chao", "gracias por todo", "hasta luego", "nos vemos", "listo, gracias". Entrenan al bot a reconocer el trigger. |
| **Final Message** | **Mensaje obligatorio** que el bot manda antes de quedarse callado. Ej: "Perfecto, quedo atento si tienes alguna otra consulta. ¡Que tengas buen día!". No dejar en blanco — un cierre abrupto se siente mal. |
| **Reactivate Bot Timer** | Tiempo tras el cual el bot vuelve a estar activo para ese contacto. Si se destilda el checkbox, queda inactivo indefinidamente. **Recomendado: 5-10 minutos** en vez del default 24h, para que si el contacto vuelve a los pocos minutos, el bot re-engage sin fricción. |
| **Add Custom Tag** (opcional) | Tag que se asigna al contacto cuando dispara el Stop Bot. Útil para workflows de follow-up (ej: tag "no_interesado" dispara secuencia de nurturing a largo plazo). Default: "Stop Bot" tag, que se puede dejar o cambiar. |

### Anti-patrón a evitar
**No usar Stop Bot para "cliente no interesado" si el prompt está diseñado para nutrir al lead en ese caso.** Si el Objective dice "si no está interesado, pedí el email para mantener contacto futuro", configurar Stop Bot con condition "no interesado" va a matar esa captura. Elegir uno u otro, no ambos.

---

## Cómo entregar configuraciones de Bot Actions

Cuando Patricio pida configurar un Bot Action, entregar **tabla con los campos tal cual aparecen en la UI**. Sin prosa envolvente:

```
### Stop Bot — Despedida
| Campo | Valor |
|---|---|
| Scenario Name | Despedida cliente |
| Trigger Condition | El usuario se despide o cierra la conversación de forma amigable |
| Examples | "chao", "gracias por todo", "hasta luego", "nos vemos", "listo, gracias" |
| Final Message | Perfecto, quedo atento si surge cualquier otra consulta. ¡Que tengas buen día! |
| Reactivate Bot Timer | 10 minutos |
| Custom Tag | despedida_amigable |
```

Copiar-pegable directo a la UI. Si hay varios Bot Actions que configurar, uno tras otro con su propio header.
