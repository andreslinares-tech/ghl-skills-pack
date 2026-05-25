# Plantilla — WF Asignación inmediata

> Asigna al user responsable apenas el lead entra al sistema. NO espera a calificación.
> Aplica a cualquier cliente.

> Cumple memoria `feedback_asignacion_inmediata_canal.md`: si el lead deja de responder, igual queda asignado y el responsable decide si lo retoma.

---

## Sección 1 — Instrucciones manuales UI

### Trigger

| Campo | Valor |
|---|---|
| **Trigger** | Contact Created |
| **Filtros** | (opcional) Source = WhatsApp / SMS / Form |

### Actions

#### 1. Assign User

| Modo | Cuándo usar |
|---|---|
| **Round Robin equitativo** | si hay varios responsables del mismo nivel |
| **Round Robin desigual** | más leads al que más vende |
| **User particular** | si hay un solo responsable o el lead es VIP |

#### 2. Add Tag

| Campo | Valor |
|---|---|
| **Tag** | `asignado_{{nombre_user}}` (para tracking de carga) |

#### 3. Send Internal Notification

Avisar al user asignado.

| Campo | Valor |
|---|---|
| **Channel** | App Push del usuario asignado |
| **Message** | *"Nuevo lead asignado: {{contact.full_name}} ({{contact.phone}}). Origen: {{contact.source}}."* |

---

## Sección 2 — Prompt para Workflow AI Builder

```
Crea un workflow de asignación inmediata al responsable apenas entra el lead.

Trigger: Contact Created. Sin filtros adicionales (queremos todos los leads nuevos).

Paso 1: Assign User. Modo = Round Robin equitativo entre los usuarios del equipo. Si el cliente prefiere desigual (más leads al que más vende), usar pesos: usuario A = 2, usuario B = 1.

Paso 2: Add Tag con asignado_{{user_assigned_first_name}} para reportería de carga por persona.

Paso 3: Send Internal Notification. Channel = App Push del usuario asignado. Message = "Nuevo lead asignado: {{contact.full_name}} ({{contact.phone}}). Origen: {{contact.source}}". Incluir merge tags GHL nativos.

Paso 4: End workflow.

Importante: este WF NO espera calificación. Es asignación inmediata según política operativa. La calificación la hace el bot después en otro WF.
```

---

## Casos de uso

- **Cliente con un solo responsable**: usar User particular (no Round Robin).
- **Cliente con equipo de ventas**: Round Robin equitativo o desigual según política.
- **Cliente con horarios**: agregar If/Else según hora del día — fuera de horario asignar a usuario "guardia".
