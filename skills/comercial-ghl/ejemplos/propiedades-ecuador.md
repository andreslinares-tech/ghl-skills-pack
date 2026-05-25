# Ejemplo: comercial-ghl Propiedades Ecuador

> Caso complejo — multi-canal, multi-bot, paralelización.

## Invocación

```
/comercial-ghl Propiedades-Ecuador
```

## Detección de fase

La skill detecta:
- ✅ `analisis-comercial-completo.md` existe
- ✅ `PLAN-IMPLEMENTACION.md` existe (10 fases ya documentadas)
- ✅ Algunas fases ya completas (parcialmente implementado)
- → Arranca desde la fase pendiente

## Cadena completa (asumiendo from scratch)

```
1. /pipeline-ghl Propiedades-Ecuador
   → 13 etapas en 3 zonas + bifurcación canal Compra

2. /custom-fields-ghl Propiedades-Ecuador
   → 22 CFs en 6 carpetas, 13 Custom Values, 27 tags
   → Modo AUTOMÁTICO recomendado vía PIT (volumen lo justifica)

3. /workflows-ghl Propiedades-Ecuador
   → 23 WFs — PARALELIZADOS con 5 subagents (4-5 WFs cada uno)
     Subagent A: WFs 01-05 (entrada + handoffs bot)
     Subagent B: WFs 06-10 (bot pre-built + validaciones)
     Subagent C: WFs 11-15 (routing + asignación)
     Subagent D: WFs 16-20 (etapas humanas)
     Subagent E: WFs 21-23 (follow-up + cierre)

4. (orquesta bot-pro × 4 bots)
   → 4 bots Conversation AI:
     - Bot Orquestador (router) — Katherine Alfaro como persona
     - Bot Compra (Emilio como persona, closer)
     - Bot Captación (Katherine como persona)
     - Bot Alianza (Katherine como persona)
     - Bot Requerimiento (Katherine como persona)

5. /knowledge-base-ghl Propiedades-Ecuador
   → 5 KBs:
     - KB-Transversal (compartida por todos)
     - KB-Inventario-Propiedades (Tables CSV con 40 props)
     - KB-Compra (FAQs + cláusulas)
     - KB-Captacion (cláusula de exclusividad)
     - KB-Alianza (política de alianzas)

6. /whatsapp-templates Propiedades-Ecuador
   → WhatsApp API oficial (Meta) con 7 plantillas pre-aprobadas
   → Pricing $20/mes + ~$30/mes en mensajes
```

## Outputs generados

```
ALCONSULTING/propiedades-ecuador/
├── PLAN-IMPLEMENTACION.md              (existente, actualizado por orquestadora)
├── DATA-CONSOLIDADA.md                 (existente)
├── _diagramas/
│   └── PLAN-COMPLETO-VISUAL.html       actualizado
└── SETUP proceso comercial/
    ├── README.md
    ├── CHECKLIST-IMPLEMENTACION.md
    ├── 00-conexion-api/
    │   ├── .env.example
    │   └── pasos-obtener-pit.md
    ├── 01-pipeline-comercial/
    │   ├── pipeline.md                 13 etapas
    │   └── pipeline.html               kanban con 4 canales
    ├── 02-custom-fields-tags-values/
    │   ├── custom-fields.md            22 CFs
    │   ├── custom-values.md            13 valores
    │   ├── tags.md                     27 tags
    │   └── payload-api.json            JSON completo para MCP
    ├── 04-bots/
    │   ├── bot-orquestador-v1.md
    │   ├── bot-compra-v1.md
    │   ├── bot-captacion-v1.md
    │   ├── bot-alianza-v1.md
    │   └── bot-requerimiento-v1.md
    ├── 05-knowledge-base/
    │   ├── README.md                   mapa 5 KBs ↔ 4 bots
    │   ├── kb-transversal/
    │   ├── kb-inventario-propiedades.csv  (40 filas)
    │   ├── kb-compra-faqs.md
    │   ├── kb-captacion-faqs.md
    │   └── kb-alianza-faqs.md
    └── 06-workflows/
        ├── INDEX.md
        ├── wf-01 a wf-23                (23 archivos)
        └── whatsapp/
            ├── plantillas-meta/         7 plantillas
            └── pricing-resumen.md
```

## Pricing documentado al cliente

```
GHL plan:                  ~$97 USD/mes
WhatsApp API base:          $20 USD/mes
Mensajes (~1000/mes):      ~$30 USD/mes (mix Utility/Marketing)
Free Entry Point savings:  -$20 USD/mes (si pauta Meta Ads)
─────────────────────────────────────────
Total estimado:            ~$127 USD/mes
```

## Cronograma estimado

```
Fase 1 — Discovery        completa
Fase 2 — Pipeline         0.5 día
Fase 3 — CFs              1 día (22 CFs vía API)
Fase 4 — Workflows        2 días (23 WFs, paralelizado)
Fase 5 — Bots (×4)        3 días
Fase 6 — KBs (×5)         1.5 días
Fase 7 — WhatsApp         1 día (esperar aprobación Meta)
Fase 8 — Testing          1.5 días (multi-bot complejo)
Fase 9 — Go-live          1 día
─────────────────────────────────────────
Total:                    11.5 días + monitoring
```

## Particularidades manejadas

- **Bots como personas** (memoria `project_propiedades_ecuador_bot_personas.md`): Bot Compra = Emilio, todos los demás = Katherine
- **Validación anti-corredor**: 2 WFs específicos (08 y 09) que previenen impersonation
- **Bifurcación interna canal Compra**: AI Splitter dentro del Bot Compra (no Transfer Bot)
- **Multi-responsable**: Custom Values separados por persona (`link_calendario_emilio`, `link_calendario_katerin`)
- **Inventario dinámico**: Tables CSV con 40 propiedades + Auto Refresh

## Cierre

CTAs post-setup:
- `/preflight-ghl` antes de cargar en producción
- `/TEST-BOT-GHL` para validar los 3 casos (A comprar, B invertir, C ambas) — adaptar a clientes reales
- Versionar prompts a `vN+1` después de las primeras 100 conversaciones
- Revisión semanal de Thumbs Down + ajustes a KBs
