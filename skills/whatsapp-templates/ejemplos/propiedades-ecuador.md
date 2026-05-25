# Ejemplo: WhatsApp Propiedades Ecuador

> **Canal**: WhatsApp API oficial (Meta) | **País**: Ecuador | **Pricing**: $20/mes + costo por msg

## Plantillas Meta a crear

### `bienvenida_lead_inmobiliaria_es` (Utility)

```
Cuerpo:
  Hola {{1}}, gracias por tu interés en {{2}}.
  ¿Qué tipo de propiedad estás buscando? Casa, departamento, terreno, oficina...

Variables:
  {{1}} = contact.first_name
  {{2}} = custom_values.nombre_negocio
```

### `confirmacion_canal_compra_es` (Utility)

```
Cuerpo:
  ¡Perfecto, {{1}}! Te asignamos a {{2}}, especialista en compra/inversión.
  Te contactará en breve para coordinar.

Variables:
  {{1}} = contact.first_name
  {{2}} = custom_values.nombre_emilio
```

### `confirmacion_canal_captacion_es` (Utility)

```
Cuerpo:
  Hola {{1}}, gracias por considerarnos para vender tu propiedad.
  {{2}} te va a contactar para coordinar la visita y armar el plan de comercialización.

Variables:
  {{1}} = contact.first_name
  {{2}} = custom_values.nombre_katerin
```

### `follow_up_2h_es` (Utility)

```
Cuerpo:
  {{1}}, ¿pudiste revisar la info?
  Quedo atenta para coordinar el siguiente paso.

Variables:
  {{1}} = contact.first_name
```

### `recordatorio_visita_24h_es` (Utility)

```
Cuerpo:
  Hola {{1}}, te recordamos tu visita mañana a las {{2}} en {{3}}.
  Si necesitás reprogramar avisanos.

Variables:
  {{1}} = contact.first_name
  {{2}} = contact.visita_hora
  {{3}} = contact.propiedad_direccion
```

### `pedido_cedula_compra_es` (Utility)

```
Cuerpo:
  {{1}}, para coordinar la visita necesitamos validar identidad.
  ¿Podés enviarnos foto de tu cédula? Es solo para confirmar que sos comprador directo.

Variables:
  {{1}} = contact.first_name
```

### `requerimiento_match_es` (Marketing — solo si pauta)

```
Cuerpo:
  {{1}}, encontramos {{2}} que matchea con lo que buscabas.
  Mirá los detalles: {{3}}

Variables:
  {{1}} = contact.first_name
  {{2}} = contact.tipo_activo_buscado
  {{3}} = custom_values.link_portal_propiedades
```

## Mapeo en workflows

Cada action `Send WhatsApp` apunta a una plantilla y mapea variables:

```
Action: Send WhatsApp
  Template: bienvenida_lead_inmobiliaria_es
  Variables:
    {{1}} ← {{contact.first_name}}
    {{2}} ← {{custom_values.nombre_negocio}}
```

## Estimación de costos mensuales

```
WhatsApp API base:              $20 USD
Mensajes estimados (1000/mes mix Utility/Marketing):  ~$30 USD
Free Entry Point savings (Meta Ads):  -$20 USD
─────────────────────────────────────────────────────
Total WhatsApp:                  ~$30 USD/mes
```

## Pre-launch checklist

- [ ] Display Name aprobado por Meta
- [ ] Las 7 plantillas pre-aprobadas
- [ ] Trust Tiering: aceptar inicial 250 BIC/24h
- [ ] Conectar con FB Business si hay Click-to-WhatsApp ads
- [ ] Configurar Coexistence si el cliente quiere mantener app móvil
