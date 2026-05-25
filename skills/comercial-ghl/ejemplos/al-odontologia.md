# Ejemplo: comercial-ghl AL Odontología

> Caso simple — flujo end-to-end.

## Invocación

```
/comercial-ghl AL-Odontología
```

## Detección de fase

La skill detecta:
- ✅ `analisis-comercial-completo.md` existe en `knowledge/`
- ❌ No existe `SETUP proceso comercial/`
- → Arranca desde Fase 2 (Pipeline)

## Cadena ejecutada

```
1. /pipeline-ghl AL-Odontología       → 8 etapas, 1 zona bot + 1 zona humana
2. /custom-fields-ghl AL-Odontología  → 6 CFs en 2 carpetas, 8 Custom Values
3. /workflows-ghl AL-Odontología      → 7 WFs (no paraleliza, < 10)
4. (orquesta bot-pro)                  → 1 bot Atena V2 con 5 entregables
5. /knowledge-base-ghl AL-Odontología → 3 KBs (transversal + tabla + FAQs)
6. /whatsapp-templates AL-Odontología → SMS no oficial, mensajes simples
```

## Outputs generados

```
ALCONSULTING/AL ODONTOLOGÍA/
├── PLAN-IMPLEMENTACION.md              ← cliente-facing
├── _diagramas/
│   └── PLAN-COMPLETO-VISUAL.html
└── SETUP proceso comercial/
    ├── README.md
    ├── CHECKLIST-IMPLEMENTACION.md
    ├── 00-conexion-api/
    ├── 01-pipeline-comercial/
    │   ├── pipeline.md
    │   └── pipeline.html
    ├── 02-custom-fields-tags-values/
    │   ├── custom-fields.md
    │   ├── custom-values.md
    │   └── tags.md
    ├── 04-bots/
    │   ├── bot-atena-v1.md
    │   ├── prompts.md
    │   ├── base-conocimiento.md
    │   ├── configuracion-tecnica.md
    │   ├── pruebas-prelaunch.md
    │   └── checklist-implementacion.md
    ├── 05-knowledge-base/
    │   ├── README.md
    │   ├── kb-faqs-precios.md
    │   ├── kb-tables-tratamientos.csv
    │   └── kb-prelaunch-checklist.md
    └── 06-workflows/
        ├── INDEX.md
        ├── wf-01-lead-nuevo-entrante.md
        ├── wf-02-handoff-agendar.md
        ├── wf-03-handoff-imagen.md
        ├── wf-04-handoff-no-se.md
        ├── wf-05-handoff-pedido-humano.md
        ├── wf-06-follow-up-2h-24h.md
        └── wf-07-recordatorio-turno.md
```

## Pricing documentado al cliente

```
GHL plan:                 ~$97 USD/mes
WhatsApp no oficial:      $39 USD/mes (flat, sin cobro por mensaje)
─────────────────────────────────────
Total:                    ~$136 USD/mes
```

## Cronograma estimado

```
Fase 1 — Discovery        ya hecho
Fase 2 — Pipeline         0.5 día
Fase 3 — CFs              0.5 día
Fase 4 — Workflows        1 día
Fase 5 — Bot              1 día
Fase 6 — KB               0.5 día
Fase 7 — WhatsApp         (incluido en WFs, no agrega tiempo)
Fase 8 — Testing          1 día
Fase 9 — Go-live          0.5 día
─────────────────────────────────────
Total:                    5 días + monitoring
```

## Cierre

Después del setup completo:
- CTA: `/TEST-BOT-GHL A` (caso comprar — N/A para clínica, ajustar a casos clínicos)
- CTA: revisión semanal del AI Response Info panel
- CTA: ajuste de prompts según primeras 50 conversaciones reales (versionar a `bot-atena-v2.md`)
