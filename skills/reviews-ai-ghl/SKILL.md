---
name: reviews-ai-ghl
description: Genera un Reviews AI Agent de Go High Level listo para pegar en el modal UI (Reputation Management → Settings → Reviews AI → Create Agent). La API V2 NO expone CRUD para Reviews AI, por eso el output es copy-paste manual. Devuelve los 6 campos exactos del form de GHL — Agent Name, Agent Instructions (prompt corrido optimizado), Tones (máximo 2 de los 11 disponibles), Language (Dynamic/Fixed + locale), Review Source (Google), Review Type (All / Positive / Neutral / Negative), Footer. Soporta tono de marca, voz del cliente (primera persona si es bot-persona estilo Propiedades Ecuador), y reglas de routing por sentimiento. Disparadores - "/reviews-ai-ghl", "armá el agente de reviews", "bot de respuesta a reseñas", "responder reseñas de Google con IA", "agente IA reputation", "reviews AI agent para [cliente]".
---

# reviews-ai-ghl

Skill para generar **un (1) Reviews AI Agent** de GHL listo para carga manual.

## Cuándo dispara

- Slash: `/reviews-ai-ghl <Cliente> [sentimiento]`
- Keywords: "armá el agente de reviews", "responder reseñas con IA", "reviews AI para [X]"

## Contexto técnico (GHL)

- **Ubicación UI:** Reputation Management → Settings → pestaña **Reviews AI** → Create Agent
- **API:** ❌ no hay endpoint CRUD — siempre carga manual UI (mismo patrón que [[knowledge-base-ghl]])
- **Permiso requerido:** "Manage Reviews AI Agents" en el user
- **Límite preview:** 50 generaciones / 24h
- **Asignación:** después del save, se asignan Reglas (sentimiento + Google Business Pages + Round Robin) desde la pantalla de Reviews AI Settings

## Modelo del form (exacto, según UI 2026)

| Campo | Tipo | Notas |
|---|---|---|
| **Agent Name** | text, requerido | Ej: "Reviews AI - <Cliente> - Positivos" |
| **Agent Instructions** | textarea, requerido | Prompt corrido. Es **el** entregable principal |
| **Tone** | multi-select, MAX 2 | Opciones: No Tone, Professional, Funny, Empathetic, Optimistic, Playful, Grateful, Friendly, Concise, Inquisitive, Solution Oriented |
| **Language** | dropdown | `Dynamic` (autodetecta y responde en el idioma de la reseña) **o** `Fixed` + locale |
| **Review Source** | multi-select | Solo `Google` disponible hoy |
| **Review Type** | dropdown | `All Reviews` / `Positive` / `Neutral` / `Negative` — define a qué reseñas responde este agente |
| **Footer** | textarea, opcional | Texto fijo al final de cada respuesta (firma, CTA, link a WhatsApp, etc.) |

## Inputs que pido al usuario (si no están)

1. **Cliente** (nombre comercial) — para naming y voz
2. **Sentimiento target** — Positive / Neutral / Negative / All (define Review Type + prompt)
3. **Voz de marca** — primera persona como humano (estilo bot-persona Propiedades Ecuador) o "del equipo de [Cliente]"
4. **Idioma** — Dynamic (recomendado para clientes LatAm con reseñas en ES/EN/PT) o Fixed
5. **Footer opcional** — firma, link, CTA

Si falta algo crítico aplico defaults sensatos y lo digo en el output.

## Defaults por sentimiento

### Positive
- Tones: `Grateful` + `Friendly`
- Objetivo: agradecer específicamente lo mencionado, reforzar valor, invitar a volver
- Footer típico: "¡Gracias por elegirnos! 💙"

### Neutral
- Tones: `Professional` + `Solution Oriented`
- Objetivo: agradecer feedback, ofrecer canal directo para profundizar, mostrar interés en mejorar
- Footer típico: link a WhatsApp / contacto

### Negative
- Tones: `Empathetic` + `Solution Oriented`
- Objetivo: validar la queja sin admitir culpa pública, **mover la conversación off-platform** (canal privado), nunca prometer reembolsos/compensaciones públicamente
- Footer típico: "Por favor escribinos a [WhatsApp] así lo resolvemos personalmente."

## Reglas duras del prompt (Agent Instructions)

1. **Idioma:** "Responde siempre en el idioma de la reseña" si Language=Dynamic
2. **Longitud:** 2-4 frases máx (las respuestas largas se ven como template)
3. **Personalización:** referenciar al menos un detalle específico de la reseña (nombre del reviewer, producto/servicio, ubicación)
4. **No prometer:** descuentos, reembolsos, productos gratis, plazos específicos
5. **No mencionar:** que es una IA, "como inteligencia artificial", "como asistente virtual"
6. **No firmar:** el footer ya cumple esa función — el prompt no debe cerrar con firma
7. **Voz de marca:** si el cliente trabaja con bot-persona (ej. Emilio en Propiedades Ecuador), hablar en primera persona del nombre
8. **Para Negative:** prohibido discutir, justificarse o dar contexto en público — solo empatía + canal privado

## Formato de output

Entregar bloque markdown con TODOS los campos del form, listos para copy-paste, en este orden exacto. Cada campo va en su propio code block para que el usuario copie con un click.

```
## Reviews AI Agent — <Cliente> — <Sentimiento>

**Agent Name**
`Reviews AI - <Cliente> - <Sentimiento>`

**Agent Instructions** (pegar en el textarea del modal)
```
<PROMPT CORRIDO — 150-300 palabras, en español si cliente LatAm, sin viñetas internas, párrafo continuo>
```

**Tones** (seleccionar estas 2 pills)
- <Tone 1>
- <Tone 2>

**Language**
`Dynamic` → fallback: `Spanish (Latin America)`
(o `Fixed` + locale específico si aplica)

**Review Source**
`Google`

**Review Type**
`<All Reviews | Positive | Neutral | Negative>`

**Footer**
```
<texto del footer o "(dejar vacío)">
```

---

### Después del Save (en Reviews AI Settings)
- Asignar **Google Business Page**: <ubicación(es) del cliente>
- Regla de asignación: **<sentimiento> → este agente**
- Round Robin: <Sí, si hay múltiples agentes para el mismo sentimiento / No>
```

## Estructura del prompt (Agent Instructions)

Plantilla de párrafo corrido para `Agent Instructions`:

```
Eres [nombre o "del equipo de <Cliente>"], respondiendo a una reseña de Google de un cliente real. Tu objetivo es <objetivo según sentimiento>. Lee la reseña con atención y referencia al menos un detalle concreto que mencionó el reviewer (nombre, producto, experiencia, ubicación). Responde en el mismo idioma de la reseña en 2 a 4 frases. <Reglas específicas del sentimiento: para Positive — agradecer con calidez genuina, reforzar el valor mencionado, invitar a volver sin sonar comercial. Para Neutral — agradecer el feedback honesto, mostrar interés genuino en entender mejor, ofrecer un canal directo. Para Negative — validar la frustración con empatía sin admitir culpa, no discutir ni justificar públicamente, mover la conversación a un canal privado para resolverlo personalmente.> No menciones que eres una IA. No prometas descuentos, reembolsos ni compensaciones específicas. No firmes la respuesta — el footer se encarga de eso. Tono: <Tone 1> + <Tone 2>. Voz de marca: <descripción breve de la voz del cliente>.
```

## Flow

1. Si falta info → pedirla con AskUserQuestion (1-3 preguntas máx)
2. Aplicar defaults por sentimiento
3. Generar prompt corrido siguiendo la plantilla
4. Entregar el bloque markdown con los 7 campos
5. Cerrar con: "Pegalo en Reputation Management → Settings → Reviews AI → Create Agent. Después asigná el Google Business Page y la regla de sentimiento."

## Multi-agente

Si el usuario pide "los 3" (Positive + Neutral + Negative) generar 3 outputs separados, uno por sentimiento, con sus defaults aplicados. En ese caso recordar al final que **cada agente se carga por separado** en el modal.

## Relacionadas

- [[knowledge-base-ghl]] — mismo patrón de carga manual
- [[workflows-ghl]] — si después se quiere automatizar acciones post-reseña (notificar al dueño si Negative, etc.)
- [[bot-base]] — para diseñar la voz/persona del cliente si todavía no existe
