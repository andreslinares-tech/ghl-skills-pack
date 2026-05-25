# Plantilla — Meta Template (WhatsApp API oficial)

> Memoria `feedback_whatsapp_api_oficial.md`: bloque que se anexa después del prompt de cada WF saliente.

## Formato canónico

```
Plantilla WhatsApp API — Meta
═════════════════════════════════════════════
Nombre:         <nombre_snake_case>_es
Categoría:      Marketing | Utility | Authentication
Idioma:         Spanish
Encabezado:     (vacío — Andrés siempre lo quita)

Cuerpo:
  <texto con variables {{1}}, {{2}}>

Pie:            (opcional)

Botones:        (opcional — Quick Reply / URL / Phone)

Variables:
  {{1}} = {{contact.first_name}}
  {{2}} = {{custom_values.nombre_negocio}}
═════════════════════════════════════════════
```

## Categorías Meta

| Categoría | Cuándo usar | Costo |
|---|---|---|
| **Utility** | Confirmaciones, recordatorios, status, follow-up de servicio | Más barata |
| **Marketing** | Promociones, reactivación, contenido comercial | Más cara |
| **Authentication** | OTPs, códigos de verificación | Especial |

⚠️ Categoría errónea = rechazo inmediato Meta.

## Reglas de redacción

- Texto profesional (sin "OFERTA!!!")
- Variables con propósito claro
- CTA explícita al final
- ❌ Sin links acortados (bit.ly)
- ❌ Sin mayúsculas excesivas

## Templates típicas

### `bienvenida_lead_es` (Utility)

```
Cuerpo:
  Hola {{1}}, gracias por tu interés en {{2}}.
  ¿En qué puedo ayudarte hoy?

Variables:
  {{1}} = contact.first_name
  {{2}} = custom_values.nombre_negocio
```

### `follow_up_2h_es` (Utility)

```
Cuerpo:
  {{1}}, ¿pudiste revisar la info?
  Quedo atenta para coordinar el siguiente paso.

Variables:
  {{1}} = contact.first_name
```

### `recordatorio_cita_24h_es` (Utility)

```
Cuerpo:
  Hola {{1}}, te recordamos tu turno mañana a las {{2}}.
  Te esperamos en {{3}}.

Variables:
  {{1}} = contact.first_name
  {{2}} = contact.turno_hora
  {{3}} = custom_values.direccion_oficina
```

## Trust Tiering + Free Entry Point

- Inicial 250 BIC/24h, automático sube a 1000 tras 30 días con calidad alta
- Click-to-WhatsApp Ads = 72h gratuitas post-click (aprovechar para nurturing)
