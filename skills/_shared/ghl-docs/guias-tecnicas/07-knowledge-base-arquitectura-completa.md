# Guía Técnica — Knowledge Base: Arquitectura Completa

> **Tipo**: Guía sintética — la cobertura más profunda de KB hasta ahora.
> **Cobertura**: RAG + chunking, 4 fuentes de datos, Tables (CSV), Re-Ranking engine, AI Response Info panel, FAQs + feedback loop.
> **Procesado**: 2026-05-08

---

## 1. KB como motor RAG (no keyword matching)

> El módulo Knowledge Base **no es un repositorio de archivos**. Es el **fundamento cognitivo** ("cerebro") del bot que permite **Retrieval-Augmented Generation (RAG)**.

### Diferencia clave

| Sistema antiguo | Sistema KB con RAG |
|---|---|
| Keyword matching | Vector Embeddings + búsqueda semántica |
| Respuestas estáticas | Comprende intención semántica + contexto de negocio |
| Alta fricción operativa | Reducida drásticamente |

### Cómo procesa la información

> El motor semántico procesa info en **fragmentos lógicos (chunks)** usando jerarquía de encabezados **H1-H4**.
>
> Esta granularidad permite que ante una consulta específica, la IA recupere el **pasaje exacto** de la fuente, eliminando ruido.

### Implicación operativa

> Documentos que cargás (PDF, DOC, DOCX) **DEBEN** tener estructura H1-H4 clara. Sin headers → mala segmentación → respuestas imprecisas.

---

## 2. 4 fuentes de datos admitidas

### Fuente 1 — Web Crawler

| Atributo | Valor |
|---|---|
| **Límite** | 4,000 URLs por Knowledge Base |
| **Profundidad URL Exacta** | solo la página dada |
| **Profundidad Path** | todas las URLs bajo subdirectorio (ej. `/servicios/`) |
| **Profundidad Dominio Completo** | todas las páginas bajo el dominio raíz |

#### Quirk técnico del Web Crawler

> Si ingresás URL con path (ej. `empresa.com/promo`), el crawler identifica el **dominio raíz** (`empresa.com`) y rastrea **TODAS las URLs asociadas a esa raíz**, no solo el path.

**Implicación**: si solo querés rastrear `/promo/`, usar modo **Path** explícito, no URL exacta con path.

### Fuente 2 — Documentos y Archivos

| Formato | Soportado |
|---|---|
| PDF | ✅ |
| DOC / DOCX | ✅ |
| **PPT / PPTX** | ✅ ⭐ NUEVO (no estaba en otras guías) |
| TXT | ✅ |
| Imágenes / gráficos | ❌ ignorados |

**Procesamiento**: extracción de texto puro (OCR-lite). Ideal para manuales y políticas internas.

### Fuente 3 — Texto Enriquecido (RichText)

Bloques de info creados directamente en el editor de la plataforma. Soporta:
- Negritas
- Listas
- Encabezados (importantes para chunking)

> **Uso ideal**: información volátil que requiere updates rápidos sin depender de archivos externos. Ej. cambios de precios, horarios estacionales.

### Fuente 4 — Google Docs

> **Requisito mandatorio**: el documento debe configurarse con acceso general **"Público"** o **"Cualquiera con el enlace"**.

> Sin esa configuración, el crawler de HighLevel no puede acceder. Causa común de "no entrenó nada" cuando el cliente carga un Google Doc.

---

## 3. Tables (CSV) — fuente NO cubierta antes

> Feature crítica para inventarios, precios dinámicos, bases de datos de clientes.

### Especificaciones técnicas

| Parámetro | Límite |
|---|---|
| **Formato archivo** | solo `.csv` (codificación UTF-8 recomendada) |
| **Filas** | hasta **50,000 por ubicación** |
| **Columnas** | hasta **500 totales**, indexables solo **20** seleccionadas por usuario |
| **Tamaño máximo** | 50 MB por archivo |
| **Estructura** | primera fila = nombres de encabezados |

### Higiene de datos — REQUERIMIENTO CRÍTICO

> El sistema **rechaza** archivos CSV con:
> - Valores nulos en campos clave
> - Fórmulas ocultas
> - Celdas combinadas
> - Caracteres especiales no compatibles

**Limpieza previa = obligatoria** antes de cargar.

### Smart Table Processing

> **Mecanismo único de Tables**: en vez de buscar texto plano, el sistema agrupa registros en **bloques de 5 filas (max 2,000 caracteres)** y almacena metadatos de cada registro.
>
> Permite que el motor semántico identifique la **fila exacta** en la respuesta. Caso de uso ideal: inventarios.

### Casos de uso típicos

- **Inventario de productos** — nombre, precio, stock, categoría
- **Precios dinámicos** — paquetes, descuentos, packages
- **Bases de datos de clientes** — segmentos para consulta
- **Listado de propiedades inmobiliarias** — Propiedades Ecuador con 40 propiedades, ahora se puede cargar como CSV en lugar de PDF
- **Catálogo de tratamientos** — AL Odontología con servicios + precios

---

## 4. Límites de escalabilidad

| Límite | Valor |
|---|---|
| **KBs por Ubicación (Location)** | **15 max** |
| **KBs asignables a 1 bot** | **7 max** |
| **Indexación documentos** | ~60 segundos |
| **Indexación Web Crawl** | varios minutos según volumen |
| **Indexación Tables** | varios minutos según volumen |

> **UI**: monitorear el **Progress Bar** hasta que el estado sea **"Active"**.

---

## 5. Re-Ranking engine — diferencial técnico

> Capa de calidad **entre** la búsqueda vectorial inicial **y** la generación de respuesta final.

### Cómo funciona

```
1. Query del user
2. Búsqueda vectorial → recupera N chunks candidatos
3. RE-RANKING → puntúa cada chunk por "Semantic Closeness" con la query
4. Solo los chunks con TOP score → enviados al LLM
5. LLM genera respuesta con esos chunks como contexto
```

### Por qué importa

> Reduce drásticamente las **alucinaciones** (información inventada) — el bot se mantiene estrictamente dentro del contexto de los datos del cliente.

---

## 6. Bot deployment con KB

Orden de despliegue:

| Paso | Acción |
|---|---|
| 1 | Crear KB en menú **AI Agents** |
| 2 | Cargar fuentes con botón **Add Source** |
| 3 | En **Conversation AI → Bot Training**, asociar las KBs al agent |
| 4 | Configurar Bot Status |

### Bot Status — recap

| Status | Comportamiento |
|---|---|
| **Off** | inactivo |
| **Suggestive** | bot genera draft en composer; humano revisa y edita antes de enviar |
| **Auto-Pilot** | respuesta automatizada total sin intervención |

> Cross-ref `curso-andres/06-configuracion-bot-ia.md` — Andrés default: **Auto-Pilot** para producción.

---

## 7. Entrenamiento continuo + auditoría

### 2 mecanismos de perfeccionamiento

#### Custom Bot Responses (FAQs)

> Pairs Q&A manuales para consultas **críticas** donde no se permite variación creativa del LLM.

**Casos típicos**:
- **Precios fijos** ("¿cuánto cuesta la consulta?" → respuesta exacta)
- **Términos legales** (no se puede improvisar)
- **Datos de contacto** (dirección, teléfono)
- **Promociones específicas** con redacción aprobada por marketing

#### Feedback Loop con Thumbs Up/Down

> En simulador o conversaciones reales:
> - **Thumbs Up** — feedback positivo
> - **Thumbs Down** — genera **automáticamente** una nueva entrada de FAQ en la sección de entrenamiento para corregir

> Esto valida tu memoria sobre KB sin API: aunque la KB no se gestiona vía API, el **feedback loop interno** sí permite entrenamiento continuo desde la UI.

### Panel "AI Response Info" — auditoría profesional

Cada respuesta del bot incluye panel detallado:

| Información | Detalle |
|---|---|
| **Knowledge Chunks** | hasta **3 chunks** específicos que sustentaron la respuesta |
| **Fuente** | nombre del archivo o URL |
| **Timestamp** | marca de tiempo |
| **Quick-edit** | corregir fuente o FAQ directo desde la ventana de conversación |

> **Uso operativo**: cuando el cliente reporte que el bot dio una respuesta incorrecta, abrir el panel, ver qué chunk se usó, corregirlo desde Quick-edit, y la próxima conversación ya usa el chunk corregido.

---

## Notas para skills

### Hallazgos NUEVOS críticos

#### Skill `knowledge-base-ghl` (Sprint 2)

1. **Tables/CSV como fuente** — agregar al output como **opción explícita** cuando el cliente tiene:
   - Inventario / catálogo (Propiedades Ecuador, AL Odontología servicios)
   - Listas de precios
   - Datos estructurados que cambian frecuentemente
   
   Generar también un **template CSV con las columnas correctas** + reglas de higiene (no nulos, no fórmulas, no celdas combinadas, UTF-8).

2. **PPT/PPTX soportado** — agregar al listado de formatos. Útil para clientes que tienen presentaciones de servicios/productos.

3. **Re-Ranking explica las alucinaciones** — la skill puede educar al cliente: "si el bot te dio una respuesta rara, el panel AI Response Info te muestra qué chunk usó. Editá ese chunk, no es alucinación pura, es chunk mal redactado."

4. **AI Response Info panel** — la skill debe documentar este panel como herramienta principal de auditoría/QA. El cliente lo va a necesitar en producción.

5. **Quirk Web Crawler** — si el cliente quiere rastrear solo `/promo/` y no todo el dominio, advertir explícitamente que use modo **Path**, no URL exacta.

6. **Custom Bot Responses (FAQs) para precio** — patrón obligatorio en skill `knowledge-base-ghl`: identificar precios + términos legales del cliente + cargar como FAQs manuales **además** de los docs.

#### Skill `bot-pro` (existente)

7. **Estructura H1-H4 en docs del bot** — al generar la **Base de Conocimiento** (entregable 2 de bot-pro), usar headers H1/H2/H3 explícitos para mejor chunking. Validado con esta guía.

8. **Recomendar uso del Feedback Loop** — la skill debe instruir al cliente sobre **Thumbs Down** como herramienta de mejora continua post-launch.

#### Skill `comercial-ghl` (Sprint 3)

9. **Inventarios → Tables CSV** — para clientes con datos estructurados (real estate, ecommerce, clínicas con catálogo de tratamientos), sugerir Tables como primera fuente de KB en lugar de PDF.

10. **Pre-launch checklist KB**:
    - Validar formato CSV antes de cargar (limpieza)
    - Validar Google Docs como "Anyone with link"
    - Validar estructura H1-H4 en PDFs/DOCXs
    - Esperar barra de progreso "Active" antes de testear bot

### Validación de memorias

| Memoria | Validación |
|---|---|
| `feedback_ghl_kb_api_unavailable.md` | ✅ confirmada — sin API CRUD pública. Pero el **Feedback Loop interno** + **Quick-edit del AI Response Info** son mecanismos de gestión continua que hay que conocer y usar |

### Cross-references

- `01-conversation-ai-completa.md` — Web Crawler con 4,000 URLs
- `04-manual-maestro-workflows-gpt5.md` — Knowledge Base recap
- `05-reporte-maestro-ecosistema-ghl.md` — KB con max 15/location, 60s indexación
- `06-developer-marketplace-api-v2.md` — Clarifying Agent del AI Builder (relacionado con feedback loop)
- `docs-oficiales/04-knowledge-base-overview.md` — overview oficial (delgado, este archivo lo expande)
- `curso-andres/06-configuracion-bot-ia.md` — Bot Status + configuración del bot

### Casos de uso aplicados

| Cliente | Uso de KB sugerido |
|---|---|
| **Propiedades Ecuador** (40 props) | Tables CSV con columns: id, sector, precio, dormitorios, baños, m², estado, link → 40 filas |
| **AL Odontología** (servicios + precios) | Tables CSV con columns: tratamiento, precio, duración + Custom FAQs de precio fijo |
| **GAM Odontología** (similar AL) | mismo patrón que AL Odontología |
| **Clientes con presentaciones de servicios** | PPT/PPTX como fuente |
