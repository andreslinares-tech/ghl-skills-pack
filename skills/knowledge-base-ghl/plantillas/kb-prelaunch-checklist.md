# Plantilla — Pre-launch checklist KB

> Validación antes de go-live del bot con su KB cargada.

## CSV / Tables

- [ ] Archivo en `.csv` con codificación **UTF-8** (sin BOM)
- [ ] **Primera fila = encabezados**
- [ ] **Sin valores nulos** en campos clave
- [ ] **Sin fórmulas ocultas** (Excel a veces las deja)
- [ ] **Sin celdas combinadas**
- [ ] **Sin caracteres especiales** no compatibles
- [ ] Máximo **50,000 filas**, 500 columnas
- [ ] Identificar las **20 columnas más relevantes** (las únicas indexables)

## Documentos PDF / DOC / DOCX / PPT / PPTX / TXT

- [ ] Estructura **H1-H4** clara para chunking
- [ ] **Imágenes con captions textuales** (las imágenes en sí se ignoran)
- [ ] Sin contenido en celdas-imagen (la doc no las parsea)
- [ ] Tamaño razonable (no PDFs de 500 páginas — fragmentar)

## Google Docs

- [ ] **Acceso público "Anyone with the link"** (causa más común de "no entrenó nada")
- [ ] Estructura H1-H4 clara
- [ ] Link compartible probado en incógnito

## Web Crawler

- [ ] URLs **públicas** (no requieren login)
- [ ] **Sitemap.xml** accesible
- [ ] Sin redirects rotos
- [ ] Texto accesible sin JS pesado
- [ ] `robots.txt` no bloquea
- [ ] Modo de profundidad correcto (URL Exacta / Path / Dominio)
- [ ] Total < 4,000 URLs

## FAQs manuales (Custom Bot Responses)

- [ ] Cubre las **10 preguntas más frecuentes** (memoria template Reunión 1)
- [ ] Precios fijos cargados
- [ ] Términos legales cargados
- [ ] Datos de contacto exactos
- [ ] Cláusulas de bot (qué NO promete)

## Asignación KBs ↔ bots

- [ ] Total KBs cliente ≤ **15** (límite location)
- [ ] Cada bot ≤ **7 KBs** asignadas
- [ ] KB transversal compartida identificada (horarios, oficinas, FAQs generales)
- [ ] KBs especializadas por bot identificadas

## Post-carga

- [ ] **Esperar 60s** después de cada Add Source antes de testear
- [ ] **Verificar status "Active"** en la barra de progreso de cada source
- [ ] **Smoke test**: 5 preguntas reales del cliente al bot
- [ ] **AI Response Info panel** visible en el chat — confirmar que devuelve los chunks correctos
- [ ] **Thumbs Up/Down** habilitado para feedback loop

## Operativo post-launch

- [ ] Cliente tiene acceso a **AI Response Info panel** (sabe cómo abrirlo)
- [ ] Cliente sabe usar **Thumbs Down** para flagear respuestas incorrectas
- [ ] Cliente sabe usar **Quick-edit** para corregir desde la conversación
- [ ] Plan de revisión semanal de las primeras 2-3 semanas para depurar
