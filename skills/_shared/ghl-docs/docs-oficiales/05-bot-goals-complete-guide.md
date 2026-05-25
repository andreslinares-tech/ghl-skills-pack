# Bot Goals Feature — Complete Guide (doc oficial GHL)

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000004095-bot-goals-feature-complete-guide
> **Last updated (oficial):** 7 Jan 2025
> **Fetched:** 2026-05-08

## Qué es Bot Goals

> *"Bot Goals represents a comprehensive update to the existing **Configure Intent** feature in Conversation AI's newer version."*

Es la evolución de la arquitectura de prompts. Reemplaza el sistema **single-bot** anterior por uno **multi-bot** donde se pueden tener bots especializados (ej. uno para General Q&A, otro para Appointment Booking).

## Secciones configurables en Bot Goals

| Sección | Estado |
|---|---|
| **Prompt Section** | ✅ disponible — agregar/actualizar prompts según los goals del bot |
| **Appointment Booking** | ✅ disponible — incluye sub-feature **Transfer Employee Post Appointment Booking** (transfiere conversación a otro bot después de completar el booking) |
| **Trigger a Workflow** | 🔜 Coming soon |
| **Update Contact Info (Add Contact Info)** | 🔜 Coming soon (al momento del artículo — actualmente ya está disponible, ver `06-bot-actions-add-contact-info.md`) |

> ⚠️ Esta doc oficial está fechada en enero 2025. El artículo de **Add Contact Info** está fechado marzo 2026 (más reciente) y ya muestra esa action implementada. La doc de Bot Goals no se actualizó.

## Configuración paso a paso

### Step 1 — Acceder

- Crear nuevo bot o editar existente
- Asignar nombre antes de continuar

### Step 2 — Navegar la interfaz

3 tabs:
- **Bot Settings** — sin cambios desde la versión anterior
- **Bot Training** — sin cambios
- **Bot Goals** — feature nueva con sub-features

### Step 3 — Customizar en Bot Goals tab

- Abrir la sección **Prompt**
- Agregar/actualizar prompts según los goals
- Crear bots separados para goals distintos

### Step 4 — Finalizar

- Click **Save**
- El bot va live con los settings configurados

## Notable change

El feature **Bot Trial** anterior se integró bajo el nombre **Test Your Bot** dentro de Bot Goals — unifica el testing.

## Best practices (según la doc)

- **Crear bots separados** para cada goal distinto en lugar de combinar múltiples propósitos en un solo bot
- Usar **Transfer Employee Post Appointment Booking** para mantener continuidad después de booking
- Actualizar prompts apropiadamente para cada función especializada

---

## Notas para skills (no parte de la doc)

- **Coincide con tu arquitectura** (Propiedades Ecuador): orquestador + 3 especialistas — exactamente el patrón "create separate bots for each distinct goal" que recomienda la doc.
- **Memoria `feedback_versionar_prompts_bots.md`**: al modificar prompt, crear `<bot>-vN+1.md` y archivar el anterior. La skill `bot-pro` ya implementa esto.
- **Limitación temporal**: "Trigger a Workflow" desde Bot Goals decía "Coming soon" en enero 2025. Hay que verificar si ya está disponible en 2026 (probablemente sí, dado tu uso de Trigger Workflow Bot Actions en Propiedades Ecuador).
- **Test Your Bot integrado** — relevante para tu skill `TEST-BOT-GHL` que corre tests E2E en Live Chat. El "Test Your Bot" interno de GHL es complementario (test rápido manual), no reemplaza tu runner Playwright.
- **Doc delgada** — esta doc es bastante alto-nivel. El detalle real de los prompts (Tone, Personality, Intent, Business Context, Conditions) está mejor documentado en el artículo del **Flow Builder** (`03-conversation-ai-flow-builder.md`) que sí lista todos los campos.
