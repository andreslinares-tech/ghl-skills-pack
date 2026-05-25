# Módulo 02 — Campos Personalizados (Custom Fields)

> Transcripción del curso. Cómo Andrés carga los custom fields en GHL.
> Continúa después del pipeline.

## Recap del orden

```
✅ Pipeline (módulo 01)
→  Campos Personalizados (este módulo)
→  Automatizaciones
→  Bot
```

> *"Esto no es un capricho, esto sí es una lógica estructural para que ustedes siempre tengan toda la información acorde."*

---

## Qué es un campo personalizado

Concepto desde programación: **un campo es una variable**, un lugar donde se almacena información.

> *"Por ejemplo un campo nombre, y nombre es Andrés. Yo cuando completo un formulario se guarda en el campo nombre y me guarda a mí como Andrés. Mi número de teléfono, mi correo electrónico se guardan en campos que en GHL se llaman **custom fields** o en español **campos personalizados**."*

---

## Navegación

`Configuración → Campos Personalizados`

## Regla de oro: TODO en carpetas

> *"Siempre se cargan todo en carpetas."*

Aunque el proyecto sea simple, **siempre crear al menos una carpeta** por bot o por contexto. Para proyectos complejos, varias carpetas (una por bot).

### Ejemplo en AL Odontología

```
📁 Información del bot
   - tipo_tratamiento (texto, una sola línea)
   - motivo_consulta (texto, una sola línea)
   - urgencia (texto, una sola línea)
   - ...
```

### Por qué carpetas

- Organización visual cuando hay 20-50 campos
- Permite agrupar campos del mismo bot (memoria `feedback_bot_custom_fields_text.md`)
- Facilita debugging cuando un campo no se llena

---

## Regla de oro #2: TODOS los campos son TEXT

> *"Acá todos los campos son de textos porque los va a manejar el bot."*

Cuando los campos los va a llenar un bot de Conversation AI:
- ✅ Tipo: **Single line text** (una sola línea)
- ❌ NO usar: dropdowns, checkboxes, multi-line, dates, etc.

### Por qué

Los bots V2 (Bot Goals + Add Contact Info action) llenan los campos como texto libre. Si el campo es un dropdown con valores fijos, el bot puede generar variantes que no matcheen y el campo quedaría vacío.

> Esto coincide con la doc oficial: `Add Contact Info` action tiene un field **Output Example** justamente para guiar al bot al formato del TEXT — funciona porque el destino es libre.

---

## Cómo cargarlos manualmente

1. Click **Añadir campo**
2. Seleccionar tipo: **Single line** (una sola línea)
3. Nombre del campo (ej. `tipo_tratamiento`)
4. Guardar
5. Repetir

> *"Ahora, acá porque son poquitos, ustedes los pueden ir cargando manualmente."*

Para 5-10 campos es viable manual. Para 20-50+ campos, ver el **módulo de conexión Antigravity** (`02b-conexion-antigravity-ghl.md`) para automatizar.

---

## Naming convention

El curso no impone un naming explícito, pero del ejemplo se infiere:
- Snake_case: `tipo_tratamiento`, `motivo_consulta`
- Sin tildes ni espacios
- Descriptivo del contenido

---

## Notas para skills

- **Skill `custom-fields-ghl`** debe generar siempre dos cosas:
  1. **Documentación markdown** del schema (lista de campos por carpeta, tipo, descripción, output example)
  2. **Comandos para Antigravity/MCP** que lo carguen vía API (ver `02b-conexion-antigravity-ghl.md`)
- **Memoria `feedback_bot_custom_fields_text.md`** ✅ confirmada por el curso: TEXT + carpeta por bot.
- **Memoria `feedback_ghl_add_contact_info_format.md`** — la skill debe siempre incluir el **Output Example** para cada custom field, porque es lo que guía al bot.
- **Carpeta-por-bot pattern**: en proyectos como Propiedades Ecuador (4 bots), debe haber:
  ```
  📁 Bot Orquestador
  📁 Bot Compra
  📁 Bot Captación
  📁 Bot Alianza
  📁 Bot Requerimiento
  📁 Datos transversales (compartidos entre bots)
  ```
- **Filtros de reporte se hacen con tags, no con CFs** (memoria `feedback_bot_custom_fields_text.md`). Esta es una regla derivada de "todos TEXT": como no hay enums controlados en CFs, los filtros precisos los hacen los tags.
