# Plantilla — WF Routing por canal

> Workflow que rutea al lead apenas el bot (orquestador) detecta el canal de intención.
> Aplica cuando el cliente tiene **múltiples canales** (compra, captación, alianza, etc.).

---

## Sección 1 — Instrucciones manuales UI

### Trigger

| Campo | Valor |
|---|---|
| **Trigger** | Contact Tag (Tag Added) |
| **Tag** | `canal_{{canal_X}}` (ej. `canal_compra`) |

### Actions en orden

#### 1. Update Opportunity → mover etapa

| Campo | Valor |
|---|---|
| **Action** | Update Opportunity |
| **Pipeline** | (pipeline maestro del cliente) |
| **Stage** | `Calificado` (etapa que corresponde a calificado) |

#### 2. Assign User → responsable del canal

| Campo | Valor |
|---|---|
| **Action** | Assign User |
| **User** | {{responsable_canal_X}} (ej. Emilio para canal_compra) |

> **Memoria `feedback_asignacion_inmediata_canal.md`**: la asignación se hace **apenas entra el lead**, no solo cuando califica. Si deja de responder, igual queda asignado y el responsable decide si lo retoma.

#### 3. Send Internal Notification

Avisar al responsable que entró un lead nuevo del canal.

| Campo | Valor |
|---|---|
| **Channel** | App Push / SMS / WhatsApp (según preferencia del responsable) |
| **Message** | *"Lead nuevo {{canal_X}}: {{contact.full_name}} ({{contact.phone}}). Necesita {{contact.intent}}."* |

#### 4. (Opcional) Send WhatsApp/SMS al lead

Si la calificación se completó y se quiere enviar mensaje de transición.

| Campo | Valor |
|---|---|
| **Action** | Send WhatsApp / Send SMS |
| **Message body** | (ver formato según canal — memoria `feedback_merge_tags_sms_vs_whatsapp_api.md`) |

#### 5. Add Tag

| Campo | Valor |
|---|---|
| **Action** | Add Tag |
| **Tag** | `routed_a_{{responsable}}` |

---

## Sección 2 — Prompt para Workflow AI Builder

> Bloque corrido para pegar en el AI Builder de GHL. ~200 palabras.
> ⚠️ **Antes de pegar, reemplazar los placeholders** `{{canal_X}}`, `{{responsable_canal_X}}`, etc.

```
Crea un workflow de routing por canal. Trigger: Contact Tag Added con tag canal_{{canal_X}}. Filtros: ninguno adicional.

Paso 1: Update Opportunity. Pipeline = pipeline maestro del cliente. Stage = Calificado.

Paso 2: Assign User. User = {{responsable_canal_X}}. Esto es asignación inmediata apenas entra el lead, no espera a que califique.

Paso 3: Send Internal Notification al responsable. Channel = App Push del usuario asignado. Message = "Lead nuevo {{canal_X}}: {{contact.full_name}} ({{contact.phone}}). Detalles: {{contact.notas_calificacion}}". Incluir variables nativas GHL.

Paso 4: Send WhatsApp / SMS al lead con mensaje de transición. Si es WhatsApp API oficial, usar plantilla pre-aprobada con variables {{1}} mapeadas a {{contact.first_name}}. Si es SMS / WhatsApp no oficial, usar merge tags directos.

Paso 5: Add Tag con valor routed_a_{{responsable}} para reportería.

Paso 6: End workflow.

No incluir Wait innecesarios. No incluir If/Else — el routing ya lo hizo el bot al aplicar la tag canal_{{canal_X}}.
```

---

## Variables a reemplazar al instanciar

| Variable | Ejemplo Propiedades Ecuador (canal compra) |
|---|---|
| `{{canal_X}}` | `compra` |
| `{{responsable_canal_X}}` | `Emilio Córdoba` |
| `{{routed_a_responsable}}` | `routed_a_emilio` |

---

## Plantilla WhatsApp API (anexo)

> Solo si el cliente usa WhatsApp API oficial. Memoria `feedback_whatsapp_api_oficial.md`.

```
Nombre: routing_canal_{{canal_X}}_es
Categoría: Utility
Idioma: Spanish
Encabezado: (vacío)
Cuerpo:
  Hola {{1}}, recibimos tu interés en {{2}}.

  Te asignamos a {{3}}, especialista en este tipo de consultas. Te contactará en breve.

Variables:
  {{1}} = contact.first_name
  {{2}} = contact.intent_text (o canal_X en lenguaje natural)
  {{3}} = nombre del responsable
```
