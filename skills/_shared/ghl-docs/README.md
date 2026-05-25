# GHL Knowledge Base

Base de conocimiento privada de Andrés sobre Go High Level. Las skills `pipeline-ghl`, `workflows-ghl`, `custom-fields-ghl`, `whatsapp-templates`, `knowledge-base-ghl` y `comercial-ghl` consultan este directorio cuando se ejecutan.

**Path canónico**: `~/.claude/skills/_shared/ghl-docs/`

## Estructura

```
ghl-docs/
├── README.md                   ← este archivo (índice)
├── curso-andres/               transcripción del curso de Andrés (operativo)
├── docs-oficiales/             docs oficiales de GHL (referencia técnica)
└── plantillas/                 fragmentos reutilizables (WSP API/SMS, screenshots)
```

## Cómo poblarlo

### 1. `curso-andres/`

Pegá la **transcripción del curso por módulo**. Un archivo por clase. Naming sugerido (alineado con las carpetas SETUP de Propiedades Ecuador):

| Archivo | Tema |
|---|---|
| `01-pipeline.md` | Cómo construir pipelines, etapas, zonas funcionales |
| `02-custom-fields.md` | Custom fields, tags, agrupación por bot |
| `03-workflows.md` | Workflows: triggers, actions, AI Builder |
| `04-bots-conversation-ai.md` | Bots V2: Goals, Actions, KB, Stop Bot, Transfer |
| `05-knowledge-base.md` | KB del bot: carga manual (no API) |
| `06-whatsapp-api.md` | Plantillas WhatsApp API Meta + SMS no oficial |

**Formato**: pegá la transcripción cruda en `.txt` o `.md`. Yo la proceso a markdown estructurado con índice + secciones cuando arranque cada skill.

### 2. `docs-oficiales/`

Pegame URLs en el chat (no texto plano). Yo los fetcho con WebFetch y los curo a markdown local.

URLs prioritarios para arrancar:
- Workflows → triggers
- Workflows → actions
- Conversation AI V2 (Bot Goals)
- Custom Fields types
- WhatsApp API integration

### 3. `plantillas/`

- `wsp-api-meta-template-blueprint.md` — formato de plantilla Meta (API oficial)
- `wsp-sms-no-oficial.md` — formato SMS para canales no oficiales
- `ghl-ui-screenshots/` — pegá acá screenshots de los modales de GHL (Bot Action, Workflow editor, AI Builder, Custom Field modal). Los referencio desde las skills para que generen instrucciones UI fieles.

## Estado actual

| Sección | Estado |
|---|---|
| `curso-andres/` | 🟡 Carpeta vacía — esperando transcripción |
| `docs-oficiales/` | 🟡 Carpeta vacía — esperando URLs |
| `plantillas/` | 🟡 Carpeta vacía — esperando screenshots y plantillas WSP |

## Quién usa este knowledge

Las skills GHL del Sprint 1-3 leen archivos de acá para fundamentar sus outputs. Ningún archivo de este directorio es generado automáticamente — todos vienen de tu curso, docs oficiales, o screenshots tuyos.

**Privado**: este directorio NO se sincroniza con Patricio. Es parte de tu home. Si en algún momento querés compartirlo con el equipo Olympus, lo movés a `OLYMPUS/olympus-team/ghl-knowledge/`.
