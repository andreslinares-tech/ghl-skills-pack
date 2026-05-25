# GHL Skills Pack

Paquete de **skills para Claude Code** que automatizan el diseño e implementación de sistemas comerciales completos en **Go High Level (GHL / SHARP CRM)**: pipelines, custom fields, workflows, bots de Conversation AI, knowledge bases, plantillas WhatsApp/SMS, propuestas comerciales.

Compilado por **Andrés Linares** ([Inflect](https://inflect.com.ar) / AL Consulting). Material destilado de +30 implementaciones reales.

---

## Qué incluye

### 🎯 Skill orquestadora
- **`comercial-ghl`** — diseña el ciclo completo de un cliente nuevo invocando a las sub-skills en orden (pipeline → CFs → workflows → bot → KB → WhatsApp).

### 🧱 Skills por dominio
| Skill | Qué hace |
|---|---|
| `pipeline-ghl` | Pipeline kanban (etapas, colores, zonas funcionales, descripciones) |
| `custom-fields-ghl` | Custom Fields + Custom Values (TEXT, carpetas por bot, naming canónico) |
| `workflows-ghl` | Workflows con doble entrega (UI manual + prompt AI Builder) |
| `bot-base` | Trabajos puntuales sobre bots Conversation AI V2 |
| `bot-pro` | Ciclo completo del bot con Ficha de Síntesis + Reunión 2 |
| `knowledge-base-ghl` | Paquete completo de KB (Web Crawler + Docs + Tables + FAQs) |
| `whatsapp-templates` | Plantillas WhatsApp Business API (Meta) y mensajes SMS no oficial |
| `reviews-ai-ghl` | Reviews AI Agent listo para pegar en el modal de GHL |
| `propuesta-comercial` | Propuesta cliente-facing en HTML standalone (dual v1/v2 + GitHub Pages) |
| `md-graficos` | Inyecta SVG inline self-contained a archivos `.md` |

### 📚 Knowledge base compartido
`skills/_shared/ghl-docs/` contiene el material que las skills referencian:
- **`curso-andres/`** — metodología operativa (11 archivos numerados, ciclo completo).
- **`docs-oficiales/`** — artículos curados de la doc oficial de GHL.
- **`guias-tecnicas/`** — guías sintéticas (Conversation AI, WhatsApp ecosystem, API V2, KB architecture, etc.).
- **`plantillas/`** — screenshots y ejemplos.

---

## Instalación

### Requisitos
- [Claude Code](https://docs.claude.com/en/docs/claude-code) instalado y autenticado.
- macOS / Linux. En Windows usar WSL.

### Opción A — script automático

```bash
git clone https://github.com/andreslinares-tech/ghl-skills-pack.git
cd ghl-skills-pack
bash install.sh
```

### Opción B — manual

```bash
git clone https://github.com/andreslinares-tech/ghl-skills-pack.git
cd ghl-skills-pack
mkdir -p ~/.claude/skills
cp -R skills/* ~/.claude/skills/
```

### Verificar

Abrí Claude Code en cualquier proyecto y ejecutá:

```
/comercial-ghl
```

Debería disparar la skill orquestadora.

---

## Cómo usar (flujo recomendado para un cliente nuevo)

1. Crear carpeta del cliente: `mkdir mi-cliente && cd mi-cliente`
2. Abrir Claude Code en esa carpeta.
3. Pegar el análisis comercial del cliente en `knowledge/analisis-comercial-completo.md`.
4. Ejecutar `/comercial-ghl <NombreCliente>`. La orquestadora va a:
   - Diseñar el **pipeline** (kanban con zonas bot/humano/cierre).
   - Definir **custom fields** y custom values agrupados por bot.
   - Generar los **workflows** (instrucciones UI + prompt AI Builder).
   - Construir el **bot** de Conversation AI (Bot Goals V2).
   - Armar la **knowledge base** lista para carga manual.
   - Producir las **plantillas WhatsApp/SMS** según API oficial o no oficial.
5. Salida: carpeta `SETUP <cliente>/` con todo listo para implementar en GHL.

Skills individuales también funcionan por separado:
- `/pipeline-ghl`, `/custom-fields-ghl`, `/workflows-ghl`, `/bot-pro`, `/knowledge-base-ghl`, `/whatsapp-templates`, `/reviews-ai-ghl`, `/propuesta-comercial`.

---

## Estructura del repo

```
ghl-skills-pack/
├── README.md            (este archivo)
├── install.sh           (instalador a ~/.claude/skills/)
└── skills/
    ├── comercial-ghl/   (orquestadora)
    ├── pipeline-ghl/
    ├── custom-fields-ghl/
    ├── workflows-ghl/
    ├── bot-base/
    ├── bot-pro/
    ├── knowledge-base-ghl/
    ├── whatsapp-templates/
    ├── reviews-ai-ghl/
    ├── propuesta-comercial/
    ├── md-graficos/
    └── _shared/ghl-docs/  (knowledge base referenciado por las skills)
```

---

## Convenciones que aplican las skills

- **Pipeline visual** → kanban horizontal con cards numeradas (trigger violeta, SLA amarillo, fields celestes).
- **CFs naming** → con espacios (no snake_case) porque asesores los ven en UI; TEXT por default; carpeta dedicada por bot.
- **Workflows** → doble entrega siempre: instrucciones UI manual + prompt corrido para Workflow AI Builder.
- **Bot handoff** → action atómica `Bot Transfer` (no workflow con stop/activate).
- **Emails** → `{{custom_values.correo_de_salida}}`, nunca hardcoded.
- **WhatsApp API vs SMS** → variables posicionales `{{1}}` vs merge tags `{{contact.first_name}}`.
- **Bots** → custom fields TEXT siempre; hablan en primera persona (persona dedicada).
- **HTMLs cliente-facing** → Tailwind CDN + Geist + grain pattern + SVG inline (no Mermaid).
- **Idioma** → español por default (LatAm); términos técnicos GHL en inglés literal.

---

## Licencia y uso

Material propietario de Andrés Linares / AL Consulting / Inflect. Uso permitido para:
- Implementaciones internas del licenciatario.
- Implementaciones del licenciatario a sus propios clientes finales.

No redistribuir el paquete como producto propio. Para licenciamiento corporativo, contacto: andres@inflect.com.ar.

---

## Soporte

- Issues: https://github.com/andreslinares-tech/ghl-skills-pack/issues
- Material complementario (knowledge base extendido): https://github.com/andreslinares-tech/experto-comercial-bot
