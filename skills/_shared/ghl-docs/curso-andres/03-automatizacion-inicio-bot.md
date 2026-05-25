# Módulo 03 — Automatización de inicio del bot

> Transcripción del curso. Cómo Andrés arma el primer flujo que dispara el bot cuando entra un lead nuevo por WhatsApp.

## Recap del orden

```
✅ Pipeline (módulo 01)
✅ Custom Fields (módulo 02)
→  Automatizaciones (este módulo + 04)
→  Bot
```

Cada etapa del pipeline tiene **automatizaciones asociadas**. Y cada bot tiene workflows asociados que se van disparando como acciones.

> *"La automatización 1, la 2, etcétera. Entonces, lo que vamos a hacer ahora es construirlas."*

## Qué es una automatización

A través de algo (ej. una persona que escribe al WhatsApp) se dispara una acción:
- Enviar correo
- Enviar WhatsApp
- Avisar a un asesor / closer / vendedor
- Asignar lead

> *"Todo esto son automatizaciones."*

---

## Pre-requisito: crear el bot vacío

Antes de armar el flujo de inicio, hay que **crear el bot** para poder vincularlo en la automatización.

`Conversation AI → Crear bot → Bot basado en prompts → Continuar`

Nombre: ej. `Bot Atena`.

> Por ahora se crea vacío. La configuración real se hace en el módulo 06.

---

## Estructura del flujo "Lead nuevo entrante"

### 1. Crear flujo de trabajo

`Automatizaciones → Crear flujo de trabajo → Comenzar de cero`

> *"Este siempre va a tener la misma estructura."*

### 2. Trigger — Customer Replied

| Campo | Valor |
|---|---|
| Trigger | **Customer Replied** (Cliente respondió) |
| Filtro | **Reply Channel** |
| Canal | **WhatsApp** (si API oficial) o **SMS** (si no oficial / Uplevel / WhatsApp.mx) |

> *"En caso de que usen API oficial WhatsApp, en caso de que usen WhatsApp no oficial como Uplevel, WhatsApp.mx, usan SMS."*

### 3. Action — Send Welcome

`Send WhatsApp` (o `Send SMS` si no oficial). Mensaje de bienvenida.

### 4. Wait — Contact Replied to Welcome

| Campo | Valor |
|---|---|
| Espera | **Contact replied to welcome** |
| Timeout | **2 horas** (configurable) |

### 5. Branching — sí responde / no responde

#### Si responde dentro de 2h
- **Activar Bot Atena** (Trigger Bot action)

#### Si NO responde dentro de 2h
- **Add Tag**: `no_responde`
- **Update Opportunity** → Pipeline de ventas → etapa `Lead no responde`

> *"Cuando la persona no responda, va a ir a Lead no responde."*

### 6. Crear la etapa "Lead no responde" en el pipeline

> *"Acá en las etapas, yo voy a crear una adicional. Estos son truquitos. Lead no responde."*

Esto es un **truco operativo**: agregar una etapa específica al pipeline para los leads que no contestaron la bienvenida, así el cliente puede recontactarlos manualmente.

---

## Diagrama del flujo

```
Customer Replied (WhatsApp/SMS)
    ↓
Send Welcome Message
    ↓
Wait: Contact replied to Welcome (timeout 2h)
    ├─ SÍ respondió → Trigger Bot Atena
    └─ NO respondió → Add Tag "no_responde"
                    → Move to "Lead no responde" stage
```

---

## WhatsApp API oficial vs no oficial

| Tipo | Diferencia | Action a usar |
|---|---|---|
| **WhatsApp API oficial** (Meta) | Plantillas pre-aprobadas obligatorias para iniciar conversación | Send WhatsApp + plantilla |
| **WhatsApp no oficial** (Uplevel, WhatsApp.mx) | Conexión directa al WhatsApp Web | Send SMS (alias técnico) |

> *"Lo único que va a cambiar es que en vez de usar SMS vamos a usar WhatsApp."*

### Cómo crear plantillas WhatsApp API

`Configuración → WhatsApp → Plantillas`

| Campo | Valor |
|---|---|
| Nombre | identifier de la plantilla |
| Categoría | **Marketing** o **Utility** (Utility = más barata) |
| Idioma | Spanish |
| Encabezado | (Andrés siempre lo quita) |
| Cuerpo | Texto con variables `{{contact.first_name}}` |
| Variable name | `contact name` (o el nombre del campo) |

Una vez creada, la plantilla aparece en el dropdown del action **Send WhatsApp**.

> *"En caso de no tenerlo conectado, el cliente no pudo eso, siempre sigan avanzando y después de última vienen, ponen WhatsApp con las plantillas creadas y las van reemplazando."*

---

## Notas para skills

- **Skill `workflows-ghl`** debe generar este "flujo de inicio" siempre como primer workflow del cliente. Es el patrón base.
- **Memoria `feedback_whatsapp_api_oficial.md`** ✅ confirmada: preguntar al iniciar todo proyecto GHL si usa WhatsApp API oficial. Si sí, generar bloque "Plantilla WhatsApp API" después del prompt de cada WF saliente.
- **Memoria `feedback_workflow_ai_builder_ghl.md`** — este flujo simple puede armarse manual o vía AI Builder con prompt corrido. Para el cliente final, doble entrega.
- **Patrón "etapa de no respuesta"** — agregar al pipeline una etapa visible para tracking de leads que no contestan. La skill `pipeline-ghl` debe sugerir esta etapa por default si el cliente no la mencionó en discovery.
- **Tag operativo `no_responde`** — naming convention sugerida. La skill debe usarla consistente para que después se pueda filtrar en reportes.
- **Cross-ref doc oficial**: este flujo es un workflow estándar (no AI Builder), no se cubre en `02-workflow-ai-assistant.md`. Falta URL del folder de Workflows generales.
