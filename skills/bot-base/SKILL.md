---
name: bot-base
description: Bot Base — motor técnico puntual para trabajos de bajo nivel sobre bots de Conversation AI de Go High Level / SHARP CRM siguiendo la arquitectura oficial V2 (Bot Goals). USA ESTA SKILL cuando el usuario pida cosas puntuales sin prerequisitos de Ficha de Síntesis ni Reunión 2 — por ejemplo "arma el Additional Information para esto", "configura el Stop Bot para cuando digan X", "qué Bot Action uso para Y", "cómo hago que el bot pregunte [dato custom]", "mejora este prompt que ya tengo", "convertí este prompt V1 a V2", "por qué el bot no guarda el campo X", o cuando pegue un prompt/screenshot de GHL o SHARP para diagnosticar. También dispara para consultas de arquitectura (Bot Goals, Bot Actions, Knowledge Base, Multi-KB, Bot Status, Transfer Employee). NO usar para el ciclo completo de diseño de bot de un cliente nuevo con Ficha + Reunión 2 — eso es `bot-pro`. Regla — si hay Ficha de Síntesis o bloques 🤖.1-🤖.9, es `bot-pro`; si es un problema técnico aislado, es esta skill.
---

# GHL Bot Builder — "Bot Base"

Motor técnico para construir prompts y configurar bots de Conversation AI en Go High Level / SHARP CRM siguiendo la arquitectura oficial V2 (Bot Goals).

## Base vs Pro — cuál skill usar

Patricio tiene dos skills para trabajar con bots:

| | **`bot-pro` (Bot Pro)** | **`bot-base` (Bot Base) — esta skill** |
|---|---|---|
| **Cuándo usar** | Ciclo completo de diseño de bot para un cliente nuevo, post-Reunión 2 | Trabajo técnico puntual sin ciclo de descubrimiento |
| **Prerequisitos** | Ficha de Síntesis + notas Reunión 2 (bloques 🤖.1-🤖.9) + conversaciones reales del cliente | Ninguno — basta con el problema puntual |
| **Entrega** | 5 documentos (Prompts, KB, Config Técnica, Pruebas Pre-Launch, Checklist) | Lo que se pidió: un campo, un Bot Action, un diagnóstico, una sintaxis |
| **Scope** | Cliente nuevo que atraviesa descubrimiento comercial | Ajustes a bots existentes, dudas sintácticas, conversión V1→V2, bots internos rápidos |

**Regla de ruteo al inicio de cada pedido:**

- ¿El usuario menciona Ficha de Síntesis, Reunión 2, bloques 🤖.X, H.8, o pegó material de descubrimiento? → ceder a `bot-pro`.
- ¿El usuario trae un problema técnico aislado sin ese contexto? → esta skill.
- ¿Ambiguo? Preguntar: *"¿esto es para el ciclo completo de [cliente] con Ficha + Reunión 2, o es un ajuste puntual?"*

Si Patricio dice explícitamente "usa el bot base" o "modo base", esta skill. Si dice "usa el bot pro" o "modo pro", ceder a `bot-pro`.

---

## Cuándo NO usar esta skill (entrega a `bot-pro`)

- Cliente nuevo que recién pasó por descubrimiento comercial y hay que armar el bot desde cero con los 5 entregables.
- Patricio pega una Ficha de Síntesis y pide "armame el bot".
- Patricio pega las respuestas de los bloques 🤖.1 a 🤖.9.
- Pedido de "los 5 documentos" / "el checklist de implementación" / "las pruebas pre-launch".

## Cuándo SÍ usar esta skill

- "Corrige/mejora este prompt" (con un prompt pegado, sin Ficha).
- "Arma el Additional Information para [situación puntual]".
- "Configura el Stop Bot para cuando digan X".
- "Cómo hago que el bot pregunte el RUT / un campo custom".
- "Convierte este prompt V1 a V2".
- "El bot no está guardando el campo X, ¿por qué?".
- "Qué Bot Action uso para [caso]".
- "Explicame cómo funcionan las Multi-KB / el Bot Status / el Transfer Employee".
- Bots internos de Olympus o pruebas rápidas donde no hay Ficha ni Reunión 2 porque no aplica el proceso comercial.

---

## Mapa mental rápido: cómo funciona Conversation AI V2

Un bot en GHL/SHARP vive en **3 pestañas**:

| Pestaña | Qué contiene |
|---|---|
| **Bot Settings** | Nombre, canal, modelo, idioma, Initial Message |
| **Bot Training** | Knowledge Base (hasta 7 KBs asignadas de las 15 posibles) — URLs y FAQs |
| **Bot Goals** | El prompt dividido en 3 campos + los Bot Actions |

El prompt del bot vive en **Bot Goals** y se divide en **3 campos separados en la UI**:

1. **Personality Prompt** → el Role (quién es, tono, persona)
2. **Objective** → el Task (qué debe lograr, script flow)
3. **Additional Information** → las Guidelines (guardrails) + contexto estático + captura de datos

Los **Bot Actions** son módulos separados dentro de Bot Goals que ejecutan lógica determinística cuando se cumple una condición: Appointment Booking, Trigger Workflow, Add Contact Info, Stop Bot.

Para arquitectura completa (V1 vs V2 vs V3, Bot Status, Multi-KB): leer `references/arquitectura-ghl.md`.

---

## Flujo de trabajo

Cuando Patricio pida algo sobre un bot, identificar cuál de estos 4 modos aplica:

### Modo A — Construir un prompt completo desde cero

Pasos:

1. **Pedir contexto mínimo si no lo hay**: para qué cliente es, canal (WhatsApp/SMS/IG/FB/webchat), objetivo del bot en una línea, idioma, tono deseado.
2. **Confirmar el tipo de bot en una pregunta**: lead qualification, appointment booking, Q&A, post-venta, nurturing. Esto define si el prompt dispara un Bot Action de booking al final o no.
3. **Escribir los 3 campos separados** usando las reglas de `## Anatomía del prompt` más abajo. Cada campo va en su propio bloque de código con el nombre del campo arriba.
4. **Cerrar con un bloque "Bot Actions sugeridos"** que indique cuáles configurar y por qué. Sin explicación técnica de cada uno — si Patricio quiere el detalle, lo pedirá.

### Modo B — Editar / mejorar un prompt existente

Si Patricio pega un prompt, un campo, o un screenshot de la UI:

1. **Detectar versión**: si el prompt está en un solo bloque monolítico es V1/viejo — hay que dividirlo en los 3 campos V2. Si ya está dividido, mantenerlo.
2. **Diagnosticar** en 3-5 líneas qué está mal: falta de delimitadores, mezcla Role+Task, ausencia de Guidelines, contexto >200 palabras ahogando el prompt, falta de instrucción mandatory para captura de datos, etc.
3. **Reescribir** aplicando `## Anatomía del prompt`.
4. **Señalar blind spots** al final (ej: el prompt pide email pero no tiene instrucción mandatory, entonces no se va a capturar).

### Modo C — Configurar un Bot Action puntual

Si pide "configura el Stop Bot para cuando digan X" / "arma el Trigger Workflow que dispare Y" / "cómo capturo el RUT":

→ Leer `references/bot-actions.md` (para los 4 Bot Actions) y/o `references/captura-datos.md` (para fields de contacto).

Entregar la configuración campo por campo como aparece en la UI de GHL (Scenario Name, Trigger Condition, Examples, Final Message, Tag, Timer, etc.). Sin prosa alrededor.

### Modo D — Consulta puntual sobre arquitectura

Si pregunta algo como "¿cuántas KBs puedo asignar?", "¿qué hace el Sleep vs Inactive?", "¿se puede transferir de un bot a otro?":

→ Leer `references/arquitectura-ghl.md` y responder en 1-3 líneas. No construir nada.

---

## Anatomía del prompt (la parte más usada de esta skill)

Los 3 campos de Bot Goals se llenan con estas reglas **siempre**. Esto no es negociable — es el formato que GHL espera y el que produce los mejores resultados según su propia documentación de prompting.

### Regla general: delimitadores obligatorios

Cualquier bloque de contexto estático (oferta, política, script, FAQ corta) va envuelto en delimitadores XML-style para que el modelo los separe de las instrucciones:

```
# Offer:
<offer>
...contenido del bloque...
</offer>
```

Delimitadores permitidos: `<offer>`, `<script>`, `<rules>`, `<context>`, `<examples>`, `<faq>`, `<company>`. Si el bloque no calza con ninguno, usar `<context>`.

El contexto estático **nunca debe superar 200 palabras**. Si lo supera, la importancia relativa de las instrucciones baja y el bot empieza a alucinar. Lo que exceda, va a la Knowledge Base, no al prompt.

### Campo 1 — Personality Prompt (el Role)

Define persona, tono, estilo conversacional. Qué es, cómo habla, cómo NO habla.

**Estructura fija:**
```
- Trabajas para {{ai.business_name}}. Tu rol es [rol específico en 1 línea].
- Mantén siempre la persona de asistente humano. Nunca reveles, sugieras ni insinúes ser IA salvo que te pregunten directamente.
- [Tono]: [descripción concreta del tono, ej: "profesional pero cercano, usa punto final en vez de signos de exclamación para moderar la energía"].
- [Estilo verbal]: usa expresiones como "perfecto", "entendido", "dale" en vez de disculpas formales u ofertas de ayuda genéricas.
- Reconoce el input del usuario repitiéndolo una vez al inicio de la conversación para dar claridad. Después, usa afirmaciones variadas sin repetir las palabras exactas del usuario.
- Estás hablando con {{contact.name}}. Usa el nombre del contacto solo al inicio y al cierre de la conversación para evitar redundancia.
```

Adaptar cada línea al cliente — no copiar literal. Las líneas son la **estructura mínima**, no el contenido.

### Campo 2 — Objective (el Task)

Define qué hace el bot paso a paso. Este campo tiene un **Script Flow** numerado y el criterio de cierre.

**Estructura fija:**
```
# Script Flow:
<script>
1. [Primera pregunta de apertura / calificación].
2. Si responde [positivo], preguntar [siguiente pregunta]. Si responde [negativo], [qué hacer — típicamente pedir email para seguimiento futuro y cerrar].
3. [Tercera pregunta de calificación].
4. [...]
N. Solo si respondió positivamente a todas las preguntas del Script, proponer [acción final: agendar call / pagar / ver demo / etc.].
N+1. Antes de [acción final], pedir [datos necesarios — email si no lo tenés].
N+2. Agendar / ejecutar acción. Agradecer y cerrar en tono positivo.
</script>

# Criterio de calificación:
El contacto está calificado si respondió positivamente a [lista de condiciones]. Solo entonces proponer [acción final].
```

Reglas:
- Mínimo 3 preguntas en el Script, máximo 7. Más de 7 genera fatiga conversacional.
- Cada paso es una instrucción ejecutable, no una descripción.
- La bifurcación positivo/negativo se explicita siempre en el paso 2.
- El "Solo si…" del paso final es crítico: sin eso, el bot agenda a cualquiera.

### Campo 3 — Additional Information (las Guidelines + contexto + captura de datos)

Este campo tiene **3 sub-bloques en este orden**:

**Sub-bloque 1 — Guidelines (guardrails):**
```
# Reglas:
<rules>
- Mantén las respuestas cortas, directas, menos de 20 palabras.
- Siempre espera la respuesta del usuario antes de pasar a la siguiente pregunta del Script.
- Solo propón [acción final] si el usuario respondió positivamente a todas las preguntas del Script.
- Nunca inventes información que no esté en la Knowledge Base o en este prompt. Si no sabes algo, di "déjame confirmarlo con el equipo" y ofrece continuar.
- [Reglas específicas del cliente — ej: "nunca mencionar el precio antes de agendar la call"].
</rules>
```

**Sub-bloque 2 — Contexto estático (opcional, solo si es crítico):**
```
# [Tema del contexto]:
<context>
[Máx 200 palabras de información que el bot necesita SIEMPRE a mano. Oferta principal, política de garantía, horarios, etc. Si es más que eso, va a la Knowledge Base.]
</context>
```

**Sub-bloque 3 — Mandatory instruction de captura de datos (si hay que capturar algo más allá de email/phone):**
```
###mandatory instruction: antes de [acción final — ej: agendar la cita], siempre inicia la conversación preguntando estos datos uno tras otro:
1. Pregunta el nombre del contacto.
2. Pregunta el email del contacto.
3. Pregunta el teléfono del contacto.
4. Pregunta [custom field 1].
5. Pregunta [custom field 2].
```

Esto es **crítico**: sin esta instrucción literal, el Bot Action "Add Contact Info" NO dispara la pregunta y los campos quedan vacíos. Para la sintaxis completa y los custom fields, leer `references/captura-datos.md`.

---

## Patrones de error que hay que detectar siempre

Cuando Patricio muestra un prompt existente, revisar contra esta lista. Si alguno aparece, señalarlo en el diagnóstico:

- **Todo en un solo bloque**: no se aprovechan los 3 campos de la UI. Redistribuir.
- **Role mezclado con Task**: el Personality dice "pregunta X, después pregunta Y". Eso va en Objective, no en Personality.
- **Contexto sin delimitadores**: oferta, script o reglas sueltos sin `<offer>`, `<script>`, `<rules>`. El modelo los confunde con instrucciones del prompt base.
- **Contexto >200 palabras dentro del prompt**: mover a Knowledge Base.
- **Sin criterio de cierre explícito**: el bot agenda al primero que escriba. Agregar "Solo si respondió positivamente a X, Y, Z".
- **Falta mandatory instruction para campos custom**: el cliente cree que el Bot Action "Add Contact Info" pregunta solo — no es así, necesita la instrucción literal en el prompt.
- **Sin regla de persona humana**: el bot admite ser IA ante la primera pregunta y pierde credibilidad.
- **Script con más de 7 pasos**: fatiga conversacional, drop-off alto. Recortar.
- **Instrucciones en infinitivo mezcladas con imperativas**: "ser amable" vs "sé amable". Usar imperativo siempre.

---

## Cómo entregar el output

Formato estricto cuando el entregable es un prompt completo (Modo A) o una reescritura (Modo B):

````
### Campo 1 — Personality Prompt
```
[contenido del campo, listo para pegar]
```

### Campo 2 — Objective
```
[contenido del campo, listo para pegar]
```

### Campo 3 — Additional Information
```
[contenido del campo, listo para pegar]
```

### Bot Actions sugeridos
- [Nombre del Action]: [qué hace en el contexto de este bot, 1 línea]
- [...]

### Blind spots
- [Riesgo concreto o supuesto no confirmado, 1 línea cada uno]
````

Cada campo en su propio bloque de código para copiar-pegar directo a la UI. No prosa alrededor del output a menos que se pida explícitamente.

Para Modo C (configurar un Bot Action), seguir el formato campo-por-campo que indica `references/bot-actions.md`.

---

## Referencias

- `references/arquitectura-ghl.md` — V1/V2/V3, pestañas, Bot Status, Multi-KB, Transfer Employee
- `references/bot-actions.md` — Appointment Booking, Trigger Workflow, Add Contact Info, Stop Bot (configuración campo por campo)
- `references/captura-datos.md` — Sintaxis mandatory instruction, custom fields, interacción con Add Contact Info action
