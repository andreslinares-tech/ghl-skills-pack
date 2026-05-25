# Protocolo del Módulo Bot (Paso 4 · Reunión 2)

Este es el módulo bot del Protocolo de Descubrimiento Comercial v2.3. Los 9 bloques que se cubren en la Reunión 2.

## Contexto

- **Duración de Reunión 2:** 45-60 minutos
- **Pre-requisito:** Ficha de Síntesis completada + material de referencia del cliente (conversaciones reales incluidas)
- **Entregable:** los 5 documentos que genera esta skill

## 🤖.1 Pregunta arquitectónica — ¿El bot agenda citas?

Esta es **la decisión que define todo lo demás**.

¿El bot agenda citas?
- 🟢 **SÍ** → activa el bloque de agendamiento (🤖.9)
- 🔴 **NO** → ¿qué hace entonces?
  - 📋 Califica leads y los pasa a humano
  - 🛒 Vende un producto directo (raro, pero existe)

## 🤖.2 Canales

- 2.1 ¿En qué canales va a vivir el bot? (WhatsApp, Instagram DM, Facebook Messenger, web chat)
- 2.2 ¿Hay un canal principal y otros secundarios? ¿O responde igual en todos?

Notar: SMS no se usa. La skill no ofrece esa opción.

## 🤖.3 Conocimiento del bot

El conocimiento del bot es lo que el bot sabe sobre la empresa/producto/servicio del cliente. Es su "memoria".

- 3.1 ¿Cuáles son las 10-15 preguntas que los clientes hacen siempre? (las FAQ reales — idealmente extraídas de H.8)
- 3.2 ¿Qué temas o información NO querés que el bot responda aunque se lo pregunten?
- 3.3 ¿Hay información que cambia seguido y NO querés meter en el prompt? (precios volátiles, stock, disponibilidad)

## 🤖.4 Personalidad

Este bloque define el **campo "Personalidad"** del bot en GHL.

- 4.1 Definí la personalidad con 2-3 adjetivos (formal, casual, técnica, cercana, luxury, desenfadada, empática, directa)
- 4.2 ¿Cómo se dirige al cliente? ¿Vos, tú, usted?
- 4.3 ¿Usan jerga propia del sector o del negocio? ¿Cuál?
- 4.4 Palabras o frases que SÍ querés que use siempre (saludo, cierre, expresiones del equipo)
- 4.5 Palabras o frases que NUNCA debe usar
- 4.6 De las conversaciones entregadas (H.8), ¿hay 2-3 mensajes específicos que representan el tono ideal?
- 4.7 ¿El bot debe admitir que es un bot si le preguntan, o actuar como humano siempre?

## 🤖.5 Objetivo del bot y lógica de calificación

Este bloque define el **campo "Objetivo"** del bot en GHL. Es la sección más crítica.

- 5.1 Si el bot lograra una sola cosa bien, ¿cuál sería? (forzar elección única)
- 5.2 Describí paso por paso el flujo ideal de una conversación exitosa. Del primer mensaje al cierre del objetivo.
- 5.3 ¿Las preguntas de calificación del bot son las mismas que las del equipo humano (Ficha Bloque D) o hay variantes?
- 5.4 ¿Qué pasa con un lead que CALIFICA? (agenda, pasa a humano, manda propuesta, ofrece link de pago)
- 5.5 ¿Qué pasa con un lead que NO CALIFICA? (descarta, nutre, avisa al equipo igual, deriva a otro producto)

## 🤖.6 Información adicional (guardrails)

Este bloque define el **campo "Información Adicional"** del bot en GHL. Son los límites del bot.

- 6.1 ¿Qué cosas el bot NUNCA debe hacer?
- 6.2 ¿Qué cosas el bot SIEMPRE debe hacer?
- 6.3 Largo máximo de respuesta (por defecto: 20 palabras)
- 6.4 Idioma principal. ¿Qué hace si el cliente escribe en otro idioma?
- 6.5 ¿Cómo maneja un cliente enojado o grosero?

## 🤖.7 Handoff a humano

Parte del campo "Información Adicional" + configuración técnica.

- 7.1 ¿Qué situaciones SIEMPRE deben ir a humano? (reclamos, pedido expreso, temas complejos)
- 7.2 ¿Qué hace el bot cuando no sabe responder algo fuera de esa lista?
  - 🅐 Deriva inmediatamente a humano
  - 🅑 Dice que no tiene esa información y sigue el flujo
  - 🅒 Intenta N veces y después deriva (definir cuántos)
- 7.3 ¿A quién se asigna la conversación cuando pasa a humano? (puede estar ya en E.7 de la Ficha)
- 7.4 ¿Cómo se le notifica al humano? (WhatsApp interno, email, task dentro del sistema, notificación push)
- 7.5 ¿Qué información resumida se le pasa al humano?

## 🤖.8 Acciones post-conversación

Acciones que el sistema ejecuta cuando la conversación del bot termina (con cualquier resultado).

- 8.1 ¿Qué **etiquetas** debe aplicar al contacto según el resultado? (ej: `lead-calificado`, `lead-frio`, `interesado-servicio-X`, `handoff-humano`, `pedido-agendamiento`)
- 8.2 ¿A qué pipeline y etapa debe entrar el contacto según el resultado? (usar pipeline de la Ficha Bloque C)
- 8.3 ¿Qué automatizaciones se disparan al finalizar la conversación?

## 🤖.9 Agendamiento — SOLO SI EL BOT AGENDA

Solo se llena si 🤖.1 dijo SÍ.

- 9.1 ¿El agendamiento es dentro del sistema (calendario nativo) o con link externo?
- 9.2 ¿Cuántas personas van a usar el calendario?
- 9.3 ¿Calendario general o uno por tipo de servicio / profesional / zona?
- 9.4 ¿Criterios previos al agendamiento? (solo si calificó, solo en ciertos horarios, etc.)
- 9.5 ¿Qué pasa después de agendar? (confirma y cierra, pasa a humano, manda instrucciones)
- 9.6 ¿Recordatorios? ¿Cuándo y por qué canal?

## Relación con los 3 campos de GHL

| Campo GHL | Qué contiene | Bloques del protocolo |
|---|---|---|
| **Personalidad** | Rol + estilo + tono + jerga | 🤖.4 |
| **Objetivo** | Tarea + flujo + calificación + qué hace con lead calificado/no-calificado | 🤖.5 (+ refs a 🤖.1 y 🤖.2) |
| **Información Adicional** | Guardrails + handoff + casos borde + límites | 🤖.6 + 🤖.7 |

Los bloques 🤖.3 (Conocimiento), 🤖.8 (Acciones post) y 🤖.9 (Agendamiento) NO van en los prompts — van en la configuración técnica del bot (output 3 de esta skill).

## Framework oficial de prompting de GHL

El artículo "AI Prompting 101" de GHL define que todo prompt bien hecho tiene 3 elementos, que mapean directamente a los campos:

- **Role** → va en **Personalidad**
- **Task** → va en **Objetivo**
- **Guidelines** → van en **Información Adicional**

Best practices oficiales:
- **Repetición:** reforzar reglas críticas en más de un campo
- **Ejemplos:** incluir 1-2 ejemplos concretos en el Objetivo si el flujo es complejo
- **Iteración:** el primer prompt nunca es el definitivo. Probar, ajustar, probar de nuevo.

## Banderas rojas específicas del bot

Además de las del proceso comercial, marcar:

- ❌ No entregan conversaciones reales (H.8) → bot va a salir genérico
- ❌ Cliente quiere que el bot negocie precios → romper principio "bot califica, humano cierra" es riesgoso
- ❌ Cliente quiere que el bot dé diagnóstico / asesoramiento legal / dosis médicas → sectores regulados, declinar o poner guardrails ultra estrictos
- ❌ Cliente no tiene claro qué quiere del bot (contradicciones entre 🤖.1 y 🤖.5) → volver a reunión antes de diseñar
- ❌ Cliente quiere bot en canal que no tiene (Instagram pero sin IG del negocio, WhatsApp Business pero sin Meta verificado) → bloqueador técnico
