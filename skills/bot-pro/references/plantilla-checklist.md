# Plantilla — Checklist de Implementación (Output 5)

Este es el documento final. Paso a paso literal para configurar todo en el sistema (GHL/Sharp). Sigue este orden y no te salteás pasos, el bot queda andando.

## Estructura obligatoria

```markdown
# Checklist de Implementación del Bot — [NOMBRE DEL CLIENTE]

**Plataforma:** [GHL / Sharp]
**Responsable de implementación:** [nombre]
**Fecha objetivo de activación:** [YYYY-MM-DD]

**Tiempo estimado de implementación:** [X-Y horas, según complejidad]

---

## FASE 1 — Pre-requisitos (hacer ANTES de entrar al sistema)

Si alguno de estos falla, no tiene sentido avanzar.

- [ ] **Meta Business Manager verificado.** Estado: [✅ verificado / ⚠️ en proceso / ❌ no iniciado]
- [ ] **Número de WhatsApp dedicado** disponible y no usado en otro WhatsApp Business
- [ ] **Acceso al sistema del cliente** (GHL/Sharp) con permisos de admin
- [ ] **Fan Page de Facebook** del negocio conectada al Business Manager (si va a haber bot en FB/IG)
- [ ] **Cuenta de Instagram Business** conectada al Business Manager (si va a haber bot en IG)
- [ ] **Documentos de Base de Conocimiento** (output 2) listos para subir
- [ ] **Los 3 prompts** (output 1) revisados y aprobados por el cliente
- [ ] **Ficha de Síntesis + pipeline** del cliente visible en el sistema (debió haber sido configurado antes por la skill `descubrimiento-comercial`)

⚠️ **Bloqueadores comunes:**
- Si Meta Business no está verificado, agregar 2-3 semanas al timeline.
- Si no hay número WhatsApp dedicado, conseguir uno antes de avanzar.
- Si el pipeline no está armado en el sistema, volver a la skill `descubrimiento-comercial` primero.

---

## FASE 2 — Crear la estructura en el sistema

### 2.1 Custom fields / Variables

Crear los siguientes custom fields en el sistema ANTES de configurar el bot. Sin estos, el bot no tiene dónde guardar los datos de calificación.

- [ ] `[campo_calificacion_1]` — tipo: [texto/numero/fecha/booleano]
- [ ] `[campo_calificacion_2]` — tipo: [...]
- [ ] `[campo_calificacion_N]` — tipo: [...]
- [ ] Campo `fuente_origen` — tipo: texto
- [ ] [Otros campos específicos según output 3]

### 2.2 Etiquetas

Crear todas las etiquetas listadas en el output 3, sección 2:

**Etiquetas de resultado:**
- [ ] `lead-calificado`
- [ ] `lead-no-calificado`
- [ ] `lead-sin-respuesta`
- [ ] `handoff-humano`
- [ ] `pedido-agendamiento` (si bot agenda)
- [ ] `cita-confirmada` (si bot agenda)

**Etiquetas de intención:**
- [ ] `interesado-[producto/servicio-1]`
- [ ] `interesado-[producto/servicio-2]`
- [ ] [...]

**Etiquetas de fuente:**
- [ ] `conversó-con-bot`
- [ ] [otras si aplican]

### 2.3 Calendarios (SOLO SI EL BOT AGENDA)

- [ ] Crear calendario "[NOMBRE]" con las siguientes características:
  - Duración de cita: [X minutos]
  - Disponibilidad: [días y horarios]
  - Buffer entre citas: [X minutos]
  - Cantidad de personas asignadas: [N]
  - Zona horaria: [TZ]
- [ ] Configurar recordatorio automático [N horas antes]
- [ ] Configurar página de agradecimiento / redirección después de la cita

---

## FASE 3 — Configurar el bot (Conversation AI)

### 3.1 Crear el bot

- [ ] Crear nuevo bot con nombre: "[NOMBRE DEL BOT — según output 1]"
- [ ] Modo: [Activo / Auto-pilot / Borrador inicial]
- [ ] Canales conectados: [listar todos los del output 3 sección 1]

### 3.2 Cargar los 3 prompts

**Campo "Personality" (Personalidad):**
- [ ] Copiar LITERAL el texto del CAMPO 1 del output 1
- [ ] Verificar que no queden espacios raros, emojis mal copiados, o caracteres corruptos

**Campo "Intent" (Objetivo):**
- [ ] Copiar LITERAL el texto del CAMPO 2 del output 1
- [ ] Verificar que las variables `{{}}` coincidan con los custom fields creados en 2.1

**Campo "Additional Information" (Información Adicional):**
- [ ] Copiar LITERAL el texto del CAMPO 3 del output 1
- [ ] Verificar que los guardrails estén completos

### 3.3 Cargar Base de Conocimiento

- [ ] Subir los documentos listados en el output 2, sección 6
- [ ] Verificar que el bot puede "ver" los documentos (hacer prueba rápida)
- [ ] Configurar las URLs de knowledge externo si aplica

### 3.4 Configurar Bot Goals

- [ ] Definir qué evento marca "conversación exitosa" (ej: lead aplicó etiqueta `lead-calificado`)
- [ ] Configurar acción al cumplirse el goal:
  - [ ] Si agenda → vincular con el calendario creado en 2.3
  - [ ] Si hace handoff → vincular con bot / humano según output 3 sección 3
  - [ ] Si vende → vincular con el link de pago correspondiente

---

## FASE 4 — Configurar automatizaciones (workflows)

Crear los workflows según el output 3, sección 4. Uno por uno:

### 4.1 Automatización A — Lead calificado
- [ ] Trigger: etiqueta `lead-calificado`
- [ ] Acción 1: mover a etapa "[X]" del pipeline
- [ ] Acción 2: enviar email EM-[XX]
- [ ] Acción 3: crear task para [responsable]
- [ ] Probar disparándolo manualmente con un contacto de prueba

### 4.2 Automatización B — Lead no calificado
- [ ] Trigger: etiqueta `lead-no-calificado`
- [ ] [Acciones según output 3]
- [ ] Probar

### 4.3 Automatización C — Handoff a humano
- [ ] Trigger: etiqueta `handoff-humano`
- [ ] Notificación al humano por [canal]
- [ ] Mover a etapa correspondiente
- [ ] Detener otras automatizaciones
- [ ] Probar

### 4.4 Automatización D — Cita confirmada (si aplica)
- [ ] Trigger: etiqueta `cita-confirmada`
- [ ] Enviar confirmación WB-05
- [ ] Notificación interna NI-04
- [ ] Programar recordatorio 24h
- [ ] Probar

### 4.5 [Otras automatizaciones del output 3]

---

## FASE 5 — Conectar con el pipeline comercial

- [ ] Verificar que el pipeline del cliente (creado con la skill `descubrimiento-comercial`) está activo en el sistema
- [ ] Configurar que cuando entre un lead a la etapa "Lead nuevo" del pipeline, se dispare automáticamente el bot (integración)
- [ ] Configurar las etapas destino según output 3, sección 7 (qué etapa recibe qué resultado del bot)
- [ ] Probar: crear un contacto manualmente en "Lead nuevo" y ver si el bot inicia conversación

---

## FASE 6 — Cargar comunicaciones (output 5 de `descubrimiento-comercial`)

El bot usa plantillas de mensaje que están en el output 5 de la otra skill. Cargarlas en el sistema.

- [ ] WhatsApp: WB-01 a WB-XX
- [ ] Email: EM-01 a EM-XX
- [ ] Notificaciones internas: NI-01 a NI-XX
- [ ] Verificar que las variables `{{}}` están bien escritas
- [ ] Para cada plantilla, probar envío a un contacto de prueba

---

## FASE 7 — Ejecutar las pruebas pre-launch (output 4)

- [ ] Activar el bot en MODO PRUEBA (no visible al público aún)
- [ ] Ejecutar los 15+ tests del output 4 desde el canal primario
- [ ] Registrar resultados en la tabla de resultados
- [ ] Para cada test fallado: identificar causa, ajustar prompt/config, re-probar
- [ ] Segunda ronda de pruebas después de ajustes

**Criterio de aprobación para pasar a FASE 8:** al menos 90% de los tests pasados (13/15 mínimo), Y todos los tests críticos (handoff, guardrails) pasados.

---

## FASE 8 — Activación

Solo avanzar si la FASE 7 tiene luz verde.

- [ ] Comunicar al cliente que el bot estará activo desde [fecha/hora]
- [ ] Cambiar el bot de MODO PRUEBA a MODO ACTIVO
- [ ] Verificar que la integración con el canal primario (ej: WhatsApp) está recibiendo mensajes
- [ ] Enviar un mensaje de prueba desde un número externo para confirmar que funciona
- [ ] Monitorear las primeras 2-3 horas post-activación en tiempo real por si hay problemas

---

## FASE 9 — Seguimiento post-activación (primeras 2 semanas)

- [ ] Día 1-3: revisar cada conversación del bot para detectar problemas temprano
- [ ] Día 4-7: revisar conversaciones de muestra (no todas). Identificar patrones problemáticos
- [ ] Día 7: primera reunión de ajuste con el cliente — mostrar métricas, identificar ajustes
- [ ] Día 14: segunda reunión de ajuste si es necesario
- [ ] Documentar hallazgos para iteración de v2 del bot

---

## Métricas a monitorear desde el día 1

El cliente debería poder ver (y el implementador debería estar midiendo):

| Métrica | Objetivo inicial |
|---|---|
| Conversaciones iniciadas por el bot | [X/día esperado] |
| Tasa de calificación (calificados / total conversaciones) | [X%] |
| Tasa de agendamiento (si aplica) | [X%] |
| Tasa de handoff | [X%] — ni muy alta (bot inútil) ni muy baja (bot que hace de más) |
| Tiempo promedio de conversación | [X minutos] |
| SLA de respuesta humana post-handoff | [X minutos] |

---

## Bloqueadores comunes de implementación

Si te encontrás con alguno de estos durante la implementación, parar y resolver antes de avanzar:

- **El bot no recibe mensajes** → verificar integración con Meta / Facebook / Instagram en FASE 1
- **El bot responde pero no aplica etiquetas** → verificar que las etiquetas existen y que el prompt las menciona correctamente
- **Las automatizaciones no se disparan** → verificar que los triggers coinciden exactamente con las etiquetas (case-sensitive)
- **El calendario no agenda** → verificar zona horaria, disponibilidad, y que el calendario está vinculado al bot
- **Los documentos de conocimiento no se "ven"** → subir en otro formato (PDF mejor que Word), verificar procesamiento

---

## Nota final

Este checklist se completa una sola vez por cliente. Una vez que el bot está vivo, el mantenimiento es distinto: actualizaciones de contenido, nuevos productos, ajustes de tono. Para eso NO se usa este checklist — se actualizan los outputs 1-4 directamente.
```

## Reglas de llenado

**Todo con checkbox.** Literalmente. Cada paso accionable tiene un `- [ ]`. Quien implementa va tildando.

**Orden importa.** Las fases están en el orden correcto. No cambiar. Ejemplo: no se pueden configurar automatizaciones (Fase 4) antes de crear etiquetas (Fase 2).

**Pre-requisitos arriba.** La Fase 1 tiene que filtrar los casos donde no hay que avanzar. Un implementador que arranca sin Meta verificado y descubre en Fase 3 que no puede seguir pierde horas.

**Criterios de pase entre fases.** Algunas fases tienen criterios duros de aprobación (Fase 7 → 8 requiere 90% de tests pasados). Respetarlos.

**Específico al cliente, no genérico.** Cada checklist está adaptado al cliente. Los nombres de etapas, las etiquetas concretas, los tiempos, las automatizaciones. No copy-paste universal.

**Bloqueadores comunes al final.** Esta sección se basa en los errores típicos que aparecen en implementaciones. Es un "en caso de emergencia". Útil tenerla a mano.

## Lo que NO va en este output

- Los prompts (output 1)
- El conocimiento (output 2)
- La configuración conceptual (output 3 es el "qué", este es el "cómo paso a paso")
- Las pruebas (output 4)

Este output responde a: **"dame el paso a paso literal para implementar todo en el sistema sin que se me escape nada."**
