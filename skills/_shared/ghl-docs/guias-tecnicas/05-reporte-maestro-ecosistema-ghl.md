# Reporte Maestro — Ecosistema GHL (KB, WhatsApp, B2B Workflows, API V2, Copilot UI)

> **Tipo**: Reporte técnico transversal.
> **Cobertura**: KB + ingesta de docs, WhatsApp pricing y validación, Workflows Company-based (B2B), API V2 endpoints exactos, AI Builder Copilot UI, HLU recursos.
> **Procesado**: 2026-05-08

---

## 1. Knowledge Base — fundamentos de ingesta

### Límite por location

> **Max 15 Knowledge Bases por location.**

Esto afecta clientes complejos como Propiedades Ecuador (4 bots especialistas + 1 KB transversal = 5 KBs ya, queda margen).

### Soporte de documentos

| Formato | Ingesta | Restricciones |
|---|---|---|
| **PDF** | extracción de texto + detección de jerarquía (H1-H4) | solo texto; ignora imágenes y elementos gráficos |
| **DOC** | procesamiento de texto Word legacy | omite imágenes incrustadas |
| **DOCX** | Word moderno con preservación de contexto | solo lectura de caracteres; ignora metadatos visuales |

### Motor de parsing

| Feature | Detalle |
|---|---|
| **Detección de jerarquía** | identifica H1-H4 para chunking lógico |
| **Preservación de contexto** | ancla secciones adyacentes para mantener coherencia entre párrafos extensos |
| **Indexación temporal** | disponible para el agente en **~60 segundos** |

### Integración

KB se conecta nativamente a:
- **Conversation AI Flow Builder**
- **Voice AI** (chat + voz usan los mismos chunks)

> Cross-ref `docs-oficiales/04-knowledge-base-overview.md` (KB Overview oficial — más delgado) + `01-conversation-ai-completa.md` sección 3 (Web Crawler con 4,000 URLs max + niveles de profundidad).

---

## 2. WhatsApp Business API — pricing y validación

### Métodos de conexión

> Cross-ref `02-whatsapp-ecosystem-completo.md` para detalle paso a paso de los 3 métodos.

### Estructura de costos — DATO CRÍTICO

#### WhatsApp API oficial (Meta)

> **Tarifa base GHL: $10 USD mensuales por subcuenta.**
>
> ⚠️ **Andrés revende con markup → costo cliente final: $20 USD/mes.**

- Mensajes dentro de **ventana 24h** = gratuitos (sujeto a políticas Meta)
- Iniciar fuera de la ventana = requiere plantilla aprobada (costo adicional por categoría y país)

#### WhatsApp NO oficial (canal SMS de GHL conectado a Uplevel / WhatsApp.mx / similares)

> **Costo cliente: $39 USD/mes flat. Sin cobro por mensaje.**

- Sin templates pre-aprobadas
- Sin ventana 24h
- Sin A2P 10DLC
- Modelo predecible para clientes con volumen alto que quieren simplicidad

#### Comparativa rápida (cliente final)

| Canal | Costo mensual | Costo por mensaje |
|---|---|---|
| WhatsApp API oficial (Meta) | $20 USD | sí, fuera de ventana 24h |
| WhatsApp no oficial (SMS) | $39 USD | flat, sin extra |

**Cuándo elegir cuál** (referencia memoria `feedback_whatsapp_no_oficial_pricing.md`):
- Volumen alto + simplicidad → no oficial
- Volumen bajo + features Meta (Click-to-WhatsApp ads, Flows, ventana 72h) → oficial

### Ventanas de mensajería

| Ventana | Duración | Origen |
|---|---|---|
| **Servicio al cliente** | 24h tras último mensaje del cliente | cualquier respuesta del cliente |
| **Free Entry Point** | 72h sin costo | Click-to-WhatsApp ads / FB CTAs |

### Meta Validation — pre-requisitos

| Item | Detalle |
|---|---|
| **Display Name** | aprobado por Meta |
| **Categoría de plantilla** | Marketing / Utility / Authentication |
| **Riesgo crítico** | error de clasificación = **rechazo inmediato** de la plantilla |

> Cross-ref `02-whatsapp-ecosystem-completo.md` + memoria `feedback_whatsapp_api_oficial.md`.

---

## 3. Workflows Estándar — categorías

### Triggers (recap rápido)

> Cross-ref `04-manual-maestro-workflows-gpt5.md` sección 1 para catálogo MAESTRO.

Highlights:
- **Inbound Webhook** — JSON payload en URL única
- **Customer Replied** — crítico para IA
- **Pipeline Stage Changed** — base del módulo 04 del curso
- **Stale Opportunities** — inactividad de oportunidad
- **Order Submitted** — pago exitoso
- **Invoice events** — sent / paid / due

### Actions críticas — destacar

- **Math Operation** — cálculos numéricos sobre custom fields (ej. calcular comisión = monto × porcentaje)
- **Custom Code** — scripts en **Node.js o Python** dentro del flow
- **If/Else** + **Wait** + **Wait for Contact Reply**

---

## 4. Workflows basados en Empresas (Company-based) — B2B

> **CONCEPTO NUEVO no cubierto antes en otras guías.** Útil para clientes B2B donde múltiples contactos están vinculados a una misma empresa.

### Comparativa Workflows Contact-based vs Company-based

| Atributo | Workflows de Contacto | Workflows de Empresa |
|---|---|---|
| **Triggers técnicos** | Contact Tag, Form Submitted | **Company Created**, **Company Changed** |
| **Acción de datos** | Update Contact Field | **Update Company or Associated Contact** |
| **Sincronización** | individual | **bidireccional** (de Empresa a todos los contactos vinculados) |
| **Higiene de datos** | Clear Contact Field | **Clear Fields of Company or Associated Contact** |

### Casos de uso B2B

- **Sincronización**: si una Empresa cambia de "Lead" a "Customer", los 5 contactos asociados se actualizan automáticamente
- **Asignación**: cuando se crea una Company, asignar al SDR responsable a todos los contactos asociados de una vez
- **Limpieza**: si una Company se marca como Churned, limpiar campos de todos los contactos vinculados

> Para clientes como **Propiedades Ecuador** (B2C) NO aplica directamente. Para clientes futuros con foco B2B (ej. agencias que venden a empresas, SaaS B2B), sí.

---

## 5. Custom Fields V2 — referencia API exacta

> Cross-ref `03-arquitectura-tecnica-api-customfields-marketplace.md` sección 4 para detalle. Acá los datos NUEVOS exactos.

### Tipos disponibles (lista completa)

| Tipo | Uso típico |
|---|---|
| **Texto corto (Single Line)** | nombres, IDs, valores tipo enum manuales |
| **Selección única (Dropdown)** | categorías controladas |
| **Monetario** | valores con currency symbol |
| **File Upload** | carga de archivos |
| **Signature** | firma digital |
| **Date Picker** | fechas |

### Endpoint API V2 — referencia exacta

```
POST https://services.leadconnectorhq.com/locations/{locationId}/customFields
```

**Headers obligatorios**:
- `Authorization: Bearer <token>`
- `Version: 2023-02-21`

### Respuesta exitosa (201 Created)

```json
{
  "customField": {
    "id": "3sv6UEo51C9Bmpo1cKTq",
    "name": "Presupuesto Estimado",
    "fieldKey": "opportunity.presupuesto_estimado",
    "dataType": "MONETARY",
    "placeholder": "Ingrese valor en USD",
    "locationId": "ve9EPM428h8vShlRW1KT",
    "model": "opportunity"
  }
}
```

### Naming convention de `fieldKey`

> Patrón: `<model>.<snake_case_name>`
>
> Ejemplos:
> - `contact.tipo_tratamiento`
> - `opportunity.presupuesto_estimado`
> - `contact.handoff_motivo`

Esto valida la convención que Andrés usa en su curso (módulo 02): snake_case sin tildes ni espacios.

### "Hide Empty Fields"

Función UI para ocultar campos vacíos en el registro del contacto/oportunidad. Optimiza la interfaz cuando hay 50+ campos definidos.

---

## 6. HighLevel University — recursos formales

> Material para referenciar a clientes que quieran aprender por su cuenta. NO sustituye el curso de Andrés.

### Quick Wins (13 videos)

Implementación rápida:
- SMS
- Missed-Call Text-Back
- Gestión de reputación

### Lead-Gen Playbook (9 módulos)

| Módulo | Tema |
|---|---|
| **M1** | Launchpad — config inicial + webchat |
| **M2** | Calendars — agendamiento |
| **M3** | Pipelines — construcción de embudos |
| **M4** | Reactivation — re-engagement de DB |
| **M5** | The Fast Five — protocolo de respuesta rápida |
| **M6** | Appointment Automation — IA para reservas |
| **M7** | Reporting — ROI y dashboards |
| **M8** | Snapshots — clonación de arquitecturas |
| **M9** | SaaS Mode — reventa y marca blanca |

### Certification Program

Validan capacidad técnica para:
- Configuraciones de admin avanzada
- Arquitecturas multi-tenant
- Credibilidad ante Enterprise

### Developer ecosystem

- **Slack de developers**
- **GitHub** para discrepancias de docs
- **Monthly Developer Council Call** — **segundo viernes de cada mes**

### Reselling SaaS

> Las agencias pueden generar ingresos SaaS configurando **markup sobre WhatsApp / SMS / Email**, facturando automáticamente al cliente vía **integración con Stripe**.

---

## 7. UI análisis — Bot Action Modal y AI Builder Copilot

### Bot Action Modal — campos avanzados

Para la action **Capture Information** (Flow Builder):

| Campo UI | Función |
|---|---|
| **Objetivo e Instrucciones** | descripción del dato + guardrails |
| **Máximo de intentos** | límite de insistencia del bot |
| **Skip objective if field is already filled out** | evita redundancia si dato ya existe en CRM (ej. leads de formulario) |
| **Don't proceed if criteria not met** | termina el flow si el contact no califica |

> Cross-ref `docs-oficiales/03-conversation-ai-flow-builder.md` Capture Information action.

### Workflow AI Builder — nueva interfaz "Copilot"

Features novedosas:

| Feature | Descripción |
|---|---|
| **Live Streaming UI** | visualización paso a paso: la IA busca actions → crea el schema → valida el workflow |
| **Conversational Memory** | retiene contexto de la sesión para ajustes sucesivos (ej. *"ahora añade una espera de 2 días"*) |
| **Point and Edit** | seleccionar bloques con **Shift+Click** o arrastre para aplicar ediciones masivas con lenguaje natural |

### Diferenciación visual de entornos

| Entorno | Cómo identificar |
|---|---|
| **AI Flow Builder** (Conversation AI) | botón prominente **"Test Bot"** + enlace **"Back to Conversation AI"** |
| **Automation Builder** (Workflows estándar) | botón **"Save"** + interfaz estándar de Workflows |

> Confuso al inicio: ambos parecen similares (visual builder con nodos). El indicador clave es el header.

---

## Notas para skills

### Hallazgos críticos NUEVOS

#### Skill `knowledge-base-ghl` (Sprint 2)

1. **Max 15 KBs/location** — la skill debe trackear cuántas KBs lleva el cliente y advertir si se acerca al límite. Para Propiedades Ecuador (4 bots + 1 transversal = 5), queda margen amplio.

2. **PDF/DOC/DOCX con detección H1-H4** — la skill debe sugerir al cliente que estructura sus documentos con headers claros para mejorar el chunking. Documentos sin estructura → KB de baja calidad.

3. **60s indexación** — la skill puede mostrar al cliente "esperá 1 minuto y testeá" después de cargar nueva fuente. Operativo importante.

4. **Imágenes ignoradas en PDF/DOC/DOCX** — si el documento del cliente tiene info en infografías o tablas-imagen, la skill debe sugerir convertirlas a texto antes de cargar.

#### Skill `whatsapp-templates` (Sprint 2)

5. **$20 USD/mes precio reseller** — la skill debe documentar este costo fijo en el output cliente-facing al onboarding WhatsApp. Es información que el cliente debe saber. (Costo interno GHL → Andrés = $10; precio cliente final con markup = $20).

6. **Categorías Marketing/Utility/Authentication** — la skill debe siempre forzar que el usuario seleccione la categoría correcta. Memoria `feedback_whatsapp_api_oficial.md` ya menciona Utility = más barata. La skill debe explicar las 3 y advertir el riesgo de rechazo.

7. **Display Name de Meta** — pre-requisito que la skill debe mencionar antes de la primera plantilla. Si el Display Name no está aprobado, todo lo demás falla.

#### Skill `custom-fields-ghl` (Sprint 2)

8. **Endpoint API V2 exacto** — `POST https://services.leadconnectorhq.com/locations/{locationId}/customFields` con header `Version: 2023-02-21`. La skill debe usar esto en su modo automático (vía MCP de GHL).

9. **fieldKey naming `<model>.<snake>`** — la skill debe generar fieldKeys consistentes. Ejemplo:
   - Contact CFs → `contact.tipo_tratamiento`
   - Opportunity CFs → `opportunity.presupuesto`

10. **6 tipos disponibles** — la skill debe siempre default a **Single Line Text** (memoria `feedback_bot_custom_fields_text.md`). Pero documentar Monetary para Opportunity CFs de presupuesto, Date Picker para fechas operativas, File Upload para documentos firmados, Signature para contratos.

#### Skill `comercial-ghl` (Sprint 3 orquestadora)

11. **Workflows B2B / Company-based** — pregunta al onboarding: ¿el cliente es B2C o B2B? Si B2B con múltiples contactos por empresa, sugerir Workflows Company-based. Si no, mantener Contact-based.

12. **HLU referencia** — la skill puede generar al final del entregable un bloque "Recursos para tu equipo" con link a HLU Lead-Gen Playbook (M3 Pipelines, M6 Appointment Automation, M8 Snapshots) según la complejidad del cliente.

13. **Reselling SaaS** — si el cliente quiere convertirse en agencia o reseller, mencionar el modo SaaS de GHL con markup vía Stripe.

#### Cross-references

- `01-conversation-ai-completa.md` — Web Crawler 4,000 URLs + Smart Triggers
- `02-whatsapp-ecosystem-completo.md` — métodos de conexión paso a paso
- `03-arquitectura-tecnica-api-customfields-marketplace.md` — payload JSON CFs + rate limits
- `04-manual-maestro-workflows-gpt5.md` — catálogo completo triggers/actions
- `docs-oficiales/04-knowledge-base-overview.md` — overview oficial (delgado)
- `curso-andres/02-custom-fields.md` — patrón TEXT por bot
- `curso-andres/04-automatizaciones-etapas-pipeline.md` — Pipeline Stage Changed
- `curso-andres/06-configuracion-bot-ia.md` — Bot Goals + Add Contact Info

### Status de pendientes (después de procesar este reporte)

| Pendiente | Status |
|---|---|
| Módulo curso Knowledge Base | ⚠️ parcialmente cubierto por este reporte (sección 1). Falta el módulo del curso con la metodología real de Andrés |
| Módulo curso WhatsApp API detalle | ⚠️ parcialmente cubierto (sección 2). Falta el módulo del curso |
| URL folder Workflows generales GHL | ⚠️ no resuelto — el catálogo en `04-manual-maestro-workflows-gpt5.md` lo suple parcialmente |
| URLs docs oficiales Custom Fields | ⚠️ no resuelto — pero el endpoint API V2 + payload exacto ya cubre lo crítico |
| URLs docs oficiales WhatsApp | ⚠️ no resuelto — pero `02-whatsapp-ecosystem-completo.md` cubre todo |
| Screenshots UI GHL | ⚠️ no provistos todavía — secciones 6 + 7 de este reporte describen UI textualmente |
