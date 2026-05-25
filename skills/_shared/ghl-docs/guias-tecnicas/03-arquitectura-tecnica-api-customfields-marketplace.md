# Guía Técnica — API V2, Custom Fields y Marketplace Actions

> **Tipo**: Guía sintética curada.
> **Cobertura**: Autenticación, rate limits, SDKs, Custom Fields V2 (schema + uniques), Marketplace Workflow Actions.
> **Procesado**: 2026-05-08

## 1. API V2 — autenticación

### Métodos de autenticación

| Método | Contexto | Token |
|---|---|---|
| **OAuth 2.0** | apps públicas Marketplace + acceso multi-ubicación con consentimiento | Access Token (JWT) |
| **Private Integration Tokens (PIT)** | herramientas internas de subcuenta + scripts locales sin flujo de consentimiento | Bearer token |

> Cross-ref `curso-andres/02b-conexion-antigravity-ghl.md` — Andrés usa PIT para su integración Antigravity↔GHL.

### Diferenciación por plan

| Plan | Acceso |
|---|---|
| **Starter / Unlimited** | endpoints básicos + Private Tokens |
| **Agency Pro** | Agency API Keys + acceso exclusivo a futuros endpoints OAuth 2.0 |

---

## 2. Rate Limits y monitoreo

### Límites por recurso (Location o Company)

| Tipo | Límite |
|---|---|
| **Burst** | 100 requests / 10 segundos |
| **Daily** | 200,000 requests / 24 horas |

### Headers de respuesta para monitoreo

| Header | Descripción |
|---|---|
| `X-RateLimit-Limit-Daily` | máximo daily |
| `X-RateLimit-Daily-Remaining` | requests restantes en el ciclo |
| `X-RateLimit-Interval-Milliseconds` | ventana de cálculo del burst |
| `X-RateLimit-Max` | máximo del burst |
| `X-RateLimit-Remaining` | restantes en burst actual |

### Error 429 — Too Many Requests

Implementar exponential backoff cuando se aproxima al límite.

---

## 3. Recursos para developers

| Recurso | Detalle |
|---|---|
| **SDKs** | Python y PHP oficiales |
| **Comunidad** | Slack oficial + Developer Council mensual |
| **GitHub** | reportes de discrepancias + sugerencias de endpoints |
| **Bug reports** | portal de soporte para developers |

---

## 4. Custom Fields V2 — arquitectura

### Tipología de objetos — CRÍTICO

> **Contact Custom Fields ≠ Opportunity Custom Fields**. NO son intercambiables.

| Tipo | Vinculación | Visibilidad | Uso |
|---|---|---|---|
| **Contact CF** | identidad persistente del contacto | en todos lados | personalización de comunicaciones, segmentación Smart Lists |
| **Opportunity CF** | proceso comercial específico | solo en registro de oportunidad | reportes de pipeline, gestión de ventas |

### Folders

Segmentan visualmente el layout del registro. Cross-ref `curso-andres/02-custom-fields.md` — Andrés siempre usa carpetas por bot.

### Payload JSON para creación vía API

Endpoint: `locations/customFields.write`

```json
{
  "name": "Presupuesto Estimado",
  "dataType": "NUMBER",
  "placeholder": "Ingrese valor en USD",
  "position": 0,
  "model": "opportunity",
  "textBoxListOptions": []
}
```

Campos clave:
- `dataType` — tipo del campo (TEXT, NUMBER, DATE, etc.)
- `model` — `contact` u `opportunity`
- `textBoxListOptions` — para dropdowns

### Unique Fields — reglas de integridad

Para prevenir duplicidad de registros clave:

| Atributo | Detalle |
|---|---|
| **Tipos soportados** | Single Line Text, Multi Line Text, Number, Phone |
| **Límite** | 10 campos únicos por objeto por subcuenta |
| **Restricción de degradación** | convertir único → no-único es **IRREVERSIBLE** |
| **Bloqueo** | el sistema rechaza duplicados en UI, Forms, Workflows y API |

> Tu memoria `feedback_bot_custom_fields_text.md` dice que CFs llenados por bot van como TEXT (Single Line). Si querés evitar duplicados de teléfono o email entre contactos, podés marcarlos como **únicos**. Pero cuidado: irreversible.

### Limitación de tamaño — 16 KB

> Los campos personalizados de texto tienen un límite de **16 KB**. Para datos extensos (ej. transcripciones de llamadas), GHL usa URL segura o inserta en notas del contacto.

> Esto impacta tu skill `bot-pro` cuando defina CFs como `motivo_consulta` o `briefing_completo` — si el bot resume conversaciones largas, podría exceder.

---

## 5. Marketplace Workflow Actions

> Sirven para extender el Workflow Builder con acciones custom que llaman APIs externas.

### Definición de acción

- **Key** inmutable (identifier único)
- Nombre, ícono, descripción

### Tipos de campo del formulario de configuración

| Tipo | Función |
|---|---|
| **String / Textarea** | texto plano o multilínea |
| **Numerical** | validación de tipos numéricos |
| **Select / Radio / MultiSelect** | opciones estáticas o referencias internas a módulos GHL |
| **Dynamic** | construcción de campos en runtime basada en respuesta de API POST. **Límite: uno por acción** |
| **Hidden** | captura metadatos del sistema (ej. `location_id`) sin exposición UI |

### Reglas de validación

3 métodos:
- **Pre-defined** — Email, URL, Handlebars
- **Regex** — patrones complejos
- **Arrow Function** — JavaScript que evalúa input y retorna boolean

### Lógica de ejecución

| Modo | Detalle |
|---|---|
| **Vía API (POST)** | endpoint externo |
| **Custom Code (JavaScript)** | output debe ser objeto o array |

### Multi-branch Feature

Permite bifurcación dinámica del flujo basada en `branchId` devuelto por la respuesta de la action.

### Pause Execution

> Detiene al contacto en la action. Se reanuda **solo tras recibir webhook de Resume**.

Útil para procesos asíncronos externos de larga duración (ej. esperar aprobación humana, esperar respuesta de un sistema legacy).

---

## Notas para skills

### Hallazgos críticos para implementar

#### Skill `custom-fields-ghl` (Sprint 2)

1. **Contact vs Opportunity CFs** — la skill debe siempre preguntar a qué objeto va cada campo. Tu curso (módulo 02) muestra ejemplos de Contact CFs (`tipo_tratamiento`, `motivo_consulta`) — son del bot, van a Contact. Pero campos como "presupuesto estimado", "valor de la oportunidad" deben ir a Opportunity.

2. **Payload JSON canónico** — la skill debe generar el JSON de creación vía API con los 6 campos requeridos: `name`, `dataType`, `placeholder`, `position`, `model`, `textBoxListOptions`. Útil cuando se invoca al MCP de GHL.

3. **Unique Fields para email/phone** — sugerir marcarlos como únicos a nivel de WABA si el cliente recibe leads por múltiples canales (evita duplicados). Advertir que es irreversible.

4. **16 KB límite** — la skill debe documentar este límite y sugerir CFs separados si el output esperado del bot es muy extenso (ej. `briefing_propiedad_zona`, `briefing_propiedad_presupuesto` en lugar de un solo `briefing` largo).

#### Skill `comercial-ghl` (Sprint 3)

5. **Plan check al onboarding** — preguntar al cliente si tiene Starter/Unlimited o Agency Pro. Cambia qué tipo de integración API se puede usar (PIT vs Agency API Keys).

6. **Rate limit awareness** — si la skill genera muchas operaciones masivas (ej. crear 50 CFs + 23 workflows + 4 bots), debe paginar/agrupar para no pegar el burst limit (100 req/10s).

#### Skill futura `marketplace-actions-ghl`

7. **Patrón Pause Execution + webhook Resume** — útil para integraciones con sistemas externos del cliente (ERPs, CRMs legacy). Documentar cuando aplique.

#### Cross-ref

- `curso-andres/02b-conexion-antigravity-ghl.md` — método PIT que ya usa Andrés
- `curso-andres/02-custom-fields.md` — patrón TEXT por bot + carpetas
- `docs-oficiales/06-bot-actions-add-contact-info.md` — Add Contact Info action solo actualiza campos vacíos (no overwrite) — esta limitación se cruza con Unique Fields
- `01-conversation-ai-completa.md` (esta carpeta) — pricing y plan AI Employee Unlimited
- `02-whatsapp-ecosystem-completo.md` (esta carpeta) — integración WhatsApp Business API
