# Guía Técnica — Developer Marketplace + API v2

> **Tipo**: Guía sintética — foco en developer experience, autenticación, webhooks, AI Builder Clarifying Agent.
> **Cobertura**: Marketplace, evolución v1→v2, OAuth 2.0 + Private Integrations, rate limits, webhooks, AI Builder.
> **Procesado**: 2026-05-08

---

## 1. Escala del ecosistema

| Métrica | Valor |
|---|---|
| Agencias en la plataforma | 700,000+ |
| Empresas | 600,000+ |

> Esto importa para argumentar a clientes la robustez/escalabilidad de GHL como plataforma core.

---

## 2. v1 → v2 — cambio de paradigma

### v1 está en end-of-support

> Aunque algunas funciones persistan, **carecen de actualizaciones y soporte técnico**. Cualquier integración futura debe ser v2.

### Mejoras críticas v2

| Mejora | Impacto |
|---|---|
| **OAuth 2.0** | obligatorio para Marketplace; elimina llaves API estáticas |
| **Scopes granulares** | permisos específicos por endpoint, minimiza exposición |
| **Confiabilidad y rendimiento** | optimizado para ráfagas y procesos asíncronos |
| **Conversaciones v2 + IA flows + Locations profundos** | recursos avanzados no disponibles en v1 |

---

## 3. Documentación oficial — dónde vive

### Migración de Stoplight → Marketplace Docs

> La doc antigua vivía en **Stoplight**. Ahora todo está centralizado en el **Developer Portal** y el **Marketplace Docs**.

### Categorías principales de la API v2

| Categoría | Operaciones |
|---|---|
| **CRM & Contacts** | CRUD completo, etiquetas, persistencia de perfil |
| **Sub-Account (Locations)** | configuración a nivel ubicación, Custom Fields, Tags |
| **Calendars & Events** | citas, disponibilidad de equipo, reservas avanzadas |
| **Conversations** | hilos multicanal (SMS, Email, WhatsApp, FB, IG) |
| **Opportunities** | gestión transaccional de pipelines |
| **Payments** | pagos, suscripciones, facturas vía Stripe/PayPal |
| **Workflows** | interacción programática con motor de automatización |

### Recursos de soporte técnico

- **Developer Slack Group** — soporte directo y colaboración
- **Developer Council** — llamadas mensuales (segundo o penúltimo viernes de cada mes) con roadmap

---

## 4. Modelos de autenticación

> Toda la API v2 usa **Bearer Auth (JWT)** exclusivamente.

### OAuth 2.0 — para apps Marketplace (multi-tenant)

| Atributo | Valor |
|---|---|
| **Caso de uso** | apps públicas / multi-tenant |
| **Access Token validity** | **24 horas** |
| **Refresh Token validity** | **1 año** (se renueva con cada uso) |
| **Plan requerido** | **Unlimited Plan ($297/mo)** ⭐ DATO NUEVO |
| **Tokens de agencia** | requieren **Agency Pro Plan** |

#### Lógica de refresco crítica

> El **Refresh Token se renueva con cada uso**. Esto permite mantener conexión permanente sin re-autorización del user — siempre que la app haga al menos un refresh por año.

Implicación: si la app deja de operar > 1 año, el Refresh Token expira y hay que volver a autorizar.

### Private Integrations (PIT) — herramientas internas

| Atributo | Valor |
|---|---|
| **Caso de uso** | herramientas internas / subcuenta única |
| **Configuración** | UI directa en sección "Integraciones Privadas" |
| **Capacidades** | Rotar y Expirar (mitigación de riesgo) |
| **Disponibilidad a nivel Agencia** | ❌ no disponible |

> Cross-ref `curso-andres/02b-conexion-antigravity-ghl.md` — Andrés usa PIT para Antigravity↔GHL.

### Comparativa OAuth vs PIT

| Característica | OAuth 2.0 | Private Integrations |
|---|---|---|
| Caso de uso | Apps públicas / multi-tenant | Herramientas internas / subcuenta única |
| Complejidad | Media (lógica de refresh) | Baja (token estático generado por UI) |
| Plan requerido | Unlimited ($297/mo) | Cualquier plan |
| Tokens de Agencia | Requiere Agency Pro | No disponible a nivel Agencia |
| Seguridad | Máxima (tokens corta duración + scopes) | Alta (scopes limitados, rotar/expirar) |

---

## 5. Rate Limits — recap

> Cross-ref `03-arquitectura-tecnica-api-customfields-marketplace.md` sección 2.

| Tipo | Límite |
|---|---|
| **Burst** | 100 requests / 10 segundos |
| **Daily** | 200,000 requests / día por aplicación |

### Headers obligatorios para monitoreo

- `X-RateLimit-Limit-Daily`
- `X-RateLimit-Daily-Remaining`
- `X-RateLimit-Interval-Milliseconds`
- `X-RateLimit-Max`
- `X-RateLimit-Remaining`

### Estrategia ante 429

> Implementar **backoff exponencial** ante errores 429. No reintentar inmediatamente.

---

## 6. Webhooks — payload real

### Capacidad del sistema

> Soporta **más de 50 eventos** (triggers) que pueden disparar webhooks.

> Cross-ref `04-manual-maestro-workflows-gpt5.md` para el catálogo MAESTRO de triggers (100+).

### Ejemplo de payload JSON (POST)

```json
{
  "contact_id": "GsqjTYJBXsI4jJLsESyM",
  "first_name": "Santiago",
  "last_name": "Ramirez",
  "full_name": "Santiago Ramirez",
  "email": "santiago.ramirez@daptatech.com",
  "phone": "+573003588802",
  "tags": "activar ia",
  "location": {
    "name": "Location Test",
    "id": "location_id_123"
  },
  "workflow": {
    "id": "workflow_001",
    "name": "Dapta IA Tag"
  }
}
```

Campos clave que envía GHL en cada webhook:
- `contact_id` — identifier único
- Datos básicos del contact (`first_name`, `last_name`, `full_name`, `email`, `phone`)
- `tags` — etiquetas aplicadas (string concatenado o array según versión)
- `location` — objeto con `name` y `id` del subaccount
- `workflow` — objeto con `id` y `name` del workflow que disparó

---

## 7. Company-based architecture — recap

> Cross-ref `05-reporte-maestro-ecosistema-ghl.md` sección 4 para detalle.

GHL evolucionó de **Contact-céntrico** → **Company-based** para soportar B2B:

- Action `Update Company or Associated Contact` actualiza simultáneamente a todos los stakeholders
- Útil para sincronizar nivel de plan, industria, account owner a todos los empleados de una cuenta corporativa

---

## 8. Custom Fields V2 — limitación crítica

> Cross-ref `03-arquitectura-tecnica-api-customfields-marketplace.md`.

### Tipología

- **Contact Fields** — persistentes al individuo
- **Opportunity Fields** — transaccionales al deal

### Limitación NUEVA destacada

> **No se pueden convertir entre tipos una vez creados.**

Si creás un campo `presupuesto` como NUMBER y después necesitás MONETARY → hay que crear uno nuevo + migrar data + retirar el viejo.

---

## 9. Workflow AI Builder — Clarifying Agent

> Feature **nueva** no cubierta antes en otras guías.

### Qué hace

> Capa de seguridad arquitectónica del AI Builder. Ante prompts **vagos** (ej. *"haz un seguimiento"*), **detiene la ejecución** y pide detalles críticos:
> - Disparador (trigger) específico
> - Canal de comunicación
> - Otros parámetros faltantes

> Esto evita que el AI Builder asuma incorrectamente y genere workflows mal armados.

### Implicación operativa

Cuando una skill genere prompts para el AI Builder (memoria `feedback_workflow_ai_builder_ghl.md` — patrón doble entrega), debe **siempre incluir trigger + canal + variables** para evitar que el Clarifying Agent corte y pida más info.

### Otros features del AI Builder Copilot (recap)

- **Live Streaming UI** — paso a paso visible
- **Conversational Memory** — contexto retenido en la sesión
- **Point and Edit** — Shift+drag para edición masiva

---

## 10. Knowledge Base — recap

> Cross-ref `05-reporte-maestro-ecosistema-ghl.md` sección 1 para detalle.

Highlights:
- Hasta **15 bases por Location**
- Parsing estructurado con jerarquía H1-H4
- Indexación en **< 60 segundos**
- PDF/DOC/DOCX soportados; imágenes ignoradas

> **Operativo**: si el cliente quiere maximizar precisión del bot, sus documentos deben tener estructura lógica de encabezados (H1-H4). La skill debe sugerir esto al cargar fuentes.

---

## 11. Casos de uso de alto impacto

| Caso | Descripción |
|---|---|
| **WhatsApp Flows como "mini-apps"** | tareas estructuradas (agendar cita) dentro del chat sin que el user salga |
| **Sync B2B con webhooks** | Contact Created → enriquecimiento de data vía IA → sync a ERPs externos |
| **Dashboards ROI** | endpoint Opportunities → Power BI / Google Sheets para atribución |
| **Onboarding multi-contact** | workflows Company-based asignan Account Owner + disparan welcome a todos los contactos corporativos |

---

## 12. Best practices implementación

| Práctica | Detalle |
|---|---|
| **Backoff exponencial** | siempre ante 429 |
| **Operaciones Batch** | endpoints `/batch` para crear/actualizar múltiples contactos en una llamada |
| **Tokens en server-side** | nunca exponer en frontend; usar env vars + vaults |
| **Validación de formatos KB** | docs con estructura H1-H4 para mejor RAG retrieval |

---

## Notas para skills

### Hallazgos NUEVOS

#### Skill `comercial-ghl` (Sprint 3 orquestadora)

1. **Plan check al onboarding — costo de integraciones**:
   - Si el cliente quiere **apps Marketplace o multi-tenant** → necesita **Unlimited Plan ($297/mo)** para OAuth 2.0
   - Si solo necesita **integración interna** → cualquier plan + Private Integrations
   - Documentar este costo en el output del onboarding

2. **Operaciones Batch** — la skill debe sugerir endpoints batch cuando el cliente vaya a crear masivamente contactos/oportunidades, para no pegar el daily limit de 200K req.

#### Skill `workflows-ghl` (Sprint 1)

3. **Clarifying Agent del AI Builder** — los prompts que genere la skill para el AI Builder deben **siempre** incluir:
   - Trigger explícito (ej. "Pipeline Stage Changed → Lead no responde")
   - Canal explícito (ej. "Send WhatsApp via API oficial")
   - Variables (`{{contact.first_name}}`, etc.)
   - SLA / timing si aplica
   
   Esto evita que el Clarifying Agent corte y pida más info al user. Coincide con tu memoria `feedback_workflow_ai_builder_ghl.md` (orden obligatorio de 10 pasos).

4. **Webhooks payload conocido** — si el cliente quiere integrar con ERP externo, la skill puede generar el shape esperado del payload basándose en el ejemplo de la sección 6.

#### Skill `custom-fields-ghl` (Sprint 2)

5. **Tipo NO convertible una vez creado** — la skill debe preguntar con cuidado el tipo final antes de crear. Si hay duda, sugerir empezar como **Single Line Text** (más flexible para migrar a otro tipo después con workflow).

#### Skill `knowledge-base-ghl` (Sprint 2)

6. **Estructura H1-H4 obligatoria** para PDFs/DOCX que carga el cliente. La skill debe generar un **template de documentación** que el cliente puede llenar con headers correctos para maximizar retrieval.

#### Skill futura `marketplace-app-ghl`

7. **Si Andrés decide construir una app pública en el Marketplace** (ej. para revenderla a otras agencias), el camino es OAuth 2.0 + Unlimited Plan + lógica de refresh + endpoints batch. Cross-ref con `feedback_alconsulting_future` (transición arquitecto + línea de productos OS).

### Recursos para listar al cliente

- Developer Slack Group (si el cliente tiene equipo técnico)
- Developer Council mensual (segundo viernes)
- Marketplace Docs (link al portal)

### Cross-references

- `01-conversation-ai-completa.md` — pricing modelos GPT
- `02-whatsapp-ecosystem-completo.md` — ecosistema completo WhatsApp
- `03-arquitectura-tecnica-api-customfields-marketplace.md` — API V2 + Custom Fields detalle + Marketplace Workflow Actions
- `04-manual-maestro-workflows-gpt5.md` — catálogo MAESTRO triggers/actions
- `05-reporte-maestro-ecosistema-ghl.md` — reporte transversal (KB, WhatsApp pricing, Workflows B2B, etc.)
- `curso-andres/02b-conexion-antigravity-ghl.md` — método PIT que usa Andrés
- `curso-andres/06-configuracion-bot-ia.md` — Bot Goals y AI Builder
