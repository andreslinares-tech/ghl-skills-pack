---
name: bot-pro
description: Bot Pro — diseña el bot de Conversation AI (Go High Level / Sharp) completo para un cliente nuevo a partir de la Ficha de Síntesis, material de referencia y notas de Reunión 2. Genera los 5 entregables técnicos listos para implementar (Prompts, Base de Conocimiento, Configuración Técnica, Pruebas Pre-Launch, Checklist). SIEMPRE usa esta skill cuando haya Ficha de Síntesis + notas de Reunión 2 (bloques 🤖.1 a 🤖.9) + conversaciones reales del cliente, o cuando el usuario diga "diseñar el bot de [cliente]", "armar el bot completo", "reunión 2 de bot", "ciclo completo del bot", "los 5 entregables del bot", o pegue respuestas de bloques 🤖.1 a 🤖.9. También dispara para los outputs individuales del ciclo — los 3 prompts, base de conocimiento, configuración técnica, pruebas pre-launch, checklist de implementación — siempre que sean parte del ciclo completo. NO usar para ajustes técnicos puntuales sin Ficha ni Reunión 2 — eso es `bot-base`. Tampoco cubre el proceso comercial previo — eso es `descubrimiento-comercial`.
---

# Diseño del Bot — Skill

Esta skill toma la Ficha de Síntesis de la skill `descubrimiento-comercial` + el material de referencia del cliente + las notas de la Reunión 2 (bloques 🤖.1 a 🤖.9) y los convierte en **5 documentos técnicos implementables en Go High Level / Sharp**:

1. **Prompts del Bot** — los 3 campos listos para copy/paste: Personalidad, Objetivo, Información Adicional
2. **Base de Conocimiento** — FAQ + documentos a cargar como knowledge del bot
3. **Configuración Técnica** — canales, etiquetas, automatizaciones, calendario, flujo de handoff
4. **Pruebas Pre-Launch** — los 10-15 tests que el bot debe pasar antes de salir a producción
5. **Checklist de Implementación** — el paso a paso literal para configurar todo en el sistema

## Dónde se inserta esta skill en el proceso

Esta skill opera en **Paso 4 del Protocolo de Descubrimiento Comercial v2.3**, después de la Reunión 2. Resumen del flujo:

- **Paso 1-3 (descubrimiento comercial)** → skill `descubrimiento-comercial`
- **Paso 4 (diseño del bot)** → ⭐ **esta skill**

Para que funcione bien, asume que:
- La skill `descubrimiento-comercial` ya se corrió → existe la **Ficha de Síntesis** del cliente
- El cliente entregó el **Bloque H.8** del protocolo (5-10 conversaciones reales exitosas + 2-3 fallidas). **Este material es innegociable. Sin conversaciones reales el bot sale genérico.**
- Se tomaron notas de la **Reunión 2** cubriendo los 9 bloques (🤖.1 a 🤖.9).

Leer `references/protocolo-modulo-bot.md` para ver los 9 bloques completos antes de arrancar.

## Flujo de ejecución

### Paso 1 — Saludo e inventario de inputs

Saludar breve y preguntar:

> "Para armar el diseño del bot de [cliente], necesito revisar qué información tenés.
>
> **¿Qué querés hacer?**
> 1. Generar los 5 documentos completos (ciclo completo)
> 2. Actualizar un documento específico (prompts / conocimiento / configuración / pruebas / checklist)
>
> Y contame qué tenés a mano:
> - ¿La **Ficha de Síntesis** del cliente (de la skill `descubrimiento-comercial`)? Pegala o subí el archivo.
> - ¿Las **notas/transcript de la Reunión 2** (bloques 🤖.1 a 🤖.9)? Pegalas o subí el archivo.
> - ¿Las **conversaciones reales del cliente** (H.8: 5-10 exitosas + 2-3 fallidas)? Pegalas o subí archivos."

Aceptar cualquier formato: texto pegado, `.docx`, `.txt`, `.md`, capturas, audio transcrito.

### Paso 2 — Validación de pre-requisitos innegociables

Antes de generar nada, verificar que están estos 3 pre-requisitos. Sin estos, el bot no se puede diseñar bien:

| Pre-requisito | De dónde sale | Si falta |
|---|---|---|
| Respuesta a la pregunta arquitectónica | 🤖.1 (agenda / califica / vende) | **Bloquear.** Sin esto no hay forma de diseñar. Pedirlo. |
| Al menos 5 conversaciones reales exitosas | H.8 del protocolo | **Advertir fuerte.** Se puede generar, pero el tono y la jerga van a ser genéricos. Proponer esperar. |
| Pipeline del cliente (aunque sea básico) | Ficha de Síntesis o notas R2 | **Bloquear.** El bot tiene que saber a qué pipeline mandar al contacto. |

Si la skill `descubrimiento-comercial` no se corrió y no hay Ficha de Síntesis, avisar al usuario:

> ⚠️ "Detecté que no hay Ficha de Síntesis de la skill `descubrimiento-comercial`. Puedo operar en **modo aislado**, pero:
> - Los outputs pueden quedar inconsistentes con el pipeline real del cliente
> - No voy a tener el contexto completo del proceso comercial
> - El output 3 (Configuración Técnica) va a salir más genérico
>
> ¿Querés avanzar igual o preferís correr `descubrimiento-comercial` primero?"

### Paso 3 — Mapeo de cobertura de los 9 bloques

Armar un inventario de qué bloques están cubiertos:

```
Cobertura detectada:
✅ 🤖.1 — Pregunta arquitectónica: BOT AGENDA
✅ 🤖.2 — Canales: WhatsApp + IG
⚠️ 🤖.3 — Conocimiento: FAQ incompleta (solo 5 preguntas, necesitamos 10-15)
✅ 🤖.4 — Personalidad
❌ 🤖.5.5 — Qué pasa con lead NO calificado (faltante)
✅ 🤖.6 — Guardrails
✅ 🤖.7 — Handoff
⚠️ 🤖.8 — Acciones post: faltan automatizaciones
✅ 🤖.9 — Agendamiento (aplica porque agenda)
```

Si faltan piezas críticas, preguntar al usuario antes de seguir.

### Paso 4 — Generación secuencial de los 5 outputs

**Generar uno por uno, validando entre cada uno.** Orden importa: cada output se apoya en el anterior.

1. **Prompts del Bot** → lee `references/plantilla-prompts.md`
2. **Base de Conocimiento** → lee `references/plantilla-conocimiento.md`
3. **Configuración Técnica** → lee `references/plantilla-configuracion.md`
4. **Pruebas Pre-Launch** → lee `references/plantilla-pruebas.md`
5. **Checklist de Implementación** → lee `references/plantilla-checklist.md`

Leer la plantilla correspondiente ANTES de generar cada output. Respetar la estructura exacta de cada una.

### Paso 5 — Entrega final

Al terminar, ofrecer:

> "Listo. Tenés los 5 documentos del bot. ¿Querés que te los entregue como:
> A) Markdown acá en el chat (ya lo tenés)
> B) Un solo archivo `.docx` consolidado
> C) 5 archivos `.docx` separados
> D) Archivo `.md` consolidado"

## Principios transversales

**1. Los prompts salen listos para pegar literal.** No prompts "modelo" ni "ejemplo". Prompts reales, con el tono del cliente, con la jerga del rubro, con los guardrails específicos. Quien implementa copia-pega en GHL y andando.

**2. Principio "bot califica, humano cierra" por defecto.** Salvo modo "vendedor directo" explícito, el bot nunca cierra ventas. Siempre hay handoff. Esto es regla del protocolo y no se rompe sin motivo muy claro.

**3. Extraer tono y jerga de las conversaciones reales.** Las conversaciones del cliente (H.8) son oro. El prompt de Personalidad no se inventa — se destila de cómo el equipo humano ya habla con sus clientes exitosamente. Si el cliente dice "¡buenas! te mando info", el bot dice "¡buenas!". Si dice "Estimado, adjunto la propuesta", el bot dice "Estimado".

**4. Guardrails específicos del rubro.** Cada sector tiene prohibiciones propias:
   - Clínicas estéticas → NUNCA diagnostica, NUNCA recomienda tratamientos, siempre deriva a valoración
   - Inmobiliario → NUNCA da precio sin calificar, NUNCA negocia
   - Salud → NUNCA sugiere dosis, NUNCA reemplaza al médico
   - Legal → NUNCA asesora, NUNCA opina sobre casos particulares
   - Coach/infoproducto → NUNCA promete resultados, maneja disclaimers
   Si la skill detecta el rubro, incluir los guardrails base del rubro + los específicos que el cliente pidió.

**5. Largo de respuesta por defecto: 20 palabras.** Salvo que el cliente haya pedido otra cosa explícitamente. Esta es recomendación oficial del framework de GHL y funciona bien en WhatsApp.

**6. Idioma y tratamiento desde la Ficha.** El bot habla como el cliente habla con sus clientes. Si en la ficha aparece "voseo argentino", el bot vosea. Si aparece "usted formal", el bot es usted.

**7. Handoff siempre tiene destinatario claro.** Nunca dejar handoff ambiguo ("le avisa a alguien"). Siempre: a qué rol/persona, por qué canal, con qué información resumida. Idealmente el destinatario ya está en E.7 de la Ficha.

**8. Pruebas pre-launch son obligatorias.** El output 4 no es opcional. Un bot que se sube sin ser testeado es un riesgo para la reputación del cliente Y del implementador. Mínimo 10 tests, ideal 15.

**9. No mencionar GHL/Sharp al cliente.** En documentos que el cliente pueda ver, usar "el sistema". En documentos internos de implementación está bien mencionar la plataforma.

## Formato de los 3 prompts (importante)

El framework de prompting de GHL tiene 3 campos. Cada uno tiene su función específica:

| Campo GHL | Qué contiene | Bloque del protocolo |
|---|---|---|
| **Personalidad** | Rol + contexto + estilo + tono | 🤖.4 |
| **Objetivo** | Tarea + flujo paso a paso + calificación | 🤖.5 (+ refs a Ficha C y D) |
| **Información Adicional** | Guardrails + handoff + respuesta a casos borde | 🤖.6 + 🤖.7 |

La skill NO mezcla estos campos. Cada uno tiene su propia lógica y su propia longitud típica. Ver `references/plantilla-prompts.md` para los detalles.

## Flujo de actualización parcial

Si el usuario en Paso 1 eligió "actualizar un documento específico":
1. Pedir los 5 outputs actuales para contexto
2. Preguntar qué cambió / qué ajustar
3. Regenerar solo el output pedido
4. Avisar si el cambio impacta otros outputs (ej: si cambian los guardrails, probablemente cambian las pruebas)

## Modo "ciclo rápido"

Si el cliente es simple (todos los 9 bloques cubiertos, conversaciones reales disponibles, sin banderas rojas), ofrecer:

> "El cliente se ve simple. ¿Generamos los 5 outputs de corrido sin validación entre cada uno?"

Solo ofrecer si no hay huecos en los 9 bloques.

## Qué NO hace esta skill

- **No cubre el proceso comercial ni el pipeline.** Eso es la skill `descubrimiento-comercial`. Si el usuario pide algo del pipeline, redirigir.
- **No implementa en GHL/Sharp.** Genera los documentos. Humano implementa.
- **No genera mensajes del pipeline.** Los mensajes de WhatsApp/email de las automatizaciones del pipeline salen del output 5 de `descubrimiento-comercial`. Acá solo se generan las respuestas del bot como tal.
- **No cubre bots de retargeting / reactivación / post-venta.** Esta skill está diseñada para bots de primera línea (lead nuevo → califica/agenda/vende). Un bot de reactivación es otro diseño.
- **No configura bots multicanal con lógica distinta por canal.** Si un cliente quiere bot con comportamiento diferente en WhatsApp vs IG, eso requiere diseñar 2 bots y usar la skill 2 veces.

## Si hay ambigüedad

Preferir, en orden:
1. Preguntar al usuario antes de asumir
2. Consultar las conversaciones reales del cliente (H.8) antes de inventar tono
3. Seguir el protocolo (`references/protocolo-modulo-bot.md`) antes de improvisar
4. Respetar coherencia con la Ficha de Síntesis antes de brillantez aislada
