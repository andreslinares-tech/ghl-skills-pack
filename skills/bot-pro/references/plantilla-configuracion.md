# Plantilla — Configuración Técnica (Output 3)

Este es el documento que le decís al implementador "configurá esto tal cual dice" y el bot queda funcional. Canales, etiquetas, automatizaciones, handoff, calendario. Todo lo que NO es prompt ni conocimiento.

## Estructura obligatoria

```markdown
# Configuración Técnica del Bot — [NOMBRE DEL CLIENTE]

**Implementación en:** el sistema (GHL/Sharp)
**Bot tipo:** [Agendador / Calificador / Vendedor Directo]

## 1. Canales de operación

[Según 🤖.2]

| Canal | Estado | Requisitos previos |
|---|---|---|
| WhatsApp (API Business) | [Activo / A configurar] | Meta Business verificado · número dedicado |
| Instagram DM | [Activo / A configurar] | Cuenta Business · conectada al Business Manager |
| Facebook Messenger | [Activo / A configurar] | Fan Page del negocio |
| Web chat | [Activo / A configurar] | Snippet a instalar en la web |

**Canal principal:** [canal donde vive el grueso del bot]
**Comportamiento por canal:** [¿responde igual en todos o hay diferencias? Si hay diferencias, listarlas.]

## 2. Etiquetas que crea el bot

[Según 🤖.8.1]

Estas etiquetas se crean en el sistema antes de activar el bot. Después las aplica automáticamente según lo que pase en cada conversación.

### Etiquetas de resultado de conversación

| Etiqueta | Cuándo se aplica |
|---|---|
| `lead-calificado` | El lead respondió los N datos mínimos y cumple criterios |
| `lead-no-calificado` | El lead respondió pero no cumple criterios |
| `lead-sin-respuesta` | El lead no respondió al bot en X tiempo |
| `handoff-humano` | El bot derivó a humano |
| `pedido-agendamiento` | (Si bot agenda) El lead pidió agendar |
| `cita-confirmada` | (Si bot agenda) El lead confirmó cita |

### Etiquetas de intención / interés

| Etiqueta | Cuándo se aplica |
|---|---|
| `interesado-[producto/servicio-1]` | El lead mencionó ese producto/servicio |
| `interesado-[producto/servicio-2]` | Idem |
| [...] | [...] |

### Etiquetas de fuente (si no están en el pipeline general)

| Etiqueta | Cuándo se aplica |
|---|---|
| `conversó-con-bot` | A todo lead que tuvo al menos 1 mensaje con el bot |

## 3. Flujo de handoff a humano

[Según 🤖.7 — esta es la parte más delicada técnicamente]

### Triggers de handoff (cuándo el bot pasa a humano)

**Siempre:**
- El lead pide hablar con una persona (detecta frases: "humano", "una persona", "asesor", "me atienden")
- Aparece una queja, reclamo o palabra crítica (lista específica: ["queja", "reembolso", "malo", ...])
- [Otras situaciones específicas del cliente según 🤖.7.1]

**Condicional (según lo que decidió el cliente en 🤖.7.2):**
- [Opción A] Cuando el bot no sabe responder → deriva inmediatamente
- [Opción B] Cuando el bot no sabe → dice que no sabe y sigue
- [Opción C] Cuando el bot no sabe → intenta N veces y después deriva

### Asignación

**¿A quién se asigna la conversación?**
- [Modo 1] A una persona específica: [nombre]
- [Modo 2] Rotación por el equipo: [listar miembros]
- [Modo 3] Según horario: [esquema horario-persona]
- [Modo 4] Según tipo de consulta: [mapeo]

### Notificación

**Canal:** [WhatsApp interno / email / task en el sistema / notificación push de la app]
**Destinatario:** [persona/rol según asignación arriba]

**Formato del mensaje al humano:**
```
[Plantilla exacta del mensaje de notificación interna — que sea breve y accionable]

Ejemplo:
🔔 Handoff del bot
Lead: {{primer_nombre}}
Canal: {{canal}}
Motivo: {{motivo_handoff}}
Datos recabados:
- [dato 1]
- [dato 2]
- [dato 3]
Link a conversación: {{link}}
```

**SLA sugerido de respuesta humana:** [según lo que se haya acordado, default: 15 min en horario laboral]

## 4. Automatizaciones post-conversación

[Según 🤖.8.3 — qué se ejecuta cuando el bot termina una conversación]

### Automatización A — Lead calificado

**Trigger:** se aplica etiqueta `lead-calificado`
**Acciones:**
1. Mover contacto a etapa "[ETAPA DEL PIPELINE]" del pipeline principal
2. Enviar email EM-[XX] (ver output 5 de skill `descubrimiento-comercial`)
3. Crear task para [asesor responsable] con deadline [tiempo]
4. Aplicar etiquetas secundarias: [listar]
5. [Otras acciones]

### Automatización B — Lead no calificado

**Trigger:** se aplica etiqueta `lead-no-calificado`
**Acciones:**
1. [Acciones según lo decidido en 🤖.5.5]
   - Mover a etapa "Lead descartado" / "Lead nutrición" / etc.
   - Disparar secuencia de nutrición automática (si aplica)
   - Avisar a [alguien] (si aplica)

### Automatización C — Handoff a humano

**Trigger:** se aplica etiqueta `handoff-humano`
**Acciones:**
1. Notificación al humano (ver sección 3)
2. Mover contacto a etapa "Requiere atención humana"
3. Detener cualquier otra automatización en curso
4. [Otras acciones]

### Automatización D — (Si bot agenda) Cita confirmada

**Trigger:** se aplica etiqueta `cita-confirmada`
**Acciones:**
1. Enviar confirmación al lead (WB-05 del output 5 de `descubrimiento-comercial`)
2. Enviar notificación interna NI-04
3. Programar recordatorio 24h antes (WB-06)
4. Mover contacto a etapa "Visita agendada" del pipeline

### [Otras automatizaciones según el caso]

## 5. Configuración del calendario (SOLO SI EL BOT AGENDA)

[Según 🤖.9 — completar solo si 🤖.1 dijo SÍ al agendamiento]

### Tipo de agendamiento
- [ ] Dentro del sistema (calendario nativo)
- [ ] Link externo (Calendly / otro — especificar)

### Configuración del calendario

**Cantidad de personas que lo usan:** [N]
**Tipo de calendario:**
- [ ] Uno solo general
- [ ] Uno por profesional / asesor
- [ ] Uno por tipo de servicio
- [ ] Uno por zona / sucursal

**Criterios previos al agendamiento:**
- [Ej: solo agenda si aplica etiqueta `lead-calificado`]
- [Ej: solo agenda en horario X-Y]
- [Ej: solo agenda si el lead viene de fuente Z]

**Qué pasa después de agendar:**
- [Según 🤖.9.5 — confirma y cierra / pasa a humano / sigue con recordatorios / manda instrucciones previas]

**Recordatorios:**
- [ ] 24h antes por WhatsApp
- [ ] 24h antes por email
- [ ] 1h antes por WhatsApp
- [Otros según 🤖.9.6]

## 6. Variables y custom fields necesarios

[Datos que el bot va a capturar y guardar en el perfil del contacto. Hay que crearlos en el sistema antes de activar el bot.]

| Variable | Tipo | Descripción |
|---|---|---|
| `{{primer_nombre}}` | Texto | Se captura del saludo o pregunta inicial |
| `[campo_calificacion_1]` | [Tipo] | [Qué captura — según D.3 de la Ficha] |
| `[campo_calificacion_2]` | [Tipo] | [Idem] |
| `[campo_calificacion_N]` | [Tipo] | [Idem] |
| `{{fuente_origen}}` | Texto | De dónde vino el lead (auto por integración) |

## 7. Integración con el pipeline comercial

[Confirmar que el bot se enchufa bien con el pipeline del output 3 de la skill `descubrimiento-comercial`.]

**Entrada:** cuando un lead entra a etapa "Lead nuevo" del pipeline → automáticamente inicia conversación con bot.

**Salidas posibles del bot:**

| Resultado | Etiqueta aplicada | Etapa destino del pipeline |
|---|---|---|
| Calificó + agendó | `lead-calificado` + `cita-confirmada` | "Visita agendada" |
| Calificó sin agendar | `lead-calificado` | "Calificado" |
| No calificó | `lead-no-calificado` | "Descartado" o "Nutrición" |
| Pidió humano | `handoff-humano` | "Requiere atención humana" |
| No respondió en X tiempo | `lead-sin-respuesta` | Reciclaje (7/15/30d) |

## 8. Notas de configuración

[Observaciones específicas para quien implemente.]

- [Ej: El webhook de Meta debe apuntar a la URL X antes de activar]
- [Ej: El snippet del web chat debe estar antes del </body> en todas las páginas relevantes]
- [Ej: Si el cliente cambia de número de WhatsApp, re-verificar Meta Business]
- [Ej: Probar integración con el CRM antes de activar automatizaciones]
```

## Reglas de llenado

**Todo implementable.** Si algo no es configurable en una pantalla del sistema, no va. Este documento es una guía técnica, no conceptual.

**Etiquetas consistentes.** Usar snake-case con guiones (`lead-calificado`, no `Lead Calificado`). Las etiquetas del bot deben convivir bien con las del pipeline del output 3 de la skill `descubrimiento-comercial` — revisar que no haya duplicados ni conflictos.

**Cada automatización nombrada y con trigger claro.** "Automatización A · Lead calificado · Trigger: etiqueta `lead-calificado`". Sin ambigüedad.

**Si algo falta, marcarlo.** Si el cliente no definió algo (ej: a quién se asigna el handoff), poner `⚠️ PENDIENTE DE DEFINIR con el cliente antes de activar`.

**Integración con el pipeline comercial obligatoria.** La sección 7 es crítica. Sin ella el bot vive aislado del pipeline y genera contactos huérfanos. Siempre completar.

**Consistencia con el output 5 de `descubrimiento-comercial`.** Las referencias a mensajes (WB-xx, EM-xx, NI-xx) deben coincidir con los códigos del documento de Comunicaciones. Si hay discrepancia, avisar al usuario.

## Lo que NO va en este output

- Los 3 prompts del bot → output 1
- FAQ y base de conocimiento → output 2
- Pruebas pre-launch → output 4
- Checklist paso a paso de implementación → output 5
- El pipeline comercial entero → output 3 de `descubrimiento-comercial`

Este output responde a: **"dame el plano técnico de cómo se conecta y configura el bot en el sistema."**
