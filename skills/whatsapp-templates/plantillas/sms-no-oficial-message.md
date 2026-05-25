# Plantilla — SMS / WhatsApp no oficial

> Memoria `feedback_merge_tags_sms_vs_whatsapp_api.md`: merge tags directos.
> Memoria `feedback_whatsapp_no_oficial_pricing.md`: $39/mes flat sin cobro por mensaje.

## Variables disponibles directamente

```
{{contact.first_name}}     {{contact.full_name}}     {{contact.email}}
{{contact.phone}}          {{contact.<custom_field>}}
{{custom_values.<X>}}      {{user.first_name}}
```

## Templates típicas

### Bienvenida

```
Hola {{contact.first_name}}, gracias por escribirnos a {{custom_values.nombre_negocio}} 👋

¿En qué te puedo ayudar hoy?
```

### Follow-up 2h

```
{{contact.first_name}}, ¿pudiste pensarlo?

Quedo atenta a tu respuesta para coordinar el siguiente paso 🙌
```

### Follow-up 24h (último)

```
{{contact.first_name}}, paso por última vez para no insistir.

Si querés retomar cuando puedas, escribime y vemos. ¡Saludos!
```

### Notificación interna a humano

```
Hola {{user.first_name}}, levantó la mano {{contact.full_name}} ({{contact.phone}}).

Motivo: {{contact.handoff_motivo}}.
Detalles: {{contact.tipo_tratamiento}}, {{contact.motivo_consulta}}.

Por favor contactalo.
```

### Confirmación post-handoff

```
¡Perfecto, {{contact.first_name}}!

En breve te contacta {{user.first_name}} para coordinar.
```

## Reglas

- ✅ Frases cortas (legibilidad celu)
- ✅ Una pregunta o CTA por mensaje
- ✅ Custom Values para datos del negocio (no hardcodear)
- ✅ Emojis con criterio
- ❌ Spam de emojis
- ❌ Bloques largos sin saltos

## Diferencias vs WhatsApp API

| | SMS / no oficial | WhatsApp API |
|---|---|---|
| Pre-aprobación | ❌ | ✅ Meta |
| Variables | merge tags directos | `{{1}}`, `{{2}}` posicionales |
| Cambios | instantáneos | re-aprobación 24-48h |
| Costo | $39/mes flat | $20/mes + por mensaje |
