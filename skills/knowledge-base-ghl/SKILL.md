---
name: knowledge-base-ghl
description: Arma el paquete completo de Knowledge Base de un bot Conversation AI en Go High Level listo para carga manual UI (la API V2 NO expone endpoints CRUD para KB). Soporta 4 fuentes - Web Crawler (4000 URLs max), Documentos PDF/DOC/DOCX/PPT/PPTX/TXT con jerarquía H1-H4, Tables CSV (50000 filas, 500 cols, 50MB max, UTF-8), Rich Text + FAQs manuales. Documenta limites - 15 KBs por location, 7 KBs asignables por bot, 60s indexación. Genera Custom Bot Responses (FAQs) para datos críticos como precios fijos y términos legales. Disparadores - "/knowledge-base-ghl", "armá la KB del bot", "carga la base de conocimiento", "FAQs del bot", "tablas CSV del catálogo".
---

# knowledge-base-ghl

Skill para armar el paquete de Knowledge Base de un bot GHL listo para carga manual.

## Cuándo dispara

- Slash command: `/knowledge-base-ghl <Cliente>`
- Keywords: "armá la KB del bot", "carga la base de conocimiento", "FAQs del bot", "tablas del catálogo"
- Cuando el bot ya está diseñado y necesita el paquete de KB para alimentar respuestas

## Pre-requisitos

1. **Bot diseñado** (output de `bot-pro` existente) — saber qué información debe responder el bot
2. **Discovery con cliente** — qué FAQs tiene, qué docs tiene, qué inventario maneja
3. **Acceso a docs del cliente** (PDFs, Google Docs, sitio web)

## Inputs esperados

- Lista de bots del cliente (1 bot = 1 paquete de KBs, hasta 7 KBs por bot)
- Tipos de info a cargar:
  - Sitio web del cliente (URL)
  - PDFs / DOCXs internos
  - Google Docs (deben estar como "Anyone with link")
  - Catálogo de productos/servicios (input para Tables CSV)
  - Lista de FAQs frecuentes
  - Precios fijos / términos legales (input para Custom Bot Responses)

## Playbook paso a paso

### Paso 1 — Decidir cuántas KBs y cómo distribuir

Reglas:
- **Máximo 15 KBs por location** (límite GHL)
- **Máximo 7 KBs por bot**
- Estrategia recomendada: 1 KB transversal compartida + 1 KB especializada por bot

Para Propiedades Ecuador (4 bots):
- 1 KB **transversal** (horarios, oficinas, licencias, FAQs generales)
- 1 KB **inventario propiedades** (Tables CSV con 40 filas)
- 4 KBs **especializadas** (una por bot)

### Paso 2 — Catalogar fuentes por tipo

#### Web Crawler (hasta 4,000 URLs)

| Profundidad | Cuándo usar |
|---|---|
| URL Exacta | una página específica (ej. página de servicios) |
| Path | subdirectorio (ej. `/servicios/*`) |
| Dominio Completo | sitio entero |

⚠️ Quirk: URL con path → rastrea dominio raíz completo. Para limitar, usar modo **Path** explícito.

#### Documentos (PDF / DOC / DOCX / PPT / PPTX / TXT)

- Imágenes ignoradas
- **Estructura H1-H4 obligatoria** para buen chunking
- Generar template de documentación con headers correctos para que el cliente lo llene

#### Tables CSV (Smart Table Processing)

- 50,000 filas máx
- 500 columnas máx, **20 indexables**
- 50 MB máx
- UTF-8 obligatorio
- Primera fila = encabezados
- ⚠️ Higiene: no nulos en clave, no fórmulas ocultas, no celdas combinadas, no caracteres especiales

**Casos de uso ideales**:
- Inventario de productos (Propiedades Ecuador con 40 propiedades)
- Catálogo de servicios + precios (AL Odontología tratamientos)
- Listado de stock dinámico

#### Rich Text + FAQs manuales

- Para info volátil (cambia frecuente, no quiero re-cargar archivo)
- Para precios fijos / términos legales (Custom Bot Responses) — el LLM no debe variar

### Paso 3 — Generar paquete de carga manual

#### `kb-faqs-manuales.md`

Lista de Q&A en formato copy-paste para Custom Bot Responses:

```
P: ¿Cuánto cuesta la consulta?
R: La consulta cuesta $40,000 ARS + seña 50%.

P: ¿Trabajan con obra social?
R: Trabajamos con [lista de obras sociales].
```

#### `kb-tables-csv-template.csv`

Template CSV con columnas correctas para el rubro del cliente:

**Inmobiliaria**:
```csv
id,sector,precio_usd,dormitorios,banos,m2,estado,link
PROP001,La Florida,250000,3,2,150,disponible,https://...
```

**Clínica dental**:
```csv
tratamiento,precio_ars,duracion_min,categoria,info_adicional
limpieza,15000,30,general,"Sin necesidad de turno previo"
```

#### `kb-web-crawler-config.md`

Lista de URLs + modo de rastreo + frecuencia de actualización (cuando aplique).

#### `kb-docs-checklist.md`

Lista de PDFs/DOCXs que el cliente debe preparar con la estructura H1-H4 correcta. Incluye template de cómo organizar el documento.

### Paso 4 — Custom Bot Responses (FAQs) para datos críticos

Identificar qué consultas requieren respuesta exacta sin variación creativa del LLM:
- Precios fijos
- Términos legales
- Datos de contacto exactos
- Promociones con redacción aprobada

Generar pares Q&A en formato `kb-custom-responses.md` para cargar manualmente.

### Paso 5 — AI Response Info — instrucciones de auditoría

Documentar al cliente cómo usar el panel **AI Response Info** post-launch:
- Cada respuesta del bot muestra hasta 3 chunks que la sustentaron
- Si la respuesta está mal, abrir el panel, identificar el chunk, editar desde Quick-edit
- Usar Thumbs Down para que se genere FAQ entry automática para corrección

### Paso 6 — Pre-launch checklist

Generar `kb-prelaunch-checklist.md`:
- [ ] CSV validado con UTF-8 (sin BOM)
- [ ] CSV sin nulos / fórmulas / celdas combinadas
- [ ] Google Docs configurados como "Anyone with link"
- [ ] PDFs / DOCXs con estructura H1-H4
- [ ] FAQs manuales redactadas
- [ ] Esperar barra "Active" antes de testear bot
- [ ] Smoke test post-carga (5 preguntas reales del cliente)

## Outputs

```
<proyecto-cliente>/SETUP proceso comercial/05-knowledge-base/
├── README.md                     mapa del paquete + asignación KBs ↔ bots
├── kb-faqs-manuales.md           Q&A para carga manual
├── kb-custom-responses.md        respuestas críticas (precios, legales)
├── kb-tables-csv-template.csv    template para inventario/catálogo
├── kb-web-crawler-config.md      URLs + modos
├── kb-docs-checklist.md          docs que debe preparar el cliente
└── kb-prelaunch-checklist.md     validación antes de go-live
```

## Referencias al knowledge base

- `guias-tecnicas/07-knowledge-base-arquitectura-completa.md` — la fuente más completa
- `docs-oficiales/04-knowledge-base-overview.md` — overview oficial (delgado)
- `guias-tecnicas/05-reporte-maestro-ecosistema-ghl.md` sección 1 — fundamentos KB

### Memorias del usuario aplicables

- `feedback_ghl_kb_api_unavailable.md` — sin API CRUD, todo manual
- `feedback_idioma_espanol_clientes_latam.md` — FAQs en español
- `feedback_visual_default.md` — Mermaid si hay flujos de KBs entre bots

## Validación

- Cada CSV debe pasar el smoke test de higiene (UTF-8, sin nulos clave, sin fórmulas)
- FAQs deben cubrir las 10 preguntas más frecuentes del cliente (memoria del template Reunión 1)
- Asignación KBs ↔ bots debe respetar el límite de 7/bot
- Total KBs cliente <= 15

## Casos de uso conocidos

Ver `ejemplos/` (a llenar):
- `al-odontologia.md` — 1 bot, 1 KB transversal + Tables CSV servicios
- `propiedades-ecuador.md` — 4 bots, 5 KBs (1 transversal + 1 inventario + 3 especializadas)
