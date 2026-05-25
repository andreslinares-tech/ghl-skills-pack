# Manual Maestro — Workflows + GPT-5

> **Tipo**: Catálogo exhaustivo de referencia.
> **Cobertura**: Catálogo completo de Triggers (12 categorías) y Actions (4 categorías), modelos GPT-5, Flow Builder, Transcript Generated, pricing completo.
> **Procesado**: 2026-05-08

## 1. Catálogo MAESTRO de Triggers

### Categoría — Contact (gestión de registros)

| Trigger | Descripción técnica | Uso típico |
|---|---|---|
| **Birthday Reminder** | activa según fecha de nacimiento + offset configurable | campañas de fidelización |
| **Contact Changed** | detecta cambios en campos específicos | sincronización con sistemas externos |
| **Contact Created** | inserción de nuevo registro | inicialización de flujos de nutrición |
| **Contact DND** | cambio de estado Do Not Disturb global o por canal | ajuste de estrategia de comunicación |
| **Contact Tag** | adición/eliminación de tag | segmentación dinámica |
| **Custom Date Reminder** | antes/en/después de fecha en CF | recordatorios de renovaciones, aniversarios |
| **Note Added/Changed** | creación o edición de nota | tareas internas de seguimiento |
| **Task Added/Reminder/Completed** | ciclo de vida de tareas | orquestación de flujos administrativos |
| **Contact Engagement Score** | umbral del engagement score | identificación de leads calificados |

### Categoría — Events (sistema y conversión)

| Trigger | Descripción | Uso |
|---|---|---|
| **Inbound Webhook** | recibe JSON payload en URL única | integración con ERPs/CRMs externos |
| **Scheduler** | intervalos de tiempo fijos (no requiere contacto) | tareas de mantenimiento, reportes |
| **Call Details** | filtra por duración, dirección, outcome | encuestas post-llamada |
| **Email Events** | entrega/apertura/clic/rebote/spam | optimización de reputación |
| **Customer Replied** | respuesta entrante en cualquier canal | gestión bot→humano |
| **Conversation AI Trigger** | hito alcanzado por IA conversacional | respuestas híbridas |
| **Custom Trigger** | definido por developer | lógica propietaria |
| **Form/Survey/Quiz Submitted** | envío de captura nativa | calificación de prospectos |
| **Trigger Link Clicked** | acceso a URL rastreable | medición de interés |
| **FB/TikTok/LinkedIn Lead Form** | formularios nativos de Ads | sync de leads pagos |
| **Video Tracking** | % visualizado | nutrición por consumo de video |
| **Number Validation** | resultado del Carrier | prevención de errores SMS |
| **Messaging Error – SMS** | error de proveedor de telefonía | reintento o cambio de canal |
| **Funnel/Website PageView** | visitas + UTM + URLs internas | re-segmentación por navegación |
| **New Review Received** | nueva reseña | respuestas/escalamiento |
| **Prospect Generated** | creación de prospecto | inicio de prospección |
| **Click To WhatsApp Ads** | hilo desde anuncio WhatsApp | atribución de campañas |
| **External Tracking Event** | eventos cliente/servidor externos | integración offline |

### Categoría — Appointments

| Trigger | Descripción |
|---|---|
| **Appointment Status** | cambios (Agendado, Reprogramado, Cancelado, No Asistió) |
| **Customer Booked Appointment** | reserva por el cliente |
| **Service Booking** | reserva de servicios específicos (V2) |
| **Rental Booking** | reservas de alquiler |

### Categoría — Opportunities (ventas)

| Trigger | Descripción |
|---|---|
| **Opportunity Status Changed** | Abierta / Ganada / Perdida / Abandonada |
| **Opportunity Created** | nuevo deal en cualquier pipeline |
| **Opportunity Changed** | modificaciones en campos del deal |
| **Pipeline Stage Changed** | mover deal entre etapas |
| **Stale Opportunities** | inactividad de oportunidad abierta por X tiempo |

> **Pipeline Stage Changed** es el trigger central del módulo 04 del curso (`curso-andres/04-automatizaciones-etapas-pipeline.md`).

### Categoría — Affiliate

| Trigger | Descripción |
|---|---|
| **Affiliate Created** | onboarding de socio |
| **New Affiliate Sales** | venta atribuida a afiliado |
| **Affiliate Enrolled In Campaign** | unión a campaña |
| **Lead Created** | lead atribuido a afiliado |

### Categoría — Courses & Certificates

| Trigger | Descripción |
|---|---|
| **Category/Lesson Started/Completed** | progreso del estudiante |
| **New Signup** | registro en curso |
| **Offer/Product Access Granted** | acceso otorgado |
| **Offer/Product Access Removed** | revocación |
| **User Login** | acceso al portal |
| **Certificates Issued** | generación de certificado |

### Categoría — Payments

| Trigger | Descripción |
|---|---|
| **Invoice Events** | Creada/Enviada/Vencida/Pagada |
| **Payment Received** | captura exitosa de pago |
| **Order Form/Order Submitted** | envío de órdenes |
| **Documents & Contracts** | Enviado/Firmado/Declinado |
| **Estimates** | Aceptado/Rechazado |
| **Subscription Events** | Pausada/Reanudada/Cancelada |
| **Refund** | reembolso |
| **Coupon Code Events** | uso/expiración/redención |

### Categoría — Ecommerce

| Trigger | Descripción |
|---|---|
| **Shopify Order Placed/Fulfilled** | sync de Shopify |
| **Shopify Abandoned Cart** | (en proceso de depreciación) |
| **Order Fulfilled** | tienda nativa |
| **Product Review Submitted** | nueva valoración |
| **Abandoned Checkout** | inicio sin completar |

### Categoría — Canales / IA

| Trigger | Descripción |
|---|---|
| **Start IVR Trigger** | entrada por menú interactivo |
| **FB/IG Comment(s) On A Post** | comentarios en posts de Meta |
| **TikTok Comment(s)** | interacciones en videos TikTok |
| **Transcript Generated** | transcripción disponible (Voice AI / IVR / LC Phone) |

### Categoría — Google Ads / Communities

| Trigger | Descripción |
|---|---|
| **Google Lead Form Submitted** | desde extensión de form de Google Ads |
| **Group/Private Access Granted** | acceso a grupo/canal |
| **Group/Private Access Revoked** | salida/expulsión |
| **Member Leaderboard Changed** | sube de nivel en clasificación |

---

## 2. Catálogo MAESTRO de Actions

### Contact Actions

| Action | Uso |
|---|---|
| **Create Contact / Find Contact** | gestión de registros |
| **Update Contact Field** | modificación dinámica de atributos |
| **Add/Remove Contact Tag** | segmentación |
| **Assign to User / Remove Assigned User** | distribución de carga |
| **Edit Conversation** | archivar/marcar leídos |
| **Disable/Enable DND** | compliance de envío |
| **Add Note** | auditoría manual |
| **Add Task** | seguimiento (puede crearse "contact-less") |
| **Copy Contact** | duplicación entre subcuentas |
| **Modify Contact Engagement Score** | lead scoring |
| **Add/Remove Contact Followers** | visibilidad interna |

### Communication Actions

| Action | Uso |
|---|---|
| **Send Email / SMS / WhatsApp** | canales directos |
| **Call** | marcación automática |
| **Messenger / Instagram DM / GMB Messaging** | canales sociales |
| **Manual Action** | ejecución humana |
| **Send Internal Notification** | alertas al equipo |
| **Send Review Request** | solicitud de reseña |
| **Conversation AI** | respuesta IA dentro de workflow |
| **Interactive Messengers / Reply in Comments** | engagement social |

### Send Data & Internal Tools

| Action | Uso |
|---|---|
| **Webhook / Custom Webhook** | exportación POST/GET |
| **Google Sheets** | manipulación de filas |
| **If-Else** | bifurcación condicional |
| **Wait Step** | retraso temporal |
| **Goal Event** | salto lógico al cumplir objetivo |
| **Split** | A/B testing |
| **Update Custom Value** | variables globales del subaccount |
| **Go To** | re-enrutamiento a otro WF |
| **Remove from Workflow** | termina la instancia |
| **Arrays** | colecciones de datos |
| **Drip Mode** | control de cadencia |
| **Text Formatter / Custom Code** | manipulación avanzada (JS/Python) |

---

## 3. GPT-5 family — matriz completa

| Modelo | Mejor uso | Context | Latencia | Input (1M) | Output (1M) |
|---|---|---|---|---|---|
| **GPT-5** | razonamiento complejo, docs densos | 256k | alta | $1.25 | $10.00 |
| **GPT-5 Mini** | redacción, chats (default sugerido) | 128k | balanceada | $0.25 | $2.00 |
| **GPT-5 Nano** | clasificación masiva, resúmenes | 64k | mínima | $0.05 | $0.40 |
| **GPT-5.1** | instrucciones críticas, tono humano | 128k | N/A | $1.25 | $10.00 |
| **GPT-4.1** | versión estable previa (Agent Studio default) | 128k | N/A | $2.00 | $8.00 |
| **GPT-4.1 Mini** | balance costo/rendimiento previo | 128k | N/A | $0.40 | $1.60 |

> Cross-ref `curso-andres/06-configuracion-bot-ia.md` — Andrés recomienda **GPT-4.1** para Conversation AI por experiencia ("el 5 repite"). El default de Agent Studio también es GPT-4.1.

### Token math

```
1 token ≈ 4 caracteres
Email 400 palabras (~2,000 chars) ≈ 500 tokens
GPT-5 Mini → input $0.000125 + output $0.001 = $0.001125
```

### Best practices de prompting

- **Role & Format** — *"Actúa como un arquitecto de soporte. Responde en JSON."*
- **Delimiters** — usar triples backticks ` ``` ` para encapsular documentos
- **Chunking** — fragmentar inputs extensos para Nano
- **Few-shot examples** — guiar consistencia de tono en Mini y Nano

---

## 4. Conversation AI — Flow Builder + Triggers

> Cross-ref `01-conversation-ai-completa.md` para detalle completo.

Recap de límites:
- **Chat Initiated** — único entry point del Flow Builder
- **Custom Triggers** — máximo 3 por bot
- **Knowledge Base** — máximo 4,000 URLs por subcuenta, 7 KBs por trigger

---

## 5. Transcript Generated — automatización post-llamada

> Permite orquestar lógica basada en contenido de conversaciones telefónicas.

### Lógica de ejecución

- **No dispara** si la transcripción falla por mala calidad de audio o errores de red
- **Compatible** con Voice AI, LC Phone, IVR (requiere activación manual en config telefonía)

### Campos disponibles

- `translated_transcript`
- `translated_summary`

### Limitaciones

- **CF de texto: 16 KB max** (memoria que ya teníamos en guía 03)
- Para transcripciones extensas, GHL usa **URL segura** o inserta en **notas de contacto**

---

## 6. Custom Fields — recap rápido

> Detalle completo en `03-arquitectura-tecnica-api-customfields-marketplace.md`.

Highlights:
- Contact CFs ≠ Opportunity CFs (no intercambiables)
- Unique Fields: 10 max por objeto, irreversible degradación
- Tipos para Unique: Single Line, Multi Line, Number, Phone

---

## 7. Cumplimiento A2P 10DLC (USA/Canadá)

> Detalle en `01-conversation-ai-completa.md` sección 9 + `02-whatsapp-ecosystem-completo.md`.

Recap de campos legales obligatorios:

### Sample Messages
> Deben incluir nombre legal del negocio + lenguaje opt-out explícito (`Reply STOP to unsubscribe`).

### User Consent (formularios)
> Checkboxes **NO pueden estar pre-seleccionados** (requerimiento legal).

### Privacy Policy (texto verbatim)
> *"No mobile information will be shared with third parties/affiliates for marketing/promotional purposes. Information sharing to subcontractors in support services, such as customer service is permitted. All other use case categories exclude text messaging originator opt-in data and consent; this information will not be shared with any third parties."*

### Terms of Service — 6 puntos obligatorios
1. Nombre del programa
2. Descripción (tipo de mensajes esperados)
3. Instrucciones de cancelación con texto verbatim *"You can cancel the SMS service at any time. Simply text 'STOP' to the shortcode..."*
4. Cláusula del Carrier: *"Carriers are not liable for delayed or undelivered messages."*
5. Aviso de tarifas: *"Message and data rates may apply for messages sent to you from us and to us from you. Message frequency varies..."*
6. Enlace directo a la política de privacidad

### Costo de verificación
> $15.75 USD (pago único)

---

## 8. Estructura de precios completa

### Pay-Per-Use

| Producto | Modelo | Input (1M) | Output (1M) |
|---|---|---|---|
| Conversation AI | GPT-5 | $1.25 | $10.00 |
| Conversation AI | GPT-5 Mini | $0.25 | $2.00 |
| Agent Studio | GPT-4.1 | $2.00 | $8.00 |
| Agent Studio | GPT-4.1 Mini | $0.40 | $1.60 |
| Web Search (Tavily) | — | $0.01/búsqueda | N/A |

### Modelos multimodales

| Producto | Tarifa |
|---|---|
| **Video (Gemini Veo3) Fast** | $0.15/segundo |
| **Video (Gemini Veo3) HD** | $0.40/segundo |
| **Imagen (DALL-E 3) Standard 1024x1024** | $0.04/imagen |
| **Imagen (DALL-E 3) HD/Formatos grandes** | $0.08 - $0.12/imagen |
| **Voice AI** | duración × ($0.045 Voice Engine + TTS Rate) + tokens LLM |

### TTS Rates (text-to-speech)

| Provider | Tarifa |
|---|---|
| OpenAI / Cartesia | $0.015/min |
| ElevenLabs V2.5 | $0.035/min |

### Premium Actions

> $0.01 por ejecución: **Decision Maker**, **Intent Detection**, **Summarize**, **Translate**.

### Workflow AI Builder/Generate

> Sin costo directo, pero con límites de uso diario que se reinician cada 24h.

### Plan AI Employee Unlimited

> $97/mes — cubre Voice AI (**solo inbound**), Conversation AI, Reviews AI, Content AI, Ask AI.
> **NO incluye**: Agent Studio, Voice AI Outbound.

---

## Notas para skills

### Hallazgos críticos para implementar

#### Skill `workflows-ghl` (Sprint 1) — prioridad alta

1. **Catálogo de triggers como ENUM** — la skill puede generar autocomplete de triggers válidos en sus outputs. Lista completa en sección 1 de este archivo.

2. **Catálogo de actions como ENUM** — idem.

3. **Stale Opportunities trigger** — patrón valioso para el cliente. Sugerir su uso para todo pipeline con etapa "Seguimiento" o "Nurturing" (memoria `feedback_pipeline_visual_kanban.md` define la estructura del kanban).

4. **Goal Event action** — útil para "saltar pasos" cuando el lead avanza prematuramente. Ejemplo: si el lead reserva turno antes de completar las preguntas, saltar al workflow de "Turno confirmado" sin pasar por el de qualification.

5. **Drip Mode** — protección de reputación de envío. La skill debe sugerirlo en workflows de mass-send (ej. campaña inicial sobre lista existente).

6. **Webhook fallback con `Custom Webhook`** — para integraciones cuando GHL no tiene action nativa (ej. notificar a un sistema externo).

7. **Manual Action** — útil cuando hay decisiones que requieren juicio humano. La skill debe sugerirlo en lugar de Conversation AI cuando la complejidad supera al bot.

#### Skill `bot-pro` (existente) — actualización sugerida

8. **Modelo default — discrepancia**:
   - Curso Andrés: GPT-4.1 ("el 5 repite")
   - Agent Studio default: GPT-4.1
   - Conversation AI: GPT-5 Mini sugerido como default por la guía
   - **Resolución**: la skill mantiene **GPT-4.1 default por experiencia operativa de Andrés**, pero documenta GPT-5 Nano como alternativa para clasificación masiva (más barato).

9. **Best practices de prompting** — incorporar Role & Format + Delimiters + Few-shot examples en el playbook de Bot Goals.

#### Skill `comercial-ghl` (Sprint 3 orquestadora)

10. **Plan AI Employee Unlimited check** — pregunta crítica al onboarding: ¿el cliente tiene este plan? Si sí, no preocuparse por costo de tokens. Si no, calcular costo proyectado mensual basado en volumen estimado.

11. **A2P 10DLC** — solo si el cliente está en USA/Canadá Y usa SMS. Documentar las 6 cláusulas verbatim en el output cliente-facing.

12. **Premium Actions ($0.01)** — la skill puede sugerir uso de Decision Maker, Intent Detection, Summarize, Translate cuando aplique. Documentar el costo por ejecución para que el cliente sepa.

#### Skill `transcript-analysis-ghl` (futura, no en Sprint actual)

13. **Transcript Generated trigger** + **translated_transcript** field — base para skill de análisis de calidad de llamadas. Útil para clientes con call centers.

#### Cross-references

- `01-conversation-ai-completa.md` — Bot Goals, Smart Triggers, AI Actions
- `02-whatsapp-ecosystem-completo.md` — WhatsApp setup completo
- `03-arquitectura-tecnica-api-customfields-marketplace.md` — API V2, Custom Fields V2, Marketplace Actions
- `docs-oficiales/02-workflow-ai-assistant.md` — AI Builder de workflows
- `docs-oficiales/03-conversation-ai-flow-builder.md` — Flow Builder de bots
- `curso-andres/04-automatizaciones-etapas-pipeline.md` — patrón Pipeline Stage Changed de Andrés
- `curso-andres/05-flujos-asociados-bot-ia.md` — patrón handoffs custom + tag-triggered

### Catalogación canónica

Este archivo + `01` + `02` + `03` forman el **vocabulario canónico** del ecosistema GHL:
- 100+ triggers identificados
- 30+ actions identificadas
- Pricing de 6+ modelos GPT
- Límites técnicos clave (16 KB CFs, 4000 URLs KB, 7 KBs/trigger, 3 Smart Triggers, 100 req/10s, 200K req/24h)

Cualquier skill futura puede referenciar estos archivos como fuente de verdad sin re-fetchear.
