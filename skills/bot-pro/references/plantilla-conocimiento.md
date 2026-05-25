# Plantilla — Base de Conocimiento (Output 2)

Este es lo que el bot "sabe" sobre la empresa del cliente. Va cargado como knowledge en el sistema y el bot lo consulta para responder preguntas sin derivar al humano.

## Estructura obligatoria

```markdown
# Base de Conocimiento del Bot — [NOMBRE DEL CLIENTE]

**Última actualización:** [YYYY-MM-DD]
**Responsable de mantener actualizada:** [nombre — según H.7 de la Ficha]

## 1. Información del negocio

[Párrafo corto con datos fijos del negocio. Lo que el bot tiene que poder responder sin dudar.]

- **Nombre:** [Nombre oficial]
- **Rubro:** [Rubro específico]
- **Ubicación / zona de cobertura:** [Detalle]
- **Horarios de atención humana:** [Días y horarios]
- **Sitio web:** [URL]
- **Redes:** [IG / FB / LinkedIn — las que apliquen]

## 2. Productos / Servicios

[Lista o tabla de lo que vende el cliente. Cada ítem con info suficiente para que el bot pueda explicarlo sin inventar.]

### 2.1 [Producto/Servicio Principal]

- **Qué es:** [descripción corta]
- **Para quién:** [tipo de cliente]
- **Diferenciales:** [qué lo hace único — según A.5 de la Ficha]
- **Info que SÍ puede compartir el bot:** [qué datos puede dar]
- **Info que NO debe compartir:** [datos sensibles o que requieren calificación previa]

### 2.2 [Producto/Servicio Secundario]

[Misma estructura]

## 3. Preguntas Frecuentes (FAQ)

**⚠️ Idealmente extraídas de las conversaciones reales del cliente (H.8).** Son las preguntas que los leads hacen siempre. Formato: pregunta + respuesta aprobada del bot.

### FAQ 1 — [Pregunta frecuente 1]
**Respuesta del bot:**
> [Texto literal que el bot debe responder, en el tono definido]

### FAQ 2 — [Pregunta frecuente 2]
**Respuesta del bot:**
> [Texto literal]

[... mínimo 10 FAQ, ideal 15]

## 4. Información que cambia seguido (NO va en el prompt)

[Según 🤖.3.3 — datos volátiles que el bot NO debe intentar responder directamente.]

El bot debe decir "Eso lo confirma un asesor, te conecto ahora mismo" (o similar) cuando le pregunten sobre:

- [Ej: precios específicos por unidad]
- [Ej: disponibilidad actual de turnos]
- [Ej: stock de un producto]
- [Ej: promociones vigentes mes a mes]

## 5. Temas prohibidos — NO responder aunque lo pregunten

[Según 🤖.3.2 — temas que el bot NO debe tocar bajo ninguna circunstancia.]

El bot debe desviar o derivar a humano cuando le pregunten sobre:

- [Ej: comparación con competencia]
- [Ej: opiniones sobre casos médicos / legales / financieros concretos]
- [Ej: información sobre otros clientes]
- [Ej: temas regulados del rubro]

## 6. Documentos / URLs a cargar como knowledge externo

[Lista de archivos o páginas que se cargan en el sistema como fuentes de knowledge para el bot. El bot puede consultarlos directamente.]

| Tipo | Nombre / URL | Contiene |
|---|---|---|
| PDF | [nombre del archivo] | [catálogo / brochure / ficha técnica] |
| URL | [url] | [página específica del sitio] |
| PDF | [nombre] | [lista de precios si aplica cargarla] |

**Notas sobre carga:**
- Los documentos deben estar actualizados antes de cargarse
- Si el cliente no tiene X documento, marcarlo como `⚠️ PENDIENTE de entregar por el cliente`

## 7. Índice de temas por intención

[Tabla que ayuda al implementador a ver qué parte del conocimiento se activa según qué tipo de consulta.]

| Intención del lead | Fuente de respuesta |
|---|---|
| "¿Qué es [producto]?" | Sección 2 |
| "¿Cuánto sale?" | Sección 4 (deriva a humano) |
| "¿Dónde están?" | Sección 1 |
| "¿Atienden los domingos?" | Sección 1 (horarios) |
| "¿Puedo [X]?" | FAQ (sección 3) |
| [...] | [...] |
```

## Reglas de llenado

**Las FAQ son oro — no inventar.** Las 10-15 preguntas frecuentes salen de:
1. Las conversaciones reales del cliente (H.8) — prioridad #1
2. Lo que el cliente dijo en 🤖.3.1
3. Conocimiento del rubro si falta lo anterior (marcar como `[sugerida — validar con cliente]`)

**Respuestas FAQ en el tono del bot.** No respuestas genéricas. Usar el estilo definido en el Campo 1 de los prompts (output 1). Si el bot vosea, las FAQ vosean. Si es formal, las FAQ son formales.

**Sección 4 (info volátil) es crítica.** Este es el error clásico: meter precios o disponibilidad en el prompt. El prompt queda desactualizado en 1 mes y el bot empieza a dar info errónea. Mejor sacar eso del prompt y que el bot derive.

**Sección 5 (temas prohibidos) no se negocia por rubro.**
- Clínicas estéticas: NUNCA dar diagnósticos, NUNCA recomendar tratamiento específico
- Legal: NUNCA dar asesoramiento jurídico
- Salud: NUNCA sugerir medicamentos o dosis
- Financiero: NUNCA recomendar inversiones
- Inmobiliario: NUNCA dar precio final sin calificación

Estos van acá por escrito, aunque el cliente no los haya pedido explícitamente.

**Documentos cargados: solo los que realmente usa el bot.** No cargar brochures de 40 páginas "por las dudas". Cargar documentos específicos que respondan preguntas típicas: catálogo, lista de servicios, preguntas institucionales, ubicación y horarios. El exceso de knowledge confunde al bot.

**Tamaño esperado de la base de conocimiento:**
- 10-15 FAQ
- 3-6 productos/servicios descriptos
- 3-6 ítems de info volátil declarados
- 3-6 temas prohibidos
- 2-5 documentos cargados como fuente

Más que eso probablemente es exceso. Menos que eso es falta de preparación.

## Cómo se usa esta base en el sistema

**Importante para el implementador:** en GHL/Sharp, la base de conocimiento se carga en dos lugares distintos:

1. **Dentro del prompt del bot (Objetivo)** — solo las FAQ resumidas y la info institucional clave (secciones 1 y 3).
2. **Como documentos de knowledge externo** — los PDFs/URLs de la sección 6 se cargan en el sistema de knowledge del bot, no en el prompt mismo.

La regla general: si la info cambia más de una vez al mes, NO va en el prompt. Va como documento externo o deriva a humano.

## Lo que NO va en este output

- Los 3 prompts del bot → output 1
- Configuración de canales, tags, automatizaciones → output 3
- Pruebas del bot → output 4
- Checklist de implementación → output 5

Este output responde a: **"dame la información que el bot tiene que saber sobre el cliente para responder bien."**
