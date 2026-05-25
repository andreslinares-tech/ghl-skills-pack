# CHECKLIST-IMPLEMENTACION — {{nombre_cliente}}

> Lista de verificación para que el implementador (Andrés o colaborador) cargue todo en GHL.

---

## Pre-implementación

- [ ] PIT Token + Location ID obtenidos
- [ ] `.env` configurado en proyecto del cliente
- [ ] `/preflight-ghl` pasa OK
- [ ] Acceso a GHL como admin del subaccount

---

## 01 — Pipeline

- [ ] Crear pipeline en GHL: `Opportunities → Pipelines → Create new pipeline`
- [ ] Cargar las {{n_etapas}} etapas con nombres y colores según `01-pipeline-comercial/pipeline.md`
- [ ] Won/Lost: NO crear (auto-generadas por GHL)
- [ ] Verificar visualmente en vista Kanban

---

## 02 — Custom Fields + Custom Values + Tags

### Custom Values (cargar PRIMERO)
- [ ] `Configuración → Custom Values` → agregar los {{n_custom_values}} valores
- [ ] Cargar valores reales del cliente (correo, dirección, teléfono, etc.)

### Custom Fields
- [ ] `Configuración → Custom Fields` → crear las {{n_carpetas}} carpetas (manual)
- [ ] Crear los {{n_cfs}} CFs (manual o vía API si modo automático)
- [ ] Verificar que todos los CFs sean **Single Line Text**
- [ ] Cada CF tiene su Output Example documentado

### Tags
- [ ] No hace falta crear las tags manualmente — se crean al usarse en workflows/bot
- [ ] Tener la lista a mano para validar consistencia

---

## 03 — Workflows

- [ ] Crear las 2 carpetas: `Bot` y `Proceso comercial`

### Por cada workflow:
- [ ] Crear el WF (manual UI o pegando el prompt en AI Builder)
- [ ] Verificar trigger correcto
- [ ] Verificar variables / merge tags
- [ ] **Reply To explícito = WhatsApp/SMS** en `Wait for Contact Reply`
- [ ] Mover a la carpeta correcta
- [ ] Probar (Test Workflow)

### Total a cargar:
{{n_wfs}} workflows ({{n_wfs_bot}} en Bot, {{n_wfs_proceso}} en Proceso comercial)

---

## 04 — Bot

### Settings
- [ ] Bot Name: {{nombre_bot}}
- [ ] Idioma: Spanish ({{region}})
- [ ] Canal: {{canal}}
- [ ] Modo: **Auto Pilot**
- [ ] Max interacciones: 25
- [ ] Reactiva en: 2 horas
- [ ] Estilo: Equilibrado

### Bot Goals
- [ ] Modelo: **GPT-4.1**
- [ ] Mensaje bienvenida disparado por Workflow 1
- [ ] 3 campos prompt completados (Personalidad / Objetivo / Información adicional)

### Setup Your Actions
- [ ] Trigger Workflows configurados ({{n_handoffs}} handoffs)
- [ ] Stop Bot configurado (despedida + no interesado)
- [ ] Human Handover habilitado (3 scenarios prebuilt)
- [ ] Add Contact Info: {{n_add_contact_info}} actions con 4 campos cada una
- [ ] Auto Follow-Up activado con horarios configurados

---

## 05 — Knowledge Base

- [ ] Crear las {{n_kbs}} KBs en `AI Agents → Knowledge Base`
- [ ] Cargar fuentes según `05-knowledge-base/`:
  - [ ] Web Crawler URLs
  - [ ] Tables CSV (validar UTF-8, sin nulos)
  - [ ] Documents (PDF/DOCX con H1-H4)
  - [ ] FAQs manuales (Custom Bot Responses)
- [ ] Esperar status "Active" antes de testear (60s+ por source)
- [ ] Vincular KBs a bots correspondientes (`Bot Training`)

---

## 06 — WhatsApp Templates (si API oficial)

- [ ] Display Name aprobado por Meta
- [ ] Crear las {{n_templates}} plantillas en `Settings → WhatsApp → Templates`
- [ ] Esperar aprobación Meta (24-48h)
- [ ] Mapear variables en cada workflow que usa template

### Si SMS no oficial
- [ ] Mensajes ya están en los workflows directamente (no hay paso adicional)

---

## 07 — Testing

- [ ] `/preflight-ghl` OK
- [ ] Smoke test pipeline: crear lead manual y moverlo entre etapas
- [ ] Smoke test workflow: ejecutar un WF crítico (ej. lead nuevo)
- [ ] Smoke test bot: chatear desde el preview de Bot Goals
- [ ] Smoke test KB: hacer 5 preguntas reales al bot, validar respuestas
- [ ] `/TEST-BOT-GHL` (si aplica): correr los 3 casos A/B/C

---

## 08 — Go-live

- [ ] Cliente conectó WhatsApp / canal
- [ ] Equipo cliente entrenado en uso del CRM
- [ ] Plan de soporte primeras 24h definido
- [ ] Bot activado (Auto Pilot)
- [ ] Notificaciones internas funcionando

---

## 09 — Post-launch (primeras 4 semanas)

- [ ] Revisión semanal de Thumbs Down → ajustar KB
- [ ] Revisión semanal de leads sin respuesta → ajustar SLAs
- [ ] Versionar prompts si se ajustan
- [ ] Reportería: volumen + conversión + carga por user

---

## Checklist final go-live

- [ ] Todo lo anterior ✅
- [ ] Cliente firma conformidad de implementación
- [ ] Andrés transfiere ownership operativo (o sigue como co-owner)
