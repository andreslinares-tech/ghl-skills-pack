# Guía Técnica Exhaustiva — Ecosistema WhatsApp

> **Tipo**: Guía sintética curada.
> **Cobertura**: API setup, Coexistence, Calling, Workflows, Flows, Trust Tiering, troubleshooting.
> **Procesado**: 2026-05-08

## 1. WhatsApp Business App vs Business Platform (API)

| Característica | WhatsApp Business App | WhatsApp Business Platform (API) |
|---|---|---|
| **Automatización** | limitada (respuestas rápidas/ausencia) | avanzada (Workflows, APIs, IA Conversacional) |
| **Multiusuario** | ❌ limitado a dispositivos vinculados | ✅ acceso ilimitado para equipos CRM |
| **Plantillas** | no disponibles | requisito obligatorio para iniciar chats fuera de ventana 24h |
| **Integración CRM** | ❌ aislada en el dispositivo | ✅ sincronización completa nativa |

---

## 2. Métodos de configuración

### Método 1 — Coexistencia (App + API simultáneas)

> Permite usar la App móvil (estados, grupos, catálogo) Y el CRM (automatización) sobre el mismo número.

`Settings → WhatsApp → Connect your WhatsApp → Connect a WhatsApp Business App`

Pasos:
1. Ingresar el número activo en la App móvil
2. Verificar detalles de la cuenta WABA
3. Seleccionar import de contactos e historial (hasta 6 meses)
4. **Actualizar App móvil a v2.24.17+**
5. Buscar mensaje oficial de Facebook Business en la App
6. Escanear QR generado por el CRM
7. Confirmar sincronización
8. Click **Finish**

### Método 2 — Conectar número nuevo

> Pre-requisito: comprar número de **LeadConnector (LC)** y configurar reenvío de llamadas antes.

`Settings → WhatsApp → Create a new WhatsApp business account`

Pasos clave:
1. **Continue with Facebook** + login con cuenta comercial
2. Completar info comercial (nombre, sitio web, país)
3. **Create WhatsApp Business Account**
4. **Add Phone Number** dentro del CRM
5. Elegir verificación: **SMS o Llamada**
6. Si SMS: recuperar OTP en pestaña **Conversations**. Si llamada: contestar el reenvío
7. Ingresar OTP de 6 dígitos

### Método 3 — Migración desde BSP externo

Para números que ya operan en API mediante otros providers.

`Settings → WhatsApp → Migrating from an existing BSP`

Pasos clave:
1. Seleccionar activos comerciales (WABA + número)
2. Confirmar info comercial
3. Ingresar número a migrar (debe estar activo para recibir código)
4. Recibir OTP por SMS o Voz
5. Confirmar detalles de migración
6. **Finish** — el número opera bajo WABA de LeadConnector

### Restricciones críticas

| Restricción | Detalle |
|---|---|
| **Unicidad** | fuera del modo Coexistencia, un número no puede estar activo en App estándar — Meta rechaza con "número ya registrado" |
| **Irreversibilidad** | una vez en Business Platform (API), el número **no puede volver** a la App móvil estándar |
| **Límite WABA** | inicial: **2 números por cuenta comercial (WABA)** |

---

## 3. WhatsApp Coexistence — operación dual

### Requisitos técnicos obligatorios

- **Versión App**: v2.24.17+
- **Exclusiones geográficas**: Nigeria y Sudáfrica no compatibles
- **Vínculo social**: obligatorio vincular página de Facebook a la App antes de integrar
- **Re-instalación**: si previamente integraste con LeadConnector, eliminar WABA antiguo en Meta y reinstalar la App antes de habilitar Coexistence

### Sincronización

- **Hasta 6 meses** de chats + todos los contactos
- **4-6 horas** de proceso inicial
- App debe permanecer abierta y conectada durante todo el sync

### Cambios en la App móvil post-Coexistence

| Función | Estado tras Coexistence |
|---|---|
| Chats individuales | ✅ soportados; pero edición/borrado de mensajes se desactiva |
| Chats de grupo | ✅ soportados en App pero **NO se sincronizan con CRM** |
| Mensajes temporales | ❌ se desactivan automáticamente |
| Broadcast Lists | ⚠️ solo lectura, no se pueden crear nuevas |
| Ubicación en vivo | ❌ desactivada para chats individuales |
| Catálogo, etiquetas, perfil | ✅ se mantienen solo en la App (no se sincroniza) |

---

## 4. WhatsApp Calling — voz inbound y outbound

### Lógica de permisos de usuario

| Tipo | Duración |
|---|---|
| **Temporal** | 168 horas (7 días) tras aprobación |
| **Permanente** | indefinido hasta que el user lo revoque manualmente |
| **Activación por inbound** | si el cliente llama primero, permiso temporal automático |
| **Advertencia** | tras **2 llamadas consecutivas sin respuesta**, Meta envía mensaje de sistema preguntando si mantener permiso |
| **Revocación automática** | tras **4 llamadas consecutivas sin respuesta**, permiso se revoca |

### Configuración de llamadas salientes (BIC)

`Settings → WhatsApp → Calling → Allow Voice Calls`

1. Habilitar Allow Voice Calls
2. Configurar **Ring WhatsApp Calls To** — usuarios primarios y respaldo
3. Crear plantilla en WhatsApp Templates con botón CTA tipo **WhatsApp Call Permissions**

### Disponibilidad

> Las llamadas iniciadas por el negocio (BIC) **NO** están soportadas para:
> - USA, Canadá (+1)
> - Turquía (+90)
> - Egipto (+20)
> - Vietnam (+84)
> - Nigeria (+234)

### Estructura de costos

| Tipo | Costo |
|---|---|
| **Inbound (UIC)** | gratuitas |
| **Outbound (BIC)** | cobro por minuto en pulsos de 6 segundos |

Tarifas de ejemplo (USD/min):
| País | Tarifa |
|---|---|
| México | $0.0099 |
| España | $0.0135 |
| India | $0.0056 |
| Brasil | $0.0113 |

---

## 5. Automatización y Workflows de WhatsApp

### Configuración técnica

| Componente | Setup |
|---|---|
| **Trigger Customer Replied** | filtro obligatorio: `Reply Channel: WhatsApp` |
| **Action Wait for Contact Reply** | el campo **Reply To** debe configurarse explícitamente como **WhatsApp** |
| **Gestión DND** | flujo que detecta "STOP" → activa Do Not Disturb específico para canal WhatsApp |

### Smart Branches y fallback

Al usar WhatsApp Flows o plantillas con botones, se habilitan ramas inteligentes:

| Rama | Cuándo dispara |
|---|---|
| **Flow Completed** | solo cuando se completa flow interactivo |
| **Undelivered** | crítico para **Fallback a SMS** si WhatsApp falla |
| **Timeout** | si cliente no interactúa en tiempo definido |

---

## 6. Conversation AI + WhatsApp Flows

### Implementación de WhatsApp Flows

`Settings → WhatsApp → Flows`

1. **Creación** — nombre + vincular calendario de HighLevel
2. **Edición** — definir campos de captura (nombre, email, custom fields). Sistema genera preview del formulario nativo
3. **Publicación** — vincular a plantilla de mensaje con botón CTA

### IA Conversacional + handover

Al usar acción **Conversation AI** dentro de un Workflow:

| Condición | Acción |
|---|---|
| **Human Handover** | bot se detiene + notifica al equipo si no conoce respuesta o user pide humano |
| **Stop Bot** | gatillo de seguridad ante lenguaje vulgar / "stop" |

### Entrenamiento

- **Web Crawler** — absorber datos de dominios o Google Docs (deben ser públicos)

---

## 7. Reglas técnicas, límites y facturación

### Messaging Limits — Trust Tiering

> Meta limita inicialmente a nuevos negocios a **250 conversaciones iniciadas por el negocio (BIC)** en 24h.

> **Pro-tip**: el aumento a 1,000 conversaciones es **automático**. Meta analiza calidad de plantillas + volumen durante 30 días — si > 1,000 mensajes con alta calificación, el límite sube sin intervención.

### Ventana de 72h (Free Entry Point)

Conversaciones iniciadas desde:
- **Anuncios "Click to WhatsApp"**
- **Botones CTA en Facebook**

→ son **gratuitas durante 72 horas**, permitiendo enviar texto libre + plantillas sin costo.

### Precios de modelos de IA (recap)

| Modelo | Input (1M) | Output (1M) | Uso |
|---|---|---|---|
| GPT-5 Nano | $0.05 | $0.40 | clasificación + respuestas cortas |
| GPT-5 Mini | $0.25 | $2.00 | redacción emails y chats generales |
| GPT-5 | $1.25 | $10.00 | análisis documentos complejos |
| GPT-4o Mini | $0.15 | - | respuesta rápida y económica |

> Cross-ref `01-conversation-ai-completa.md` sección 10 para tabla completa.

---

## 8. Administración y troubleshooting

### Diagnóstico de cuenta

`Settings → WhatsApp`:
- **Status** — Connected / requiere re-autenticación
- **Estadísticas 7 días** — % de entrega. Bajo = número reportado spam o plantillas baja calidad

### Diferencia crítica: Disconnect vs Cancel

| Acción | Efecto |
|---|---|
| **Disconnect** | desconexión temporal — mantiene suscripción activa y activos (WABA/Números) intactos |
| **Cancel Subscription** | eliminación definitiva — cesa funcionalidad WhatsApp + facturación |

### Errores comunes

| Error | Causa | Solución |
|---|---|---|
| Límite de números alcanzado | 2 números por WABA inicial | solicitar a Meta tras demostrar uso legítimo |
| Número no elegible | bloqueos de seguridad Meta o reenvío de llamadas LC fallando | revisar reenvío + verificar elegibilidad |

---

## Notas para skills

### Validaciones de tus memorias

| Tu memoria | Validación |
|---|---|
| `feedback_whatsapp_api_oficial.md` (preguntar al iniciar todo proyecto si usa API oficial) | ✅ esta guía confirma que la elección WhatsApp App vs API cambia toda la arquitectura |
| `feedback_workflow_ai_builder_ghl.md` (orden obligatorio de 10 pasos en prompts AI Builder) | ⚠️ esta guía agrega quirks: filtro `Reply Channel: WhatsApp` y campo `Reply To` explícito en Wait — debe estar en el orden de pasos |

### Hallazgos críticos para implementar en skills

#### Skill `whatsapp-templates` (Sprint 2)

1. **3 métodos de integración** — la skill debe preguntar cuál se usa al onboarding:
   - Coexistencia (App + API simultáneas)
   - Número nuevo LC
   - Migración BSP

   El método elegido cambia las instrucciones de setup y los pre-requisitos.

2. **Trust Tiering inicial 250 BIC/24h** — la skill debe advertir al cliente que los primeros 30 días tienen este límite. Si el cliente espera mayor volumen, planificar:
   - Plantillas de calidad alta
   - Distribuir el volumen
   - Esperar el upgrade automático

3. **Ventana 72h gratuita (Click to WhatsApp ads)** — relevante para clientes que pautan en Meta Ads. La skill debe sugerir aprovechar esta ventana en los primeros 3 días para nurturing sin costo.

4. **Costos voz por país** — la skill `whatsapp-templates` debería incluir una calculadora de costos según el país del cliente (México, España, Argentina, etc.).

5. **Restricción WhatsApp Calling** — la skill debe filtrar: si el cliente está en USA, Canadá, Turquía, Egipto, Vietnam o Nigeria, BIC outbound NO está disponible. Solo inbound.

#### Skill `workflows-ghl` (Sprint 1)

6. **Quirk Reply To explícito** — al generar workflows de WhatsApp con Wait for Contact Reply, la skill debe siempre setear `Reply To: WhatsApp` explícito (no dejarlo default). Es un footgun común.

7. **Smart Branches: Undelivered → Fallback SMS** — patrón crítico para clientes con audiencia mixta (algunos no usan WhatsApp). La skill debe sugerir este branch en todo flujo que envíe WhatsApp.

8. **DND por canal** — la skill debe siempre incluir un workflow de "STOP detection → DND WhatsApp" como compliance básico.

#### Skill `comercial-ghl` (Sprint 3 orquestadora)

9. **Onboarding pregunta crítica al inicio**:
   - País del cliente (define si SMS A2P 10DLC aplica + si BIC voice está disponible)
   - WhatsApp method (Coexistence / Nuevo / BSP migration)
   - Volumen esperado (define si Trust Tiering inicial 250 será bottleneck)
   - Pauta en Meta Ads (define si aprovecha ventana 72h gratuita)

10. **Coexistence sync de 4-6 horas** — la skill debe documentar al cliente que el go-live no es instantáneo si elige Coexistencia. Planificar ventana de mantenimiento.

#### Skill `knowledge-base-ghl` (Sprint 2)

11. **Web Crawler con Google Docs** — los docs deben ser **públicos (Anyone with the link)**. La skill debe siempre advertir esta config porque es la causa más común de "no entrenó nada".

#### Cross-ref doc oficial

- `docs-oficiales/02-workflow-ai-assistant.md` para Workflow AI Builder
- `docs-oficiales/04-knowledge-base-overview.md` para tipos de fuentes (Web Crawler, FAQ, Tables, Rich Text, File Upload)
- `01-conversation-ai-completa.md` (esta misma carpeta) para Bot Goals + AI Actions + pricing
