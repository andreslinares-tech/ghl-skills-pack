# Módulo 07 — Emails en Workflows + Custom Values

> Anexo operativo del curso. Patrón de Andrés para configurar la action "Correo Electrónico" en GHL Workflows usando Custom Values.

## Email también es parte del stack comercial

Al igual que WhatsApp y SMS, **el email se implementa siempre** en proyectos comerciales. La action `Send Email` aparece en workflows de:
- Bienvenida
- Follow-up por etapa
- Notificación post-handoff
- Recordatorios pre-cita

---

## Concepto nuevo: Custom Values vs Custom Fields

> **CRÍTICO** entender la diferencia. Son cosas distintas que se ven parecidas.

| Tipo | Scope | Ejemplo | Sintaxis |
|---|---|---|---|
| **Custom Fields** | nivel **Contact** o **Opportunity** (data del registro individual) | `tipo_tratamiento`, `presupuesto` | `{{contact.tipo_tratamiento}}` |
| **Custom Values** | nivel **Subaccount** (constante global de la cuenta del cliente) | `correo_de_salida`, `direccion_oficina`, `link_calendario` | `{{custom_values.correo_de_salida}}` |

**Custom Values** son como variables de entorno del subaccount: no cambian por contacto, son constantes que centraliza el cliente y se referencian desde cualquier workflow, plantilla, mensaje o action.

---

## Patrón obligatorio: `{{custom_values.correo_de_salida}}`

> En **todos los clientes**, Andrés crea un Custom Value llamado `correo_de_salida` (o equivalente) con el email del que sale toda la comunicación.

### Por qué importa

- Si el cliente cambia el email de salida, **se cambia en un solo lugar** en lugar de editar cada workflow
- Mantiene consistencia entre canales
- Evita errores de copy-paste en cada action de Email

### Cómo se aplica en la action "Correo Electrónico"

| Campo (UI español) | Valor estándar |
|---|---|
| **Nombre De La Acción** | descriptivo (ej. *"bienvenida en analisis"*) |
| **Nombre Del Remitente** | (puede dejarse vacío — usa default del subaccount) |
| **Desde El Correo Electrónico** | **`{{custom_values.correo_de_salida}}`** ⭐ siempre así |
| **Cc / BCC** | opcional |
| **Asunto** | mensaje específico (puede usar `{{contact.first_name}}`, etc.) |
| **Preencabezado** | opcional, texto de preview que muestran algunos clientes de email |
| **Crear correo electrónico** | **Redacción rápida** (default) vs **Desde el Creador Inteligente** |

### Cuerpo del mensaje

- Editor rico con formato (negrita, cursiva, listas, color, alineación)
- Soporta `{{contact.first_name}}`, `{{contact.full_name}}`, etc.
- Botón **Escribir con AI** (purple) para generar texto con IA
- Soporta archivos adjuntos (`Añadir archivos adjuntos`)

### Configuraciones adicionales (opcionales)

| Toggle | Función |
|---|---|
| **Seguimiento de clics** | track de en qué links hizo clic, cuántas veces, quién |
| **Seguimiento UTM** | añade UTM params automáticos a todos los enlaces de la campaña |
| **Añadir etiquetas** | aplicar tags al contact según interacción con el email |

### Testing antes de publicar

Campo obligatorio: **Correos Electrónicos De Prueba** — enviar test antes de activar el workflow.

---

## Custom Values comunes en proyectos GHL

Según el cliente, suelen existir estos custom values:

| Custom Value | Uso típico |
|---|---|
| `correo_de_salida` | email remitente para todos los workflows |
| `nombre_remitente` | nombre que aparece en el "From" |
| `direccion_oficina` | dirección física en footer de email |
| `link_calendario` | URL del calendario para agendar |
| `link_whatsapp` | wa.me link para CTAs |
| `telefono_contacto` | teléfono general del negocio |
| `nombre_negocio` | nombre comercial (para personalización) |
| `horario_atencion` | string con horario operativo |

> La skill `comercial-ghl` (orquestadora) debe siempre crear estos custom values al onboarding del cliente, antes de cualquier workflow.

---

## Cómo se crean Custom Values en GHL

`Configuración → Custom Values` (o `Settings → Custom Values`)

| Campo | Detalle |
|---|---|
| **Nombre** | snake_case sin tildes (ej. `correo_de_salida`) |
| **Valor** | el contenido (ej. `info@cliente.com`) |
| **Folder** | opcional, agrupar custom values por contexto |

Una vez creado, se referencia con `{{custom_values.<nombre>}}` desde cualquier lugar (Email, SMS, WhatsApp, Bot prompts, otros workflows).

---

## Notas para skills

### Skill `workflows-ghl` (Sprint 1)

- **Cada vez que la skill genere una action `Send Email` en un workflow, el campo "Desde El Correo Electrónico" debe ser `{{custom_values.correo_de_salida}}`**, nunca un email hardcoded.
- Aplica también a notificaciones internas que se mandan por email (memoria `feedback_asignacion_inmediata_canal.md` menciona Internal Notifications).

### Skill `comercial-ghl` (Sprint 3)

- **Pre-requisito antes de cualquier workflow**: crear los custom values del subaccount. La orquestadora debe generar la lista canónica al onboarding y dejarla cargada.
- Sugerir al cliente esta lista de custom values comunes para que centralice todo desde el día 1.

### Skill `bot-pro` (existente)

- Los prompts de bot pueden usar `{{custom_values.<x>}}` también para anclar identidad. Cross-ref con `docs-oficiales/05-bot-goals-complete-guide.md` que menciona `{{ai.business_name}}` — son el mismo concepto: variables nivel subaccount que el bot inyecta.

### Cross-references

- `04-automatizaciones-etapas-pipeline.md` — workflows por etapa (incluye `Send Email` con asunto + cuerpo, ahora se entiende que el "from" debe ser custom value)
- `03-automatizacion-inicio-bot.md` — workflow de bienvenida (en SMS, también puede haber action de Email paralela)
- `guias-tecnicas/04-manual-maestro-workflows-gpt5.md` — catálogo de actions (Send Email)
- `docs-oficiales/05-bot-goals-complete-guide.md` — uso de merge fields tipo `{{ai.business_name}}` en Bot Goals
