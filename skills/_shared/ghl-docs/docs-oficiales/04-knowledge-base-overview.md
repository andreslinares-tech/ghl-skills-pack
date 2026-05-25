# Knowledge Base Overview — doc oficial GHL

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000007313-knowledge-base-overview
> **Last updated (oficial):** 4 Feb 2026
> **Fetched:** 2026-05-08

## ⚠️ Limitación de esta doc

> El artículo "Overview" oficial es **muy delgado** — se enfoca en la UI refresh, no en conceptos fundacionales. Para detalle técnico hay que ir a los artículos específicos:
> - Web Crawler ([155000006625](https://help.gohighlevel.com/support/solutions/articles/155000006625-knowledge-base-web-crawler))
> - Document & Rich-Text Support ([155000006671](https://help.gohighlevel.com/support/solutions/articles/155000006671-knowledge-base-document-rich-text-support))
> - Retrieval Tester ([155000007758](https://help.gohighlevel.com/support/solutions/articles/155000007758-what-is-the-knowledge-base-retrieval-tester-))

---

## Tipos de fuentes soportadas

Disponibles como tabs dentro de cada KB:

- **Web Crawler** — crawl de URLs
- **FAQ** — preguntas y respuestas manuales
- **Web Search** — search en tiempo real
- **Tables** — datos estructurados
- **Rich Text** — contenido formateado a mano
- **File Upload** — documentos (formatos no especificados acá)

## Cómo acceder

Navigation: `AI Agents → Knowledge Base`

Desde la landing page de Knowledge Base se puede:
- Ver todas las KBs existentes
- Crear nuevas
- Abrir una KB para gestionar sources

Cada source aparece como tab con el "número de items conectados" y acciones para agregar/gestionar.

## Permisos

- **Admins y editors** — acceso de management
- **Viewer-only** — sin acceso a controles

## Lo que la doc NO cubre

- **Chunking / embeddings** — no especifica cómo se procesa la data
- **Limits** — no hay info de tamaño máximo, número de sources, formatos soportados
- **Retrieval mechanics** — no explica cómo se hace el match con queries del bot

---

## Notas para skills (no parte de la doc)

- **Memoria `feedback_ghl_kb_api_unavailable.md`**: GHL **no expone API pública** para KB CRUD. Toda carga es manual via UI. La skill `knowledge-base-ghl` genera **paquete listo para carga manual** (FAQs en formato copy-paste, lista de URLs para Web Crawler, archivos para File Upload).
- **Estrategia de armado de KB para clientes tipo Propiedades Ecuador**:
  - **Web Crawler** — link al portal del cliente (Washi en Propiedades Ecuador)
  - **FAQ** — manual entries con las preguntas que surgieron en discovery
  - **Rich Text** — info no listada (políticas internas, scripts de seguridad)
  - **File Upload** — análisis legal, CMA, brochures
- **Multi-KB pattern**: el bot orquestador y los especialistas pueden tener KBs separadas + una "transversal" compartida (horarios, oficinas, licencias). La skill debe documentar esa separación.
- **Próximo fetch necesario**: Web Crawler (155000006625) y Document Support (155000006671) para detalle operativo. Sprint 2.
