# 00c — Propuestas comerciales (post-discovery, pre-implementación)

> **Dónde encaja en el ciclo:** después del discovery (R1 con cliente) y antes de empezar a armar el pipeline / CFs / workflows. Es el entregable cliente-facing que cierra el contrato y define alcance + pricing antes de invertir tiempo en el setup.

---

## Skill ejecutable

**`/propuesta-comercial <cliente>`** → genera 4 archivos cliente-facing y los publica a GitHub Pages.

Skill: `~/.claude/skills/propuesta-comercial/SKILL.md`

### Outputs

```
<proyecto>/
├── index.html                            ← landing selector v1.0 vs v2.0
├── propuesta-v1.0-<cliente-slug>.html    ← Esencial (~3 min lectura)
├── propuesta-v2.0-<cliente-slug>.html    ← Recomendada (~8 min lectura)
└── publish.sh                            ← deploy GitHub Pages (idempotente)
```

URL final: `https://andreslinares-tech.github.io/<cliente-slug>-propuesta/`

---

## Doble entrega (v1.0 + v2.0)

### v1.0 Esencial — 6 secciones

Para clientes que quieren leer rápido en mobile:
1. Cliente
2. Diagnóstico (3 stats con gradient text)
3. Qué entregamos (4 cards con íconos)
4. 5 sesiones (phase-cards horizontales)
5. Inversión (pricing transparente)
6. Próximos pasos

### v2.0 Recomendada — 10 secciones

Para clientes que quieren detalle:
1. Cliente
2. Filosofía (3 pilares con íconos)
3. Diagnóstico (activos vs falta lado a lado)
4. Mes 1 (5 phase-cards horizontales)
5. **Detalle por sesión** (5 wf-cards expandibles con tabla bloque/tiempo/contenido + deliverable + tarea)
6. Deliverables (5 stage-cards con accent gradient)
7. Horas/semana ahorradas (tabla)
8. Inversión (recurrente + one-time card con glow + total)
9. Riesgos (5 risk-cards con borde amber)
10. Próximos pasos

### Mismo precio, mismo alcance

Las dos versiones cierran con el mismo total mes 1. La diferencia es solo nivel de detalle. El cliente elige cuál quiere leer desde el `index.html` selector.

---

## Estética visual obligatoria

- **Stack:** Tailwind CDN + Google Fonts (Inter + Space Grotesk + Geist Mono + Source Serif 4)
- **Sin Mermaid** — todo CSS nativo (Mermaid renderiza roto en mobile)
- **Sin build, sin npm** — abre directo en navegador
- **Background pure black** `#0a0a0f`
- **Sidebar TOC** sticky con secciones numeradas 01-10 (oculta < lg)
- **Hero gradient text** en frases clave
- **Pull-quote** del cliente con `Source Serif 4 italic`
- **Pillars con íconos** en cajas coloridas (briefcase, lightning, book SVG inline)
- **Phase-cards** horizontales scrolleables con `▸` separadores
- **Stage-cards** con accent gradient top
- **Wf-cards expandibles** `<details>` (la primera `open`)
- **Risk-cards** con borde-left amber 3px
- **Step-num** circles para próximos pasos
- **Glow shadows** en pricing card y total card
- **Sticky CTA mobile** abajo (oculto en desktop)

Detalles + componentes en `~/.claude/skills/propuesta-comercial/plantillas/`.

---

## Cuándo dispara

- Después de R1 cuando el cliente pide "mandame la propuesta"
- Cuando Andrés quiere formalizar pricing + alcance antes de arrancar setup
- NO usar para cotizaciones de un servicio puntual (eso va por WhatsApp)

## Pre-requisitos

1. `<proyecto>/discovery-resumen.md` o equivalente con cliente, equipo, pain, stack, scope, pricing.
2. Pricing acordado con Andrés.
3. Alcance acordado (qué entra mes 1, qué queda fuera).
4. `gh` CLI autenticado en `andreslinares-tech`.

---

## Inputs canónicos

Lo que la skill necesita para llenar las secciones:

- **Cliente:** nombre, slug, tagline, equipo, frase ancla
- **Hero:** 2 líneas H1 (con gradient en palabras clave), subtítulo, pills de header
- **Diagnóstico:** activos que tienen / lo que falta
- **5 sesiones:** título, subtítulo italic, 4-6 bloques (tiempo + contenido), deliverable, tarea
- **Pricing:** GHL plan, WhatsApp, mentoring one-time, total mes 1, recurrente desde mes 2, lista de inclusiones
- **Riesgos (v2.0):** 3-5 con mitigación
- **Horas ahorradas (v2.0):** 4 deliverables con estimación
- **Próximos pasos:** 3-5 acciones concretas pre-S1
- **Deploy:** REPO_OWNER (default `andreslinares-tech`), REPO_NAME (`<cliente-slug>-propuesta`)

---

## Reglas duras

- Pricing en USD siempre (`USD 500`, no `$500` ni `500 USD`)
- Idioma español rioplatense, términos GHL en inglés literal (Bot Goals, Workflow, Custom Fields)
- NO Mermaid
- NO modificar el `<style>` block del template
- NO mencionar fase 2 (las propuestas se enfocan en mes 1)
- Versionar header con la versión (v1.0, v2.0). Si hay v3.0, nuevo archivo
- Validar en mobile real antes de mandar al cliente

---

## Caso de referencia

**Tu Asesor Financiero** (mayo 2026):
- Mentoring 5 sesiones × 60 min × 5 personas = USD 500
- GHL básica USD 67/mes + WhatsApp USD 20/mes
- Total mes 1: **USD 587**
- 1 bot Q&A interno + 5 workflows críticos + 200 leads migrados de HubSpot

URLs publicadas:
- https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/

Detalle completo + slots llenos: `~/.claude/skills/propuesta-comercial/ejemplos/tu-asesor-financiero.md`

---

## Archivos relacionados en este curso

- [00-introduccion.md](00-introduccion.md) — paso cero (discovery con Fathom)
- [00b-estructura-creacion.md](00b-estructura-creacion.md) — flujo discovery → infraestructura comercial vía IA
- **00c-propuestas-comerciales.md** ← este archivo (post-discovery, pre-setup)
- [01-pipeline.md](01-pipeline.md) — primer entregable técnico después de la propuesta firmada
