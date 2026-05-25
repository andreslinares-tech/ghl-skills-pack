# Guía Técnica — Estilo visual obligatorio para HTMLs cliente-facing

> **Tipo**: Guía operativa de Andrés (no doc oficial GHL).
> **Cobertura**: sistema visual canónico para HTMLs entregables del proyecto comercial.
> **Origen**: BLUEPRINT-BOT.html y KICKOFF-VISUAL.html de GAM Odontología (referencia gold).
> **Procesado**: 2026-05-09 · actualizado 2026-05-09

---

## ⚠️ REGLA #0 — un solo archivo canónico: BLUEPRINT-BOT.html

> **Cuando Andrés pide "estructura completa", "plan completo", "comercial-ghl", "implementación GHL", o cualquier output cliente-facing del sistema completo del cliente → el output ES el BLUEPRINT-BOT.html.**
>
> **NO crear archivos separados como `PLAN-COMPLETO-VISUAL.html`, `PLAN-IMPLEMENTACION.html`, `SETUP-VISUAL.html`, etc. Esos son ruido.**

### Qué contiene el BLUEPRINT-BOT.html canónico

Una sola página que cubre TODO:
1. Hero con datos del cliente
2. **Pipeline** (kanban con stage-cards + zonas)
3. **Custom Fields** (tabla + Custom Values + tags)
4. **Automatizaciones** (workflows con doble entrega)
5. **Bot config completa** (Settings + 3 prompts + Bot Actions + Stop Bot + Add Contact Info + Transfer + Reserva + Follow-up)
6. **Knowledge Base** (3 KBs)
7. **WhatsApp Meta** (plantillas)
8. **Pricing** al cliente
9. **Roadmap / fases del proyecto**
10. **Riesgos + mitigaciones**
11. **Próximos pasos / Checklist implementación**

### Convención de archivos por proyecto cliente

```
<cliente>/_diagramas/
├── BLUEPRINT-BOT.html       ← canónico · contiene TODO el sistema
├── KICKOFF-VISUAL.html       ← visual de la reunión 1 (kickoff con cliente)
└── publish.sh                ← script que publica BLUEPRINT como index a GitHub Pages
```

**El index.html del repo público = BLUEPRINT-BOT.html**. KICKOFF queda como recurso accesible por su nombre (referencia histórica).

### Qué NO hacer

- ❌ Crear archivo separado `PLAN-COMPLETO-VISUAL.html` o similar
- ❌ Generar HTMLs duplicados con info que ya está en el BLUEPRINT
- ❌ Tener varios "outputs cliente-facing" en paralelo

### Qué SÍ hacer

- ✅ **Extender el BLUEPRINT existente** agregando secciones nuevas cuando aparece info nueva
- ✅ Mantener el TOC sidebar actualizado con las nuevas secciones
- ✅ Versionar el BLUEPRINT (v0 → v1 → v2) en el header — no crear archivos paralelos
- ✅ Si se publica, que el BLUEPRINT sea siempre el `index.html` de la URL pública

---

## ⚠️ Regla dura

Cuando una skill genere un HTML cliente-facing visual (PLAN-COMPLETO-VISUAL.html, blueprints de bot, kickoffs visuales, plan de implementación, etc.), **debe usar el sistema de diseño definido abajo**.

NO usar:
- ❌ CSS custom dark mode genérico tipo "VSCode-like"
- ❌ Mermaid renderizado inline (los diagramas tienen que ser SVG inline custom)
- ❌ Estilos minimalistas tipo dashboard tech
- ❌ Mezclas de paletas

SÍ usar:
- ✅ **Tailwind CDN**
- ✅ **Geist + Geist Mono + Source Serif 4** (Google Fonts)
- ✅ **Grain pattern** sutil de fondo
- ✅ **Pills de colores** semánticos
- ✅ **SVG inline** para diagramas (no Mermaid)
- ✅ **Border radius generoso** (16px - 24px)

---

## Stack canónico

```html
<!DOCTYPE html>
<html lang="es" class="dark">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>...</title>

  <!-- Tailwind CDN -->
  <script src="https://cdn.tailwindcss.com"></script>

  <!-- Geist fonts -->
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Geist:wght@300;400;500;600;700&family=Geist+Mono:wght@400;500&family=Source+Serif+4:ital,wght@1,400;1,500&display=swap" rel="stylesheet">

  <style>
    body {
      font-family: 'Geist', system-ui, sans-serif;
      font-feature-settings: 'cv11', 'ss01';
    }
    .font-mono { font-family: 'Geist Mono', ui-monospace, monospace; }
    .serif-italic { font-family: 'Source Serif 4', Georgia, serif; font-style: italic; }
    html { scroll-behavior: smooth; }

    /* Grain pattern sutil de fondo */
    .grain::before {
      content: ''; position: fixed; inset: 0; pointer-events: none; opacity: 0.012; z-index: 0;
      background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 200 200' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)'/%3E%3C/svg%3E");
    }
  </style>
</head>
<body class="bg-zinc-950 text-zinc-100 grain">
  <!-- ... -->
</body>
</html>
```

---

## Tipografía

| Uso | Clase Tailwind | Variante |
|---|---|---|
| **H1 hero** | `text-4xl md:text-6xl font-semibold tracking-tight leading-[1.05]` | Geist |
| **H2 sección** | `text-3xl md:text-4xl font-semibold tracking-tight mb-3` | Geist |
| **H3 sub-sección** | `text-xl md:text-2xl font-medium` | Geist |
| **Body** | default Tailwind | Geist 400 |
| **Code/Mono** | `class="font-mono"` | Geist Mono |
| **Italic destacado** | `class="serif-italic"` | Source Serif 4 |

---

## Componentes canónicos

### `.diagram-card` — Cards grandes (diagramas, secciones principales)

```css
.diagram-card {
  background: rgba(9, 9, 11, 0.4);
  border: 1px solid rgba(255, 255, 255, 0.06);
  border-radius: 24px;
  padding: 32px;
}
.diagram-card svg {
  display: block;
  max-width: 100%;
  height: auto;
}
```

### `.action-card` — Cards medianas (acciones, items)

```css
.action-card {
  background: rgba(9, 9, 11, 0.5);
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 16px;
  padding: 20px;
  position: relative;
}
.action-card + .action-card { margin-top: 12px; }
.action-card .label {
  font-family: 'Geist Mono', ui-monospace, monospace;
  font-size: 11px;
  color: rgb(255 255 255);
}
.action-card .value-strong { color: rgb(255 255 255); font-weight: 500; }
.action-card .value-mono {
  color: rgb(255 255 255);
  font-family: 'Geist Mono', ui-monospace, monospace;
  font-size: 12px;
}
.action-card .value-desc {
  color: rgb(255 255 255);
  font-size: 12px;
  line-height: 1.65;
}

.action-grid {
  display: grid;
  grid-template-columns: 220px 1fr;
  gap: 14px 18px;
  align-items: start;
}
@media (max-width: 768px) {
  .action-grid { grid-template-columns: 1fr; gap: 4px; }
}
```

### `.pill-*` — Labels semánticos coloreados

```css
.pill {
  display: inline-block;
  padding: 2px 8px;
  border-radius: 6px;
  font-size: 11px;
  font-family: 'Geist Mono', ui-monospace, monospace;
}
.pill-violet  { background: rgba(139, 92, 246, 0.15); border: 1px solid rgba(139, 92, 246, 0.3); color: rgb(196, 181, 253); }
.pill-amber   { background: rgba(245, 158, 11, 0.15); border: 1px solid rgba(245, 158, 11, 0.3); color: rgb(252, 211, 77); }
.pill-cyan    { background: rgba(6, 182, 212, 0.15);  border: 1px solid rgba(6, 182, 212, 0.3);  color: rgb(165, 243, 252); }
.pill-emerald { background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.3); color: rgb(167, 243, 208); }
.pill-rose    { background: rgba(244, 63, 94, 0.15);  border: 1px solid rgba(244, 63, 94, 0.3);  color: rgb(253, 164, 175); }
.pill-blue    { background: rgba(59, 130, 246, 0.15); border: 1px solid rgba(59, 130, 246, 0.3); color: rgb(147, 197, 253); }
.pill-zinc    { background: rgba(113, 113, 122, 0.15); border: 1px solid rgba(113, 113, 122, 0.3); color: rgb(212, 212, 216); }
.pill-red     { background: rgba(239, 68, 68, 0.18);  border: 1px solid rgba(239, 68, 68, 0.4);  color: rgb(252, 165, 165); }
```

**Mapeo semántico**:
- `pill-violet` — Bot, automatización
- `pill-blue` — Humano, gestión
- `pill-amber` — Atención, SLA, warning
- `pill-emerald` — Éxito, ganado
- `pill-cyan` — Info, fields, dato
- `pill-rose` — Crítico, urgente
- `pill-zinc` — Neutro, descartado, gris
- `pill-red` — Error, prohibido

### `.prompt-block` + `.copy-btn` — Bloques copiables

```css
.prompt-block {
  background: rgba(15, 12, 28, 0.6);
  border: 1px solid rgba(139, 92, 246, 0.18);
  border-left: 3px solid rgba(139, 92, 246, 0.5);
  border-radius: 12px;
  padding: 18px 20px;
  font-family: 'Geist Mono', ui-monospace, monospace;
  font-size: 12px;
  line-height: 1.65;
  color: rgb(255, 255, 255);
  white-space: pre-wrap;
  overflow-x: auto;
}
.prompt-block.amber {
  border: 1px solid rgba(245, 158, 11, 0.2);
  border-left: 3px solid rgba(245, 158, 11, 0.5);
  background: rgba(28, 22, 12, 0.6);
}

.prompt-wrap { position: relative; }
.prompt-wrap .prompt-block { padding-top: 42px; }
.copy-btn {
  position: absolute; top: 10px; right: 12px;
  background: rgba(139, 92, 246, 0.15);
  border: 1px solid rgba(139, 92, 246, 0.35);
  color: rgb(196, 181, 253);
  padding: 5px 10px;
  border-radius: 8px;
  font-family: 'Geist Mono', ui-monospace, monospace;
  font-size: 11px;
  cursor: pointer;
  z-index: 2;
}
.copy-btn:hover { background: rgba(139, 92, 246, 0.28); }
.copy-btn.copied {
  background: rgba(16, 185, 129, 0.18);
  border-color: rgba(16, 185, 129, 0.5);
  color: rgb(167, 243, 208);
}
@media print { .copy-btn { display: none; } }
```

> Memoria `feedback_copy_button_prompts.md` aplica acá: todo prompt/estructura para pegar en GHL lleva botón Copy.

### `details.wf-card` — Workflows expandibles

```css
details.wf-card {
  background: rgba(9, 9, 11, 0.5);
  border: 1px solid rgba(255, 255, 255, 0.08);
  border-radius: 16px;
  margin-bottom: 14px;
  overflow: hidden;
}
details.wf-card[open] { border-color: rgba(139, 92, 246, 0.25); }
details.wf-card > summary {
  padding: 18px 22px;
  cursor: pointer;
  list-style: none;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  flex-wrap: wrap;
}
details.wf-card > summary::-webkit-details-marker { display: none; }
details.wf-card > summary::after {
  content: '＋';
  font-family: 'Geist Mono', monospace;
  color: rgb(139, 92, 246);
  font-size: 18px;
}
details.wf-card[open] > summary::after { content: '−'; }
details.wf-card > .wf-body {
  padding: 0 22px 22px;
  border-top: 1px solid rgba(255, 255, 255, 0.04);
  padding-top: 18px;
}
```

### `.step-table` — Tablas de pasos

```css
.step-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}
.step-table th {
  text-align: left;
  font-family: 'Geist Mono', monospace;
  font-size: 10px;
  text-transform: uppercase;
  letter-spacing: 0.1em;
  color: rgb(255, 255, 255);
  padding: 10px 14px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.06);
  font-weight: 500;
}
.step-table td {
  padding: 12px 14px;
  vertical-align: top;
  border-bottom: 1px solid rgba(255, 255, 255, 0.04);
  color: rgb(255, 255, 255);
  line-height: 1.6;
}
.step-table td:first-child {
  font-weight: 500;
  width: 220px;
}
.step-table tr:last-child td { border-bottom: none; }
.step-table code {
  font-family: 'Geist Mono', monospace;
  font-size: 12px;
  background: rgba(139, 92, 246, 0.1);
  padding: 1px 6px;
  border-radius: 4px;
  color: rgb(196, 181, 253);
}
```

### `.stage-card` — Pipeline kanban

```css
.stage-card {
  flex-shrink: 0;
  width: 260px;
  border-radius: 14px;
  background: #0f0f0f;
  border: 1px solid rgba(255, 255, 255, 0.08);
  overflow: hidden;
  display: flex;
  flex-direction: column;
}
.stage-card .accent { height: 6px; }
.stage-card .body {
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 10px;
  flex: 1;
}
.stage-card .desc {
  font-size: 11px;
  color: rgb(255, 255, 255);
  line-height: 1.55;
  margin-top: auto;
  padding-top: 8px;
}
```

---

## TOC sticky lateral

```css
.toc-link {
  transition: color 0.15s, border-color 0.15s;
}
.toc-link:hover {
  color: rgb(255 255 255);
  border-left-color: rgb(139 92 246);
}
.toc-link.sub {
  padding-left: 28px;
  font-size: 12px;
}
```

---

## Diagramas — SVG inline custom (NO Mermaid)

> Mermaid se ve bien para draft pero el resultado final cliente-facing **debe ser SVG inline custom**.

Razones:
- Control total sobre estilo (paleta, tipografía, animaciones)
- Mejor accesibilidad
- Sin dependencia de CDN externa
- Texto seleccionable
- Más performante

Patrón típico:
```html
<div class="diagram-card">
  <svg viewBox="0 0 800 400" xmlns="http://www.w3.org/2000/svg">
    <!-- Nodos como rect + text -->
    <!-- Conexiones como path stroke -->
    <!-- Pills como g con rect+text dentro -->
  </svg>
</div>
```

Si necesitás generar el SVG desde un Mermaid existente: **convertirlo manualmente** con la paleta canónica (zinc backgrounds + violet/amber/cyan/emerald accents).

---

## Botón "Copiar" — JS canónico

```javascript
function copy(btn) {
  const block = btn.parentElement.querySelector('.prompt-block');
  const text = block.innerText;
  navigator.clipboard.writeText(text).then(() => {
    btn.classList.add('copied');
    btn.querySelector('.copy-text').textContent = 'Copiado';
    setTimeout(() => {
      btn.classList.remove('copied');
      btn.querySelector('.copy-text').textContent = 'Copiar';
    }, 1500);
  });
}
```

HTML:
```html
<div class="prompt-wrap">
  <button class="copy-btn" onclick="copy(this)">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <rect x="9" y="9" width="13" height="13" rx="2" ry="2"/>
      <path d="M5 15H4a2 2 0 01-2-2V4a2 2 0 012-2h9a2 2 0 012 2v1"/>
    </svg>
    <span class="copy-text">Copiar</span>
  </button>
  <pre class="prompt-block">...</pre>
</div>
```

---

## Layout estándar

```html
<body class="bg-zinc-950 text-zinc-100 grain">
  <div class="relative z-10 max-w-6xl mx-auto px-6 md:px-8 py-10 md:py-16">

    <!-- Header hero -->
    <header class="mb-12 md:mb-16">
      <div class="flex items-center gap-2 mb-6">
        <span class="pill pill-violet">Cliente</span>
        <span class="pill pill-zinc">Generated 2026-05-09</span>
      </div>
      <h1 class="text-4xl md:text-6xl font-semibold tracking-tight leading-[1.05] mb-4">
        Title del documento
      </h1>
      <p class="text-zinc-400 text-lg leading-relaxed max-w-2xl">
        Subtítulo descriptivo en serif italic si querés...
      </p>
    </header>

    <!-- TOC sticky -->
    <nav class="hidden lg:block fixed top-12 right-8 ...">...</nav>

    <!-- Secciones -->
    <section id="..." class="mb-20">
      <h2 class="text-3xl md:text-4xl font-semibold tracking-tight mb-3">...</h2>
      <p class="text-zinc-400 mb-8 max-w-2xl">...</p>
      <!-- Diagrams, action-cards, prompt-blocks, etc. -->
    </section>

  </div>
</body>
```

---

## Reglas operativas para skills GHL

### `pipeline-ghl`
- ✅ Usar `.stage-card` para kanban (no cards genéricas dark mode)
- ✅ Accent bar arriba de cada card según zona (violet/blue/emerald/zinc)
- ✅ Pills con `pill-violet` para etapas bot, `pill-blue` para humanas
- ✅ Diagrama de flujo del pipeline como SVG inline (no Mermaid)

### `comercial-ghl`
- ✅ El `PLAN-COMPLETO-VISUAL.html` debe usar este sistema
- ✅ Hero con badges del cliente
- ✅ Secciones con SVG inline para diagramas
- ✅ Action-cards para fases del proyecto
- ✅ Step-table para checklists
- ✅ Prompt-blocks para Custom Values, configs copiables

### `workflows-ghl`
- ✅ Si genera HTML visual, usar `details.wf-card` para WFs expandibles
- ✅ `step-table` para acciones de cada WF
- ✅ Prompt-blocks con botón Copy para los prompts de AI Builder

### Todas las skills
- ✅ NO usar Mermaid en HTMLs entregables (sí está OK en .md)
- ✅ Estilo dark con grain pattern siempre
- ✅ Geist fonts via Google CDN
- ✅ Botón Copy con paleta violet/amber según contexto

---

## Memoria del usuario aplicable

> Memoria nueva: `feedback_estilo_visual_html_clientfacing.md` — todo HTML cliente-facing usa el sistema definido acá. NO el dark mode genérico Mermaid.

Coexiste con:
- `feedback_visual_default.md` — Mermaid en .md sí, en HTML cliente-facing no
- `feedback_copy_button_prompts.md` — botón Copy obligatorio
- `feedback_pipeline_visual_kanban.md` — kanban horizontal con cards (esto se materializa con `.stage-card`)

---

## Referencias gold (oro)

Estos archivos son la fuente de verdad del estilo:

- `ALCONSULTING/GAM ODONTOLOGÍA/_diagramas/BLUEPRINT-BOT.html` (137K)
- `ALCONSULTING/GAM ODONTOLOGÍA/_diagramas/KICKOFF-VISUAL.html` (57K)
- `ALCONSULTING/AL ODONTOLOGÍA/_diagramas/BLUEPRINT-BOT.html` (mismo patrón)

Cuando una skill GHL genera HTML, **copiar el head + style del BLUEPRINT-BOT.html** y customizar el contenido.
