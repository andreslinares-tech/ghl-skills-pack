# Plantilla — Custom Values canónicos

> Memoria `feedback_custom_values_correo_salida.md`: Custom Values son a nivel **subaccount**, distintos a Custom Fields.
> Sintaxis: `{{custom_values.<nombre>}}`.

## Lista canónica obligatoria

Todo cliente nuevo debe tener estos Custom Values al onboarding (antes de armar workflows):

| Custom Value | Valor sugerido | Usado en |
|---|---|---|
| `correo_de_salida` | email del cliente para outbound | toda action `Send Email` (campo "Desde El Correo Electrónico") |
| `nombre_remitente` | nombre comercial o persona | actions Email, plantillas WhatsApp |
| `direccion_oficina` | dirección física | footer email, FAQ del bot |
| `link_calendario` | URL Calendly/calendar GHL | mensajes de agendamiento, plantillas Meta |
| `link_whatsapp` | wa.me link para CTA | emails con CTA a WhatsApp |
| `telefono_contacto` | teléfono general del negocio | bot prompts, footer email |
| `nombre_negocio` | nombre comercial completo | personalización mensajes, Bot Goals |
| `horario_atencion` | string operativo | bot prompts, FAQs, mensajes de fuera de horario |

## Custom Values opcionales según rubro

### Inmobiliaria
```
link_portal_propiedades       https://...washi.com/inmobiliaria-X
zonas_operacion               "Guayaquil, Quito, Manta"
licencia_profesional          "MAE-12345"
```

### Clínica
```
obras_sociales_aceptadas      "OSDE, Galeno, Swiss Medical, particular"
horarios_emergencia           "lunes a sábado 9-18hs"
profesional_principal         "Dra. Atena (M.N. 12345)"
```

### Multi-canal con responsables
```
link_calendario_responsable_1   URL Calendly responsable 1
link_calendario_responsable_2   URL Calendly responsable 2
```

## Cómo se cargan en GHL

`Configuración → Custom Values` (o `Settings → Custom Values`)

| Campo UI | Valor |
|---|---|
| **Nombre** | snake_case (ej. `correo_de_salida`) |
| **Valor** | el contenido (ej. `info@cliente.com`) |
| **Folder** | opcional, agrupar por contexto |

## Patrón obligatorio

> En **toda** action `Send Email` el campo **"Desde El Correo Electrónico"** debe ser `{{custom_values.correo_de_salida}}`. Nunca hardcoded.

> Memoria `feedback_custom_values_correo_salida.md` aplica a todos los workflows.

## Output esperado de la skill

`<proyecto>/SETUP proceso comercial/02-custom-fields-tags-values/custom-values.md` con:

```markdown
# Custom Values — {{cliente}}

| Custom Value | Valor a cargar | Usado en |
|---|---|---|
| correo_de_salida | info@{{cliente}}.com | wf-* |
| ... | ... | ... |
```

Listo para que el user copy-paste a GHL UI.
