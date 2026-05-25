# Pipelines — Step-by-step Guide (doc oficial GHL)

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000001985-step-by-step-guide-creating-pipelines
> **Last updated (oficial):** 27 Mar, 2026
> **Fetched:** 2026-05-08

## Intro

> "Pipelines in HighLevel help you organize and automate your sales or service workflows by visually tracking opportunities through defined stages."

---

## Step 1 — Access the Pipelines Section

Navegar a pipelines vía:
- Ir al **Sub-account**
- Click **Opportunities** en el sidebar izquierdo
- Seleccionar **Pipelines** en el menú superior

---

## Step 2 — Create a New Pipeline

En la página de Pipelines:
- Click **Create new pipeline** (esquina superior derecha)
- Ingresar **Pipeline Name** descriptivo
- Click **Save**

> **Note:** "Pipeline names must be unique. You cannot create or update a pipeline using a name that already exists in the same sub-account."

---

## Step 3 — Add and Manage Pipeline Stages

**Para agregar etapas**:
- Ingresar **Stage Name**
- Click **Add stage** para crear etapas adicionales
- Repetir según necesidad

**Para gestionar etapas**:
- Reordenar usando las **flechas arriba/abajo**
- Controlar visibilidad en reportes con los **íconos de funnel y pie chart**
- Eliminar usando el **ícono de tacho**

> **Important:** "Won and Lost stages are created automatically and do not need to be added manually."

---

## Step 4 — Customize Stage Colors

- Abrir el pipeline
- Ir a la pestaña **Stages**
- Seleccionar color para cada etapa

**Opciones de display del color**:
- Default (sin color)
- Punto coloreado
- Background tinted

Los colores aparecen en vistas Kanban/List, en cards de oportunidades, y en contact details view.

---

## Step 5 — Delete a Pipeline Stage

- Abrir el pipeline a editar
- Click en el ícono de eliminar al lado de la etapa
- Seleccionar etapa de destino para las oportunidades existentes
- Confirmar

> "All opportunities from the deleted stage are automatically moved to the selected stage."

---

## Step 6 — Configure Pipeline Dashboard Visibility

Controlar cómo aparece el pipeline en:
- Funnel charts
- Pie charts

Configurar visibilidad por etapa con los íconos al lado de cada stage.

---

## FAQs

| Pregunta | Respuesta |
|---|---|
| ¿Hay que crear las etapas Won y Lost manualmente? | No, se agregan automáticamente. |
| ¿Qué pasa con las oportunidades si elimino una etapa? | Podés moverlas todas a otra etapa durante el delete — sin pérdida de data. |
| ¿Se puede renombrar un pipeline después? | Sí, si el nombre es único en el sub-account. |
| ¿La nueva UI cambia funcionalidad? | No — "Core functionality remains the same." Solo mejoras de UI y safer stage management. |

---

## Related Articles (referenciados al final)

- Understanding Pipelines
- Creating an Opportunity
- How to Manage Pipeline Permissions
- How to Customize Pipeline Stage Colors in Opportunities
- How to Duplicate & Copy Pipelines to Sub-Account(s)

---

## Notas para skills (no parte de la doc)

- **Naming oficial GHL**: `Pipeline`, `Stage`, `Opportunity`, `Sub-account`. La skill `pipeline-ghl` debe usar estos términos en inglés (consistente con tu memoria `feedback_idioma_espanol_clientes_latam.md` que mantiene términos técnicos GHL en inglés).
- **Won y Lost automáticos**: cuando la skill `pipeline-ghl` arme el pipeline, NO debe listar "Ganado" / "Perdido" como etapas a crear — se crean solas. Sí debe documentarlas como etapas finales en el output cliente-facing.
- **Colores de etapa**: 3 opciones (none, dot, background). La skill debe sugerir colores por zona funcional (Zona 1 / Zona 2 / Zona 3 del patrón Propiedades Ecuador).
- **Operación de delete**: cuando se rediseña un pipeline existente, hay que documentar la migración de oportunidades — no se pueden borrar etapas con oportunidades sin reasignarlas.
