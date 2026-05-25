# Módulo 04 — Automatizaciones por etapa del pipeline

> Transcripción del curso. Cómo Andrés conecta cada etapa del pipeline a un workflow específico que dispara mensajes y asigna usuarios.

## Patrón organizativo: carpetas

> *"Generalmente me gusta ponerlo en carpetas. Me gusta separar lo que es proceso comercial de lo que es bot."*

```
📁 Proceso comercial
   - WF: Lead no responde
   - WF: Fecha ofrecida
   - WF: Turno confirmado
   - WF: Seña enviada
   ...
📁 Bot
   - WF: Lead nuevo entrante (módulo 03)
   - WF: Handoff agendar
   - WF: Handoff imagen
   - WF: Transferencia a humano
```

Para mover un workflow a una carpeta: click → mover → seleccionar carpeta destino.

---

## Estructura de un workflow asociado a una etapa

### Trigger — Stage Change in Pipeline

> *"¿Cómo hago para asociar esta etapa con una automatización? Muy simple: cambio en la etapa del pipeline."*

| Campo | Valor |
|---|---|
| Trigger | **Pipeline Stage Changed** (Cambio en la etapa del pipeline) |
| Pipeline | seleccionar el pipeline |
| Stage | seleccionar la etapa específica (ej. `Lead no responde`) |

> *"Cuando esto suceda, quiere decir que cuando lo movamos a 'lead no responde', quiero que se le mande un WhatsApp."*

### Actions típicas por etapa

#### 1. Mensaje al lead

| Action | Descripción |
|---|---|
| **Send WhatsApp / SMS** | mensaje al contacto |
| **Send Email** | con asunto + cuerpo, variables `{{contact.first_name}}` |

Ejemplo: *"Hola {{contact.first_name}}, vimos que no respondiste"*.

#### 2. Notificación interna al equipo

`Internal Notifications` — opciones:

| Canal | Descripción |
|---|---|
| **Email** | al user asignado |
| **HighLevel App** | push notification (descargar app móvil) |
| **SMS** | al número del user |
| **WhatsApp no oficial** | si conectado |
| **WhatsApp** (oficial) | si conectado |

Ejemplo: *"Hola {{user.first_name}}, el lead {{contact.full_name}} no ha respondido, recontactalo."*

#### 3. Asignación de usuario

`Assign User` — opciones:

| Modo | Descripción |
|---|---|
| **Asignado** (default actual) | al user que ya tiene asignado |
| **User particular** | seleccionar de la lista |
| **Número particular** | escribir el número directo |
| **Round Robin equitativo** | distribución equitativa entre usuarios |
| **Round Robin desigual** | más leads al que más vende |

> *"Yo siempre le pongo 'al asignado' para un caso puntual."*

> *"Lo pueden hacer equitativamente o de manera desigual, donde le van poniendo más leads a la persona que más vende."*

---

## Atajo: duplicar workflow

> *"Yo siempre hago esta estructura: lo duplico y en el filtro, en el disparador, en el trigger, lo paso a 'fecha ofrecida'."*

Para los workflows de las demás etapas:

1. **Duplicar** el workflow ya creado
2. Renombrar
3. Cambiar el **trigger** (etapa)
4. Cambiar la **mensajería** (acomodar al contexto)
5. Listo

> *"De esa manera cambian las comunicaciones y ya está, ya lo tienen armado. Pueden armar todo el pipeline completo."*

---

## Variables nativas más usadas

| Variable | Qué inserta |
|---|---|
| `{{contact.first_name}}` | nombre del lead |
| `{{contact.full_name}}` | nombre completo |
| `{{user.first_name}}` | nombre del user asignado |
| `{{contact.email}}` | email del lead |
| `{{contact.phone}}` | teléfono del lead |

---

## Notas para skills

- **Skill `workflows-ghl`** debe generar siempre N workflows = N etapas del pipeline (excepto las que solo son tracking, ej. "Lead nuevo" si solo es entrada bot).
- **Memoria `feedback_asignacion_inmediata_canal.md`** — todo WF de routing canal_X debe asignar user apenas entra el lead, no solo cuando califica. Coincide con este patrón.
- **Memoria `feedback_workflow_ai_builder_ghl.md`** — la doble entrega aplica acá: para cada workflow de etapa, generar (1) instrucciones manuales UI + (2) prompt para AI Builder.
- **Patrón "duplicar y modificar"** — la skill puede generar una **plantilla base** del workflow + N variaciones (una por etapa) con solo el trigger y la mensajería distintos. Ahorra tokens en el output.
- **Carpeta-por-categoría** — replicar el patrón de Andrés: carpeta `Proceso comercial` (workflows de etapas humanas) + carpeta `Bot` (workflows del bot). La skill debe documentar esta separación al generar el INDEX maestro.
- **Variables consistentes** — siempre usar `{{contact.first_name}}` (no first name, no nombre, no first_name). La skill debe tener una tabla canónica de variables y validar que los prompts las usen literal.
