---
name: propuesta-comercial
description: Genera propuestas comerciales cliente-facing en HTML standalone responsive mobile con doble entrega (v1.0 Esencial + v2.0 Recomendada + index.html selector + publish.sh a GitHub Pages). Estética dark mode tipo "claude.ai artifact" con sidebar TOC numerada, fonts Inter + Space Grotesk + Source Serif 4 italic, gradient text en hero, glow shadows, pills de colores, phase-cards horizontales, wf-cards expandibles. Pricing transparente, riesgos identificados, próximos pasos. Republicable con un solo comando. Disparadores - "/propuesta-comercial", "armá la propuesta para [cliente]", "propuesta de [cliente]", "html de propuesta", "cotización para [cliente]".
---

# propuesta-comercial

Skill para generar propuestas comerciales de mentoring/implementación GHL listas para mandar al cliente, con doble entrega (v1.0 corta + v2.0 detallada) y deploy automático a GitHub Pages.

## Cuándo dispara

- Slash command: `/propuesta-comercial <Cliente>`
- Keywords: "armá la propuesta", "armá la cotización", "propuesta para [cliente]", "propuesta comercial", "html de propuesta"
- Cuando Andrés terminó el discovery (reunión 1) y quiere mandarle al cliente la cotización formal antes de arrancar implementación

## NO dispara para

- Propuestas internas no cliente-facing (eso es `.md` simple)
- Cotizaciones de un solo servicio puntual sin alcance (ej: "cuánto sale 1 bot suelto") — esto es una sola línea de WhatsApp, no una propuesta
- Documentación post-implementación (eso es BLUEPRINT — usar `comercial-ghl`)

## Pre-requisitos

1. **Discovery del cliente** — idealmente `<proyecto>/discovery-resumen.md` o equivalente con: cliente, equipo, pain principal, stack actual, scope acordado, pricing acordado, próximos pasos.
2. **Pricing acordado** con Andrés (cuánto cobra el mentoring + qué incluye).
3. **Alcance acordado** — qué deliverables entran en mes 1, qué queda fuera.
4. **GitHub CLI (`gh`) autenticado** en cuenta `andreslinares-tech` para publicar.

Si falta alguno de estos, **preguntar antes de generar**.

## Inputs esperados

Recopilar (preguntar si no están claros):

### Datos del cliente
- **Nombre completo del cliente** (ej: "Tu Asesor Financiero")
- **Nombre corto** para repo y URLs (ej: "tu-asesor-financiero")
- **Tagline** del negocio en 1 línea
- **Equipo orgánico** (lista de nombres que van a estar en las sesiones)
- **Frase ancla del cliente** (opcional — quote de algún decisor que ancla la propuesta)

### Hero
- **2 líneas H1** con palabras destacadas en gradient (ej: "Que la IA no [los coma] / Que les [devuelva tiempo]")
- **Subtítulo** — 1-2 frases describiendo el deliverable del mes 1
- **Pills de header** — 5-6 hechos clave (ej: "5 sesiones · 60 min", "200 leads migrados")

### Diagnóstico
- **Activos que YA tienen** (3-6 items concretos)
- **Lo que falta** que cubrimos (3-6 items)

### Sesiones (5 sesiones, 60 min cada una)
Por cada sesión:
- Título
- Subtítulo italic (1 frase contexto)
- 4-6 bloques (Bloque · Tiempo · Contenido)
- Deliverable concreto
- Tarea para el equipo entre sesiones

### Pricing
- **Software recurrente** (GHL plan + WhatsApp)
- **Mentoring one-time** (USD que cobra Andrés)
- **Total mes 1** (suma)
- **Recurrente desde mes 2**
- **Lista de qué incluye** (8-10 bullets)

### Riesgos (solo v2.0)
- 3-5 riesgos con su mitigación

### Horas/semana ahorradas (solo v2.0)
- 4 deliverables con estimación de horas ahorradas
- Total estimado

### Próximos pasos
- 3-5 pasos concretos para arrancar

### Deploy
- **REPO_OWNER** — default `andreslinares-tech`
- **REPO_NAME** — usualmente `<cliente-slug>-propuesta`

## Playbook paso a paso

### Paso 1 — Detectar discovery

Buscar en `<proyecto>/discovery-resumen.md` o equivalente. Si no existe, pedirle a Andrés que pegue el resumen del discovery o el transcript de la reunión.

### Paso 2 — Recolectar inputs

Repasar el discovery y extraer todos los inputs listados arriba. Si algo falta, **una sola pregunta** consolidada al user — no preguntar cosa por cosa.

### Paso 3 — Confirmar alcance + pricing con Andrés

Antes de generar HTMLs, mostrar a Andrés un breve resumen tipo:

```
Voy a generar:
- v1.0 Esencial (~6 secciones, lectura 3 min)
- v2.0 Recomendada (~10 secciones, lectura 8 min)
- index.html landing selector
- publish.sh para deploy a https://andreslinares-tech.github.io/<repo>/

Cliente: <X>
Equipo: <X>
Mentoring: USD <X>
Total mes 1: USD <X>
Sesiones: S1 <X> / S2 <X> / ...

¿Confirmás estos datos antes de generar?
```

### Paso 4 — Generar los 4 archivos en `<proyecto>/`

**Archivos canónicos:**
- `<proyecto>/index.html` — landing selector v1.0 vs v2.0
- `<proyecto>/propuesta-v1.0-<cliente-slug>.html` — versión esencial
- `<proyecto>/propuesta-v2.0-<cliente-slug>.html` — versión recomendada
- `<proyecto>/publish.sh` — deploy GitHub Pages

**Cómo generar:**

1. Leer `~/.claude/skills/propuesta-comercial/plantillas/index.html`, `propuesta-v1.0.html`, `propuesta-v2.0.html`, `publish.sh` como referencia visual + estructural.
2. **Copiar la estructura completa** (head, fonts, paleta, sidebar TOC, secciones numeradas, classes CSS).
3. **Reemplazar el contenido** de Tu Asesor Financiero por el del nuevo cliente:
   - Header sidebar (cliente name, equipo, stack)
   - Hero (frase + pills + CTA buttons)
   - Sección 01 Cliente (tabla step-table con datos)
   - Sección 02 Filosofía (3 pilares con iconos)
   - Sección 03 Diagnóstico (activos vs falta)
   - Sección 04 Mes 1 (5 phase-cards horizontales)
   - Sección 05 Detalle por sesión (5 wf-cards expandibles)
   - Sección 06 Deliverables (5 stage-cards horizontales)
   - Sección 07 Horas ahorradas (tabla)
   - Sección 08 Inversión (recurrente + one-time card con glow + total)
   - Sección 09 Riesgos (5 risk-cards con borde amber)
   - Sección 10 Próximos pasos (step-num list)
4. **NO modificar** el `<style>` block — la paleta, fonts, classes son fijas.
5. **Mantener** las animaciones (`animate-pulse` en dot, hover transitions en cards).

### Paso 5 — Personalizar el `publish.sh`

Reemplazar en el script:
- `REPO_NAME="tu-asesor-financiero-propuesta"` → `REPO_NAME="<cliente-slug>-propuesta"`
- `SRC_V1` y `SRC_V2` → apuntar a los archivos del cliente nuevo
- Descripción del repo

Hacer ejecutable: `chmod +x publish.sh`.

### Paso 6 — Deploy a GitHub Pages

Ejecutar `./publish.sh "Initial publish — propuestas v1.0 + v2.0 + landing"`.

Devolver al user las 3 URLs:
```
🔗 Landing: https://andreslinares-tech.github.io/<cliente-slug>-propuesta/
🔗 v1.0:    https://andreslinares-tech.github.io/<cliente-slug>-propuesta/propuesta-v1.0.html
🔗 v2.0:    https://andreslinares-tech.github.io/<cliente-slug>-propuesta/propuesta-v2.0.html
```

### Paso 7 — Validación

Abrir las 3 URLs en navegador con `open` y avisar a Andrés:
- "Mirá el render. Si querés ajustar copy, pricing o sesiones, te toco las secciones que digas y republico."
- Recordar: GitHub Pages tarda 30-60 seg en propagar primer deploy.

## Outputs

```
<proyecto-cliente>/
├── index.html                                 ← landing selector
├── propuesta-v1.0-<cliente-slug>.html         ← esencial
├── propuesta-v2.0-<cliente-slug>.html         ← recomendada
├── publish.sh                                 ← deploy GitHub Pages (idempotente)
└── .publish/                                  ← cache git del repo público (auto-gestionado, ignorable)
```

## Estética visual obligatoria (NO modificar)

### Stack
- **Tailwind CDN** (`https://cdn.tailwindcss.com`)
- **Fonts** (Google Fonts): Inter (body) + Space Grotesk (display H1/H2/H3) + Geist Mono (pills, tags) + Source Serif 4 italic (subtítulos, quotes)
- **Sin Mermaid** — Mermaid no renderiza confiable en mobile, todos los diagramas son CSS nativo (phase-cards, stage-cards horizontales scrolleables)
- **Sin build, sin npm** — abre directo en navegador

### Paleta (variables CSS)
- `--bg: #0a0a0f` (negro puro)
- `--surface: #14141c`
- `--surface-2: #1a1a24`
- `--violet: #7c3aed` (accent principal — triggers, CTA)
- Cyan `#22d3ee` (deliverables)
- Amber `#fbbf24` (SLA, atención)
- Emerald `#10b981` (incluido, completado)
- Rose `#f43f5e` (riesgos, fuera de scope)

### Componentes obligatorios
- **Sidebar TOC** sticky a la izquierda con secciones numeradas 01-10 (oculto < lg)
- **Hero gradient text** con `.gradient-text` en palabras clave
- **Pull-quote** con `Source Serif 4 italic` para frase del cliente
- **Pills** semánticas (`pill-violet`, `pill-cyan`, `pill-amber`, `pill-emerald`, `pill-rose`, `pill-blue`, `pill-zinc`)
- **Pillars** con icon-box colored (briefcase / lightning / book SVG inline)
- **Phase cards horizontales** scrolleables con `▸` separadores
- **Stage cards** con `accent` colored top
- **Wf-cards expandibles** `<details>` con `<summary>` (la primera `open`)
- **Step tables** con `Geist Mono` headers
- **Risk cards** con borde-left amber 3px
- **Step-num** circles para "próximos pasos"
- **Glow shadows** (`glow-violet`, `glow-cyan`, `glow-emerald`) en pricing card y total
- **Sticky CTA mobile** (oculto en desktop) abajo con bg violet

### Mobile-first
- Single column < 640px
- Sidebar TOC se oculta < 1024px
- Phase-cards y stage-cards hacen scroll horizontal nativo (`overflow-x-auto`)
- Sticky CTA mobile abajo
- Header sticky mobile arriba

## Reglas duras

1. **NO usar Mermaid** — todos los diagramas son CSS nativo (phase-cards, stage-cards). Mermaid renderiza roto en mobile y se corta el texto.
2. **NO modificar el `<style>` block del template** — la paleta, fonts, classes están afinadas y no quiero romper el lenguaje visual.
3. **NO agregar secciones nuevas** sin pedirle al user — las 10 secciones cubren el 95% de los casos.
4. **NO crear diagramas Mermaid** ni embebidos ni separados — si surge la necesidad, reemplazar con phase-cards o stage-cards.
5. **NO eliminar el sticky CTA mobile** — es crítico para que el cliente abra el pricing al ver en celular.
6. **NO mencionar fase 2** — Andrés decidió que las propuestas se enfocan en mes 1, lo posterior se conversa después.
7. **Versionar `<header>` con la versión** (v1.0, v2.0). Si Andrés pide v3.0, crear archivo nuevo, no sobreescribir.
8. **Idioma español rioplatense** (Andrés es argentino, clientes LatAm). Términos GHL en inglés literal (Bot Goals, Workflow, Custom Fields).
9. **Pricing en USD siempre**, formato `USD 500` (no `$500` ni `500 USD`).
10. **Validar en mobile real** antes de mandar al cliente — no asumir que se ve bien solo porque desktop OK.

## Referencias

### Templates fuente
- `~/.claude/skills/propuesta-comercial/plantillas/index.html`
- `~/.claude/skills/propuesta-comercial/plantillas/propuesta-v1.0.html`
- `~/.claude/skills/propuesta-comercial/plantillas/propuesta-v2.0.html`
- `~/.claude/skills/propuesta-comercial/plantillas/publish.sh`

### Memorias del usuario aplicables

- `feedback_visual_default.md` — Andrés es muy visual, todos los flujos como HTML
- `feedback_idioma_espanol_clientes_latam.md` — output cliente-facing en español
- `feedback_copy_button_prompts.md` — botón Copy en bloques pegables (no aplica acá pero ojo si sumás bloques copiables)
- `feedback_estilo_visual_html_clientfacing.md` — UN solo HTML por entregable (acá son 3 pero diferentes propósitos: landing + v1.0 + v2.0)
- `feedback_whatsapp_pricing_reseller.md` — WhatsApp API oficial USD 20 al cliente final (no USD 10 base GHL)
- `feedback_whatsapp_no_oficial_pricing.md` — WhatsApp no oficial USD 39/mes flat

### Caso de uso de referencia

`ejemplos/tu-asesor-financiero.md` — caso real completo (5 personas, 200 leads HubSpot a migrar, 1 bot Q&A interno, 5 workflows, USD 500 mentoring, USD 67 GHL básica). Vale como esqueleto canónico.

## Validación

1. Abrir cada HTML en Chrome desktop — sidebar TOC navega, todas las secciones renderizan, glow shadows visibles.
2. Abrir en mobile (iPhone Safari / Chrome Android) — single column, sin scroll horizontal, sticky CTA visible, phase-cards scrollean horizontal.
3. Sumar pricing: Recurrente + One-time = Total mes 1 visible. Sin double-counting.
4. Cada sesión cierra en 60 min (sumar bloques de la step-table).
5. **Lectura cruzada con discovery** — quotes del cliente coinciden, datos del equipo coinciden, pricing coincide con lo acordado.
6. **Andrés revisa antes de mandar al cliente** — pasada final + ajustes finos de tono.

## Casos de uso conocidos

Ver `ejemplos/`:
- `tu-asesor-financiero.md` — caso simple completo (mentoring 5 sesiones, 1 bot Q&A, USD 587 mes 1)

## Closing

Después de publicar:
- Devolver al user las 3 URLs (landing + v1.0 + v2.0)
- Sugerir abrir todas en navegador con `open <url>`
- Recordar: para republicar después de cambios, solo `cd <proyecto> && ./publish.sh "<mensaje>"`
- Sugerir agregar `<meta name="robots" content="noindex">` a los HTMLs si el cliente es sensible y no quiere que aparezca en Google
