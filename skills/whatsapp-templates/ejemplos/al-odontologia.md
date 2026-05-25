# Ejemplo: WhatsApp AL Odontología

> **Canal**: WhatsApp no oficial (SMS) | **País**: Argentina | **Pricing**: $39/mes flat

## Mensajes operativos

### Bienvenida (workflow 01)

```
Hola {{contact.first_name}}, soy Atena de la clínica 👋

¿En qué te puedo ayudar hoy? Limpieza, ortodoncia, blanqueamiento, urgencia...
```

### Follow-up 2h

```
{{contact.first_name}}, ¿pudiste pensarlo?

Quedo atenta a tu respuesta para coordinar el siguiente paso 🦷
```

### Follow-up 24h

```
{{contact.first_name}}, paso por última vez para no insistir.

Si querés retomar cuando puedas, escribime. ¡Saludos!
```

### Recordatorio turno 24h

```
Hola {{contact.first_name}}, te recordamos tu turno mañana a las {{contact.turno_hora}}.

Tratamiento: {{contact.tipo_tratamiento}}.

Te esperamos 🦷
```

### Recordatorio turno 2h

```
{{contact.first_name}}, te esperamos en 2 horas en la clínica. Cualquier cambio avisanos 🙌
```

### Confirmación post-handoff

```
¡Perfecto, {{contact.first_name}}! En breve te contacta Atena para coordinar tu turno.
```

### Notificación interna a Atena

```
📅 Handoff agendar: {{contact.full_name}} ({{contact.phone}}) quiere agendar.
Tratamiento: {{contact.tipo_tratamiento}}. Motivo: {{contact.motivo_consulta}}. Urgencia: {{contact.urgencia}}.
```

## Custom Values referenciados

```
{{custom_values.nombre_negocio}}     = AL Odontología
{{custom_values.telefono_contacto}}  = +54 299 ...
{{custom_values.direccion_oficina}}  = Av. ... Neuquén
{{custom_values.horario_atencion}}   = "Lunes a viernes 9-18hs"
```

## Migración futura a WhatsApp API

Si el cliente migra:
1. Aprobar Display Name con Meta
2. Crear plantillas Meta equivalentes (Utility): `bienvenida_lead_es`, `follow_up_2h_es`, `follow_up_24h_es`, `recordatorio_turno_24h_es`, etc.
3. Mapear `{{contact.X}}` → `{{N}}` posicional
4. Migrar workflows: `Send SMS` → `Send WhatsApp` con template
5. Pricing nuevo: $20/mes + ~$0.025/msg Utility (Argentina)
