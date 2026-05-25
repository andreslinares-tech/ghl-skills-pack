# Módulo 08 — Mensajes: SMS vs WhatsApp API (merge tags)

> Patrón crítico de Andrés. Diferencia entre cómo se construyen mensajes en SMS (WhatsApp no oficial) vs WhatsApp API oficial (Meta).

## La distinción clave

> **NO se construyen igual.** Si la skill genera un mensaje sin diferenciar el canal, va a fallar en uno de los dos.

| Canal | Estrategia | Variables |
|---|---|---|
| **SMS** (WhatsApp no oficial) | mensaje completo escrito directamente con merge tags | `{{contact.first_name}}`, `{{custom_values.X}}`, `{{contact.<custom_field>}}` |
| **WhatsApp API oficial** (Meta) | plantilla pre-aprobada con variables posicionales numeradas | `{{1}}`, `{{2}}`, `{{3}}` mapeadas en el workflow |

---

## SMS / WhatsApp no oficial — formato

### Cómo se ve el editor

UI: campo **MENSAJE** con toolbar (tag, lightning, undo, redo) + botón **Escribir con IA** (purple).

### Ejemplo real (Inmobiliaria — bienvenida lead nuevo)

```
Hola {{contact.first_name}}, ¿Cómo estás? 👋

Vi que completaste nuestro formulario por una casa en venta. Te dejo un audio para avanzar contigo 👇
```

→ 148 caracteres | 23 palabras

### Variables disponibles directamente

| Variable | Reemplaza con |
|---|---|
| `{{contact.first_name}}` | nombre del lead |
| `{{contact.full_name}}` | nombre completo |
| `{{contact.email}}` | email |
| `{{contact.phone}}` | teléfono |
| `{{contact.<custom_field>}}` | cualquier custom field del contact |
| `{{custom_values.<x>}}` | custom values del subaccount (memoria `feedback_custom_values_correo_salida.md`) |
| `{{user.first_name}}` | nombre del user asignado |

### Ventajas operativas

- Sin pre-aprobación de Meta
- Cambios al mensaje son instantáneos (no hay que re-aprobar)
- Soporta emojis, audio, imágenes libremente
- Variables se ven literales mientras editás (no hay que mapear posiciones)

---

## WhatsApp API oficial (Meta) — formato

### Cómo se ve el editor

Acción `Send WhatsApp` → seleccionar **plantilla pre-aprobada** del dropdown → mapear variables posicionales.

### Ejemplo equivalente (template Meta)

```
Hola {{1}}, ¿Cómo estás? 👋

Vi que completaste nuestro formulario por una casa en venta. Te dejo un audio para avanzar contigo 👇
```

> Las variables se ven como `{{1}}`, `{{2}}`, etc. (numeradas posicionalmente, NO con merge tag descriptivo).

### Mapeo en el workflow

Al elegir la template en la action, GHL muestra los slots numerados y hay que mapearlos:

| Slot | Mapeo |
|---|---|
| `{{1}}` | `{{contact.first_name}}` |
| `{{2}}` | `{{custom_values.nombre_negocio}}` |
| etc. | etc. |

### Workflow para crear plantillas

> Cross-ref `curso-andres/03-automatizacion-inicio-bot.md` sección "Cómo crear plantillas WhatsApp API"

`Configuración → WhatsApp → Plantillas`:
1. Nombre identifier
2. Categoría (Marketing / Utility / Authentication)
3. Idioma (Spanish)
4. Encabezado (opcional, Andrés lo quita)
5. Cuerpo con `{{1}}`, `{{2}}`, etc.
6. Variable name por slot (`contact name`, etc.)
7. Crear → Esperar aprobación de Meta

### Limitaciones

- ❌ Sin emojis libremente — riesgo de rechazo si Meta lo considera "spam"
- ❌ Cambios requieren re-aprobación de Meta (puede tardar 24-48h)
- ❌ Sin promoción/oferta sin categoría Marketing (más caro)
- ⚠️ Si la categoría es errónea → rechazo inmediato (memoria `feedback_whatsapp_api_oficial.md` y guía técnica `02-whatsapp-ecosystem-completo.md`)

---

## Diferencia operativa para la skill

### Caso A — cliente usa SMS (WhatsApp no oficial)

Output de la skill `workflows-ghl` para un workflow de bienvenida:

```
Action: Send SMS
  Mensaje:
    Hola {{contact.first_name}}, ¿Cómo estás? 👋

    Vi que completaste nuestro formulario por una casa en venta.
    Te dejo un audio para avanzar contigo 👇
```

→ El usuario lo pega tal cual en el editor de la action en GHL.

### Caso B — cliente usa WhatsApp API oficial

Output de la skill DEBE ser **doble**:

#### 1. Plantilla Meta (para crear primero en Settings)

```
Nombre: bienvenida_lead_inmobiliaria
Categoría: Marketing
Idioma: Spanish
Encabezado: (vacío)
Cuerpo:
  Hola {{1}}, ¿Cómo estás? 👋

  Vi que completaste nuestro formulario por una casa en venta.
  Te dejo un audio para avanzar contigo 👇

Variables:
  {{1}} = contact.first_name
```

→ Pegar en Settings → WhatsApp → Plantillas → esperar aprobación.

#### 2. Workflow action

```
Action: Send WhatsApp
  Template: bienvenida_lead_inmobiliaria
  Variables:
    {{1}} ← {{contact.first_name}}
```

→ Configurar en el workflow después que Meta aprueba la template.

---

## Validación contra memorias del usuario

| Memoria | Confirmación |
|---|---|
| `feedback_whatsapp_api_oficial.md` | ✅ ya menciona anexar bloque "Plantilla WhatsApp API" después del prompt de cada WF saliente — coincide con este patrón de doble entrega |
| `feedback_workflow_ai_builder_ghl.md` | ✅ patrón de doble entrega para WFs aplicado al canal: cuando es WhatsApp API, hay que generar template + workflow action separados |

---

## Notas para skills

### Skill `workflows-ghl` (Sprint 1)

- **Pregunta crítica al inicio**: ¿el cliente usa SMS (WhatsApp no oficial) o WhatsApp API oficial?
- Si SMS → mensajes con merge tags directos (`{{contact.first_name}}`)
- Si API → entrega DOBLE: plantilla Meta con `{{1}}`, `{{2}}` + action workflow con mapeo

### Skill `whatsapp-templates` (Sprint 2)

- Generar bloques de plantillas Meta listas para pegar en Settings → WhatsApp → Plantillas
- Cada plantilla con: nombre, categoría, idioma, cuerpo con `{{1}}`+, mapeo de variables a contact fields
- Validar que el body no tenga elementos riesgosos (frases promocionales sin categoría Marketing, emojis excesivos)

### Skill `comercial-ghl` (Sprint 3)

- Pregunta del onboarding: canal de mensajería (SMS / WhatsApp API / ambos)
- Si ambos: la skill debe generar workflows duales — mismos triggers, distintas actions según canal disponible
- Documentar en el INDEX maestro qué workflows son SMS-only, qué son API-only, cuáles son híbridos

### Cross-references

- `03-automatizacion-inicio-bot.md` — flujo de inicio con SMS/WhatsApp
- `07-emails-y-custom-values.md` — Custom Values + merge tags en email
- `guias-tecnicas/02-whatsapp-ecosystem-completo.md` — proceso completo Meta
- `guias-tecnicas/05-reporte-maestro-ecosistema-ghl.md` — comparativa pricing $20 API vs $39 no oficial
