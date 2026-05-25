# Workflow AI Assistant — doc oficial GHL

> **Source:** https://help.gohighlevel.com/support/solutions/articles/155000003970-workflow-ai-assistant
> **Last updated (oficial):** 3 Feb 2026
> **Fetched:** 2026-05-08

## Qué hace

Workflow AI es una **guía inteligente** dentro del workflow builder que ayuda a:

- **Crear workflows desde cero** — *"If you are new to workflows, you can just mention what you want to achieve"*
- **Analizar workflows existentes** — overview detallado
- **Optimizar procesos** — escanea workflows para detectar mejoras
- **Soporte educativo** — ayuda a entender procesos para nuevos miembros del equipo
- **Guía de configuración** — asiste con triggers y actions
- **Knowledge base interno** — responde preguntas sobre workflows, actions y triggers

## Cómo se accede

Ícono de Workflow AI en la **esquina inferior izquierda** del workflow builder.

## 3 modos de interacción

1. **Click "Describe this Workflow"** — analiza la estructura completa del workflow actual
2. **Click "Assist with Building"** — recibe sugerencias de optimización
3. **Standard Chat** — escribir preguntas directamente en el text box

## Construir un workflow con AI — pasos

| Paso | Acción |
|---|---|
| 1 | Escribir el use case en el chat |
| 2 | Revisar las sugerencias del assistant |
| 3 | Seleccionar dónde agregar triggers/actions con el botón **+** |
| 4 | Configurar settings en el sidebar (AI guía) |
| 5 | Revisar follow-up questions sugeridas para construir los siguientes pasos |
| 6 | (Opcional) Calificar respuestas con los feedback controls |

## Features adicionales

- **Clear Chat** — botón en top-right para arrancar de cero
- **Export Chat** — descarga el chat actual (solo sesión actual, no histórico)

## Best practices (según la doc)

- **Be specific** — *"Just mention what you want to achieve"*
- **Ask follow-ups** — usar las preguntas sugeridas para refinar
- **Provide context** — compartir end goals para que la AI configure mejor
- **Request explanations** — pedir que descomponga secciones complejas

> *La doc no entra en detalle de prompt engineering. Esto lo cubre tu curso (módulo workflows + módulo bots).*

## Limitations

- **Fair Usage Policy** — *"If you reach the daily limit, access resets in 24 hours."*
- **Credit System** — Workflow AI ya **no usa AI credits** para SMS/email generation
- **Export limitations** — solo captura la conversación actual
- **Availability** — requiere permisos de workflow access

## Examples mostrados en la doc

- Explicar definiciones de triggers
- Configurar wait steps disparados por email opens
- Agregar SMS reminder actions
- Update appointment status actions
- Tagging contacts según activity

---

## Notas para skills (no parte de la doc)

- **Patrón doble entrega de Andrés** (memoria `feedback_workflow_ai_builder_ghl.md`): la skill `workflows-ghl` debe entregar siempre **(1) instrucciones manuales UI + (2) prompt para Workflow AI Builder**. El bloque (2) es el que pega en este AI Assistant.
- **Formato del prompt para AI Builder** (memoria mismo feedback): bloque corrido 150-400 palabras, variables GHL nativas (`{{contact.first_name}}`, etc.), orden obligatorio de 10 pasos.
- **Limitación de fair usage** — relevante: si Andrés ejecuta 23 prompts seguidos para los 23 WFs de Propiedades Ecuador, puede pegar el límite diario. La skill debe sugerirle batches.
