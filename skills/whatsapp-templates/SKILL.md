---
name: whatsapp-templates
description: Genera plantillas de WhatsApp Business API oficial (Meta) y mensajes para WhatsApp no oficial (SMS) para clientes Go High Level. Diferencia formatos de variables - WhatsApp API usa posicionales {{1}}, {{2}} con mapeo a contact fields, SMS usa merge tags directos {{contact.first_name}}. Cubre creación de templates Meta (nombre, categoría Marketing/Utility/Authentication, idioma Spanish, encabezado, cuerpo, mapeo). Documenta pricing al cliente - WhatsApp API oficial $20 USD/mes (Andrés revende sobre $10 base GHL), no oficial $39 USD/mes flat. Calculadora de costos por país para WhatsApp Calling. Disparadores - "/whatsapp-templates", "armá las plantillas WhatsApp", "creá los mensajes SMS", "plantilla Meta para [cliente]", "templates WSP".
---

# whatsapp-templates

Skill para generar plantillas de WhatsApp API oficial y mensajes SMS para workflows GHL.

## Cuándo dispara

- Slash command: `/whatsapp-templates <Cliente>`
- Keywords: "armá las plantillas WhatsApp", "creá los mensajes SMS", "plantilla Meta", "templates WSP"
- Cuando el cliente está armando workflows que envían mensajes y necesita el lado de plantillas/messages

## Pre-requisitos

1. **Canal definido**: WhatsApp API oficial (Meta) / WhatsApp no oficial (SMS) / mixto
2. **Lista de mensajes a generar** desde los workflows (entrada bienvenida, follow-up, handoff, etc.)
3. Si WhatsApp API: Display Name aprobado por Meta
4. Si SMS USA: A2P 10DLC pre-registrado (memoria implícita en `feedback_whatsapp_api_oficial.md`)

## Inputs esperados

- País del cliente (define A2P 10DLC + restricciones BIC voice + tarifas)
- Canal elegido
- Volumen estimado (define si Trust Tiering 250 BIC/24h será bottleneck)
- Lista de mensajes desde los WFs

## Playbook paso a paso

### Paso 1 — Detectar canal y diferenciar formato

```
WhatsApp API oficial → variables {{1}}, {{2}} + mapeo
SMS / WhatsApp no oficial → merge tags directos {{contact.first_name}}, {{custom_values.X}}
Mixto → entregar AMBAS versiones por mensaje
```

### Paso 2 — Si WhatsApp API: catalogar plantillas Meta

Para cada mensaje que requiere plantilla Meta (iniciar fuera de ventana 24h):

| Campo de la plantilla | Valor |
|---|---|
| **Nombre** | snake_case identifier (ej. `bienvenida_lead_inmobiliaria`) |
| **Categoría** | Marketing / Utility / Authentication (Utility = más barata) |
| **Idioma** | Spanish (o región del cliente) |
| **Encabezado** | (Andrés siempre lo quita) |
| **Cuerpo** | texto con `{{1}}`, `{{2}}` |
| **Variables** | mapeo: `{{1}} = contact.first_name`, etc. |

⚠️ Si la categoría es errónea → rechazo inmediato de Meta.

### Paso 3 — Si SMS: generar mensajes con merge tags directos

Texto libre con:
- `{{contact.first_name}}`, `{{contact.full_name}}`
- `{{custom_values.<X>}}` (referencia memoria `feedback_custom_values_correo_salida.md`)
- `{{contact.<custom_field>}}`
- Emojis libremente
- Sin restricción de aprobación previa

### Paso 4 — Pricing al cliente

Documentar costos esperados:

| Canal | Costo cliente final |
|---|---|
| WhatsApp API oficial | **$20 USD/mes** (memoria `feedback_whatsapp_pricing_reseller.md`) + costos de plantillas fuera de ventana 24h |
| WhatsApp no oficial | **$39 USD/mes flat** (memoria `feedback_whatsapp_no_oficial_pricing.md`) — sin cobro por mensaje |

⚠️ NO documentar el costo base GHL ($10) — usar precio reseller ($20).

### Paso 5 — Trust Tiering (si WhatsApp API)

Advertir al cliente que los primeros 30 días tiene límite **250 BIC/24h**. Si volumen estimado > 250/día:
- Distribuir el volumen
- Enviar plantillas de calidad alta para upgrade automático a 1000

### Paso 6 — Ventana 72h Free Entry Point (si aplica)

Si el cliente pauta en Meta Ads (Click-to-WhatsApp ads / FB CTAs), aprovechar la ventana 72h gratuita en los primeros 3 días post-click.

### Paso 7 — A2P 10DLC (si USA/Canadá + SMS)

Documentar las 6 cláusulas verbatim obligatorias (`guias-tecnicas/04-manual-maestro-workflows-gpt5.md` sección 7) + costo $15.75 + Trust Center registration.

### Paso 8 — Calculadora de costos voz (si WhatsApp Calling)

Solo aplica si el cliente activa WhatsApp Calling Outbound (BIC). Tarifas por país:

| País | USD/min |
|---|---|
| México | $0.0099 |
| España | $0.0135 |
| India | $0.0056 |
| Brasil | $0.0113 |

⚠️ BIC NO disponible en USA, Canadá, Turquía, Egipto, Vietnam, Nigeria.

## Outputs

```
<proyecto-cliente>/SETUP proceso comercial/06-workflows/whatsapp/
├── README.md                     resumen de canal elegido + pricing
├── plantillas-meta/              (solo si WhatsApp API)
│   ├── bienvenida_lead.md
│   ├── follow_up_2h.md
│   └── ...
├── mensajes-sms/                 (solo si no oficial)
│   ├── bienvenida-lead.md
│   ├── follow-up-2h.md
│   └── ...
└── pricing-resumen.md            costos al cliente + comparativa
```

## Referencias al knowledge base

- `curso-andres/03-automatizacion-inicio-bot.md` — flujo lead nuevo + plantillas
- `curso-andres/08-mensajes-sms-vs-whatsapp-api.md` — formato variables por canal
- `guias-tecnicas/02-whatsapp-ecosystem-completo.md` — 3 métodos integración + Calling + Trust Tiering
- `guias-tecnicas/05-reporte-maestro-ecosistema-ghl.md` — pricing $20 vs $39 + categorías Meta

### Memorias del usuario aplicables

- `feedback_whatsapp_api_oficial.md` — preguntar al iniciar + bloque Plantilla
- `feedback_whatsapp_pricing_reseller.md` — $20 cliente final, no $10
- `feedback_whatsapp_no_oficial_pricing.md` — $39 flat, sin cobro por mensaje
- `feedback_merge_tags_sms_vs_whatsapp_api.md` — formato variables
- `feedback_custom_values_correo_salida.md` — usar custom values en mensajes
- `feedback_idioma_espanol_clientes_latam.md` — español cliente-facing

## Validación

- Si WhatsApp API: cada plantilla debe tener nombre + categoría + idioma + body con `{{1}}`+ + mapeo
- Si SMS: cada mensaje debe usar merge tags directos consistentes
- Pricing documentado al cliente con valores correctos ($20 / $39)
- Si A2P 10DLC aplica: cláusulas verbatim incluidas

## Casos de uso conocidos

Ver `ejemplos/` (a llenar):
- `al-odontologia.md` — SMS (no oficial)
- `propiedades-ecuador.md` — WhatsApp API oficial con plantillas Meta
