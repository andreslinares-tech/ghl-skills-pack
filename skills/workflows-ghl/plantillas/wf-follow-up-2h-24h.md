# Plantilla — WF Follow-up 2h y 24h

> Workflow que dispara seguimientos automáticos cuando el lead deja de responder.
> Patrón estándar de Andrés (módulo 06 del curso): 2h → 24h → fin.

---

## Sección 1 — Instrucciones manuales UI

### Trigger

| Opción A | Opción B |
|---|---|
| Customer Replied + Wait con timeout | Tag Added: `no_responde` |

Recomendado: **Opción B** (más limpia, dispara solo cuando el bot u otro WF aplica la tag).

### Actions

#### Branch 1: Follow-up 2h

| Campo | Valor |
|---|---|
| **Wait** | 2 horas |
| **Send WhatsApp/SMS** | mensaje de re-engagement (ver más abajo) |
| **Wait for Contact Reply** | 22 horas (timeout para llegar a 24h total) |

##### Si responde
- End workflow (el bot retoma)

##### Si NO responde (timeout)
- Continuar a Branch 2

#### Branch 2: Follow-up 24h

| Campo | Valor |
|---|---|
| **Send WhatsApp/SMS** | mensaje de último intento |
| **Wait for Contact Reply** | timeout 48h |

##### Si responde
- End workflow

##### Si NO responde (timeout)
- **Update Opportunity** → mover a etapa `Lead no responde` o `Descartado`
- **Add Tag** `no_responde_total`
- End workflow

---

## Mensajes de follow-up

### Para SMS / WhatsApp no oficial

#### Mensaje 2h

```
Hola {{contact.first_name}}, ¿pudiste pensarlo?

Quedo atenta a tu respuesta para coordinar el siguiente paso 🙌
```

#### Mensaje 24h

```
{{contact.first_name}}, paso por última vez para no insistir.

Si querés retomar la conversación cuando puedas, escribime y vemos. ¡Saludos!
```

### Para WhatsApp API oficial

> Memoria `feedback_whatsapp_api_oficial.md`: anexar bloque Plantilla.

#### Plantilla `follow_up_2h_es`

```
Nombre: follow_up_2h_es
Categoría: Utility
Idioma: Spanish
Cuerpo:
  Hola {{1}}, ¿pudiste pensarlo?

  Quedo atenta a tu respuesta para coordinar el siguiente paso 🙌

Variables:
  {{1}} = contact.first_name
```

#### Plantilla `follow_up_24h_es`

```
Nombre: follow_up_24h_es
Categoría: Utility
Idioma: Spanish
Cuerpo:
  {{1}}, paso por última vez para no insistir.

  Si querés retomar la conversación, escribime y vemos. ¡Saludos!

Variables:
  {{1}} = contact.first_name
```

---

## Sección 2 — Prompt para Workflow AI Builder

```
Crea un workflow de follow-up en 2 etapas (2h y 24h).

Trigger: Tag Added con tag no_responde.

Paso 1: Wait 2 horas.

Paso 2: Send WhatsApp (si API oficial) o Send SMS (si no oficial). Mensaje: "Hola {{contact.first_name}}, ¿pudiste pensarlo? Quedo atenta a tu respuesta para coordinar el siguiente paso". Si es WhatsApp API oficial, usar plantilla follow_up_2h_es con {{1}} = contact.first_name.

Paso 3: Wait for Contact Reply con timeout 22 horas. Reply To = WhatsApp (importante setear explícitamente, sino el WF puede colgarse).

Paso 4: Si NO respondió (timeout), continuar. Si respondió, End.

Paso 5: Send WhatsApp / SMS de último intento. Mensaje: "{{contact.first_name}}, paso por última vez para no insistir. Si querés retomar la conversación, escribime".

Paso 6: Wait for Contact Reply con timeout 48 horas.

Paso 7: Si NO respondió: Update Opportunity moviéndolo a stage Lead no responde + Add Tag no_responde_total. End.

Si respondió: End (el bot retoma).

Consideraciones para el canal: Si el cliente entró por Instagram, hay límite de 3 días para responder libremente. Si entró por WhatsApp API, hay límite 24h tras el cual sólo plantillas. Por eso enviamos el follow-up de 24h dentro de la ventana, no después.
```

---

## Quirk operativo importante

Memoria implícita del módulo 03: en `Wait for Contact Reply`, **el campo Reply To debe configurarse explícitamente como WhatsApp**, sino el WF puede no detectar la respuesta. (Cross-ref `guias-tecnicas/02-whatsapp-ecosystem-completo.md` sección 5).

---

## Variantes según canal de entrada

| Canal entrada | Limitación | Ajuste al follow-up |
|---|---|---|
| **WhatsApp API oficial** | 24h ventana — después solo plantillas | follow-up de 24h debe ser dentro de la ventana, no después |
| **WhatsApp no oficial / SMS** | sin límite estricto | follow-up libre |
| **Instagram** | 3 días máx para responder | conmutar a SMS si tenés número del lead |
