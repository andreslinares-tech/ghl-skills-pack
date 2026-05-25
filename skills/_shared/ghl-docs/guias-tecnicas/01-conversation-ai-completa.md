# Guía Técnica Exhaustiva — Conversation AI

> **Tipo**: Guía sintética curada (no es transcripción del curso ni doc oficial pura).
> **Cobertura**: Configuración, Bot Goals, Triggers, Flow Builder, AI Actions, integración con Workflows, WhatsApp, A2P 10DLC, modelos y precios.
> **Procesado**: 2026-05-08

## 1. Configuración fundamental del bot

### Acceso y despliegue

`AI Agents → Conversation AI → Crear bot`

Arquitecturas preconfiguradas:
- **General Q&A** — resolución de dudas frecuentes y soporte
- **Appointment Booking** — gestión de calendarios y conversión de leads

### Bot Settings — parámetros operativos

| Parámetro | Definición |
|---|---|
| **Bot Status** | Off / Suggestive / **Auto-Pilot** |
| **Canales** | SMS, Instagram, Facebook, WhatsApp, Live Chat |
| **Max Messages** | cap de seguridad para prevenir bucles infinitos de tokens por sesión |
| **Wait Time before responding** | delay (segundos) para permitir ingesta de mensajes múltiples antes de procesar |

### Unique Conditions — protocolos de interrupción

| Condición | Disparador |
|---|---|
| **Stop Bot** | lenguaje vulgar o keywords compliance (ej. "STOP") |
| **Human Handover** | IA agota KB / user pide humano explícito → detiene bot + notifica operador |

---

## 2. Bot Goals — personalidad e intención

### Capa semántica

- **Perfil del Bot** — descriptores de tono (friendly, professional). Usar `{{ai.business_name}}` para anclar identidad corporativa
- **Descripción de Intención** — *North Star* de la conversación (ej. "Cualificar el presupuesto del cliente y agendar una consulta")
- **Appointment Options** — habilitar o restringir cancelación y reprogramación por parte del bot

> **Auto Followup** está catalogado como *Coming Soon* — permitirá al agente retomar hilos inactivos proactivamente.

---

## 3. Entrenamiento — Web Crawler y FAQ

### Web Crawler — niveles de profundidad

| Nivel | Alcance |
|---|---|
| **Exact URL** | una sola página/archivo |
| **All URLs with Path** | rastreo de directorios específicos (ej. `dominio.com/productos/*`) |
| **All URLs in Domain** | indexación completa del dominio raíz |

### Fuentes externas

- **Google Docs** — soporta documentos detallados con configuración "Anyone with the link" (Público)

### Escalabilidad — LÍMITE TÉCNICO

> **4,000 URLs por subcuenta** es el límite del sistema.

### Custom Bot Responses (FAQs)

Para respuestas de alta precisión, cargar manualmente Q&A. Además:

> El arquitecto puede refinar el modelo mediante el chat de prueba: las interacciones marcadas con **Thumbs-up/down** generan automáticamente entradas en la sección de entrenamiento para validación.

---

## 4. Arquitectura de Triggers — Always-On vs Smart

### Always-On Trigger

Infraestructura de conocimiento base — horarios, servicios generales, branding.

### Smart Triggers

Hasta **3 disparadores inteligentes adicionales** que se activan según intención detectada (ej. una objeción específica).

### Parámetros de control de flujo

| Parámetro | Rango | Función |
|---|---|---|
| **Priority** | 1-10 | precedencia ante colisión |
| **Sensitivity** | Low / Medium / High | umbral de confianza para romper el flujo y saltar al Smart Trigger |

> **Importante**: Smart Triggers reducen "workflow noise". Al gestionar cambios de contexto dentro del motor de IA, se evita la creación de lógicas If/Else complejas en el Workflow Builder estándar.

### LÍMITE TÉCNICO clave

> Tanto Always-On como cada Smart Trigger están limitados a un **máximo de 7 bases de conocimientos** asociadas.

---

## 5. Flow Builder — lógica visual

> Cross-ref doc oficial: `docs-oficiales/03-conversation-ai-flow-builder.md` cubre este tema en detalle.

### Trigger único y obligatorio

Solo **Chat Initiated** puede iniciar un flujo. No se puede arrancar mediante otros eventos.

### Interfaz de control

Identificable por las herramientas **Test Bot** y **Back to Conversation AI**.

### Mecanismo "Break Link"

Permite remover o redirigir paths manualmente — segmenta la conversación según condiciones detectadas y permite saltos no lineales.

---

## 6. Diccionario técnico de AI Actions

> Cross-ref `docs-oficiales/03-conversation-ai-flow-builder.md` para campos completos. Acá los puntos críticos no cubiertos.

### AI Capture Information (Qualify)

Parámetros críticos:
- **Objective** — descripción del dato (max 500 chars)
- **Response Example** — formato esperado (ej. "Specify USD currency: $#,###")
- **Additional Instructions** — guías ante fallos de entrada
- **Logic** — `Don't proceed if criteria not met` finaliza la sesión si el lead no cualifica

### Book Appointment

Bucle autónomo. El bot **no sale de esta acción** hasta lograr la reserva o detectar negativa explícita. Ramas: **Success** y **Error**.

### AI Splitter

> **Nodo invisible al usuario**. Analiza datos previos para decidir camino sin enviar mensajes adicionales.

### Transfer Bot

Mueve al contacto a un bot especializado con contexto distinto. **El contacto sale definitivamente** del flujo actual y no regresa salvo que se configure Transfer de vuelta.

### AI Message vs Custom Message

| Acción | Comportamiento | Uso |
|---|---|---|
| **AI Message** | generación dinámica con prompt + contexto | respuestas creativas/explicativas |
| **Custom Message** | texto literal estático | confirmaciones legales, datos técnicos fijos |

### End Conversation

> Cierra la sesión. **Permite Reactivación programada** tras lapso definido (horas/días) — el bot vuelve a atender al contacto en el futuro.

---

## 7. Integración en Workflows estándar

### Acción "Conversation AI" dentro de un workflow

Permite sobrescribir personalidad del bot con **Advanced Bot Configuration** para ese paso específico.

### Ramas automáticas generadas por default

| Rama | Cuándo dispara |
|---|---|
| **Time Out** | falta de respuesta |
| **No Condition Met** | la IA no clasificó la respuesta en las ramas custom |

### Parámetros de control

- **Skip if answered** — evita redundancia si el dato ya existe en el CRM
- Límites de respuesta por paso

---

## 8. Canales — ecosistema WhatsApp (sin voz)

> Cross-ref `guias-tecnicas/02-whatsapp-ecosystem-completo.md` (en este mismo directorio) para el detalle completo de WhatsApp.

Highlights:
- **WhatsApp Coexistence** — uso simultáneo de App Business móvil y CRM
- **WhatsApp Flows** — formularios interactivos nativos dentro del chat
- **Plantillas (Templates)** — obligatorias para iniciar fuera de la ventana de 24h, requieren pre-aprobación Meta

---

## 9. Cumplimiento A2P 10DLC (SMS USA)

Para SMS en USA, el cumplimiento A2P 10DLC es el pilar de entregabilidad.

### Consentimiento

- Formularios con **checkboxes opcionales y diferenciados** para marketing y no-marketing
- **Obligatorio** enlace a Política de Privacidad y Términos de Servicio

### Messaging Use Case

> La descripción registrada en el Trust Center debe coincidir **milimétricamente** con los mensajes de muestra generados por el bot. Si difiere, Meta puede rechazar la verificación.

### Costos de cumplimiento

| Concepto | Costo |
|---|---|
| **Tasa única de verificación de campaña** | $15.75 |

---

## 10. Modelos, tokens y precios

### Comparativa de modelos GPT-5 family

| Modelo | Context Window | Input (1M tokens) | Output (1M tokens) | Recomendación |
|---|---|---|---|---|
| **GPT-5** | 256k | $1.25 | $10.00 | análisis de documentos extensos |
| **GPT-5 Mini** | 128k | $0.25 | $2.00 | equilibrio costo/rendimiento |
| **GPT-5 Nano** | 64k | $0.05 | $0.40 | clasificación masiva, respuestas cortas |
| **GPT-5.1** | 128k | $1.25 | $10.00 | mayor seguimiento de instrucciones, tono cálido |

### Cálculo de tokens

> 1 token ≈ 4 caracteres. Email de 400 palabras (~2,000 chars) ≈ 500 tokens. En GPT-5 Mini, costo de input = $0.000125.

### Plan AI Employee Unlimited

> **$97/mes** — uso ilimitado de Conversation AI, Reviews AI, Content AI, Ask AI bajo *fair usage policy*.
>
> **Excluye**: Agent Studio, modelos especializados (DALL-E 3), servicios de voz.

---

## Notas para skills (cross-references)

### Conflicto con el curso de Andrés

| Tema | Curso Andrés (módulo 06) | Esta guía técnica | Decisión skill |
|---|---|---|---|
| Modelo recomendado | **GPT-4.1** ("el 5 repite") | GPT-5 family con precios | Skill `bot-pro` mantiene **GPT-4.1 default** por experiencia operativa de Andrés. Permitir override si el cliente prefiere GPT-5 Nano por costo |
| Pricing model | no menciona | Pay-per-use vs Plan Unlimited $97 | Skill debe preguntar al cliente: ¿plan Unlimited o pay-per-use? Cambia drásticamente el TCO |

### Validaciones de tus memorias

| Tu memoria | Validación |
|---|---|
| `feedback_bot_transfer_ghl.md` (Transfer Bot atómico, no workflow) | ✅ esta guía confirma "el contacto sale definitivamente del flujo actual" |
| `feedback_orquestador_sin_tags.md` (sin tags para derivar) | ✅ Smart Triggers reemplazan lógica If/Else con tags |
| `feedback_ghl_kb_api_unavailable.md` (sin API CRUD para KB) | ⚠️ esta guía no contradice — pero menciona Custom Bot Responses con thumbs up/down como mecanismo de auto-entrenamiento, que SÍ es API-managed indirectamente |

### Hallazgos nuevos para implementar en skills

1. **Límite 4,000 URLs/subcuenta** — la skill `knowledge-base-ghl` debe advertir cuando se intenta cargar > 4,000 URLs en Web Crawler.

2. **Límite 7 KBs por trigger** — la skill `bot-pro` debe contar las KBs por trigger y advertir si se acerca al límite (ej. en Propiedades Ecuador con 4 bots especialistas + 1 KB transversal compartida).

3. **3 Smart Triggers max** — confirma lo que ya estaba en `docs-oficiales/03-conversation-ai-flow-builder.md`. Para clientes con > 3 intents que requieren contextos distintos, sugerir AI Splitter en lugar de más Smart Triggers.

4. **Plan AI Employee Unlimited $97/mes** — variable crítica de pricing. La skill `comercial-ghl` debe preguntar si el cliente tiene este plan al iniciar — cambia las recomendaciones de modelo (con plan = GPT-5 sin penalizar costo, sin plan = GPT-5 Nano para tareas masivas).

5. **End Conversation con Reactivación programada** — feature útil para nurturing. Skill `bot-pro` puede sugerirla en bots de FAQ donde el lead no convirtió pero podría volver.

6. **AI Splitter invisible** — la skill debe documentar este nodo como herramienta de routing silencioso (a diferencia de un Custom Message que sí se ve).

7. **A2P 10DLC compliance** — solo aplica a SMS USA. La skill debe filtrar por país del cliente: si el cliente opera en USA y usa SMS, agregar fase de compliance al onboarding ($15.75 + Trust Center registration). Para Argentina/Ecuador no aplica.

8. **Skip if answered en Conversation AI step** — útil para evitar re-preguntar info que ya tenemos. Skill `bot-pro` debe sugerirlo en cada Capture Information action sobre fields que pueden venir pre-llenados.
