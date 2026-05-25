# SETUP proceso comercial — {{nombre_cliente}}

> Estructura completa del setup comercial GHL para {{nombre_cliente}}.
> Generado por skill `comercial-ghl` el {{fecha}}.

---

## Cómo usar esta carpeta

Esta carpeta contiene **todo lo necesario** para implementar el sistema comercial del cliente en GHL. Si recibís este paquete sin contexto:

1. Empezá leyendo `../PLAN-IMPLEMENTACION.md` (en raíz del proyecto)
2. Seguí el orden de las carpetas: `00 → 01 → 02 → 04 → 05 → 06`
3. Para cada carpeta, leé el contenido + cargá lo que indica en GHL UI o vía API
4. Validá con `CHECKLIST-IMPLEMENTACION.md` al final

---

## Estructura

```
SETUP proceso comercial/
├── README.md                            (este archivo)
├── CHECKLIST-IMPLEMENTACION.md          checklist completa para cargar en GHL
│
├── 00-conexion-api/                     credenciales y config
│   ├── .env.example                     template (sin valores reales)
│   ├── .gitignore                       protege .env
│   └── pasos-obtener-pit.md             cómo obtener PIT + Location ID
│
├── 01-pipeline-comercial/               pipeline + kanban
│   ├── pipeline.md
│   └── pipeline.html
│
├── 02-custom-fields-tags-values/        schema de datos
│   ├── custom-fields.md
│   ├── custom-values.md
│   ├── tags.md
│   └── payload-api.json                 (opcional, para modo automático)
│
├── 04-bots/                             bot Conversation AI
│   ├── bot-{{nombre_bot}}-vN.md         spec completa
│   ├── prompts.md                       3 campos del prompt
│   ├── base-conocimiento.md
│   ├── configuracion-tecnica.md
│   ├── pruebas-prelaunch.md
│   └── checklist-implementacion.md
│
├── 05-knowledge-base/                   KBs cargables
│   ├── README.md                        mapa KBs ↔ bots
│   ├── kb-faqs-manuales.md
│   ├── kb-tables-{{negocio}}.csv
│   ├── kb-web-crawler-config.md
│   └── kb-prelaunch-checklist.md
│
└── 06-workflows/                        workflows
    ├── INDEX.md                         catálogo
    ├── wf-XX-<nombre>.md                (uno por WF)
    └── whatsapp/                        si WhatsApp API
        ├── plantillas-meta/
        └── mensajes-sms/
```

---

## Orden de carga en GHL

Crítico — respetar este orden por dependencias:

```
1. Custom Values    (referenciados por workflows + bots)
2. Pipeline         (referenciado por workflows)
3. Custom Fields    (referenciados por bots + workflows)
4. Workflows etapa  (los que mueven el pipeline)
5. Bot              (referencia CFs + workflows custom para handoffs)
6. KBs              (referenciadas por bot)
7. Workflows bot    (los disparados por Bot Actions)
8. WhatsApp templates (si API)
```

---

## Datos del cliente

| | |
|---|---|
| **Cliente** | {{nombre_cliente}} |
| **País** | {{pais}} |
| **Tipo negocio** | {{tipo_negocio}} |
| **Canales** | {{canales}} |
| **Bots** | {{n_bots}} |
| **Etapas pipeline** | {{n_etapas}} |
| **Custom Fields** | {{n_cfs}} (en {{n_carpetas}} carpetas) |
| **Custom Values** | {{n_custom_values}} |
| **Workflows** | {{n_wfs}} |
| **KBs** | {{n_kbs}} |

---

## Pricing estimado al cliente

```
GHL plan:           ~${{costo_ghl}}/mes
WhatsApp:           ${{costo_whatsapp}}/mes
{{Si AI Employee:}} AI Employee Unlimited: $97/mes
─────────────────────────────────────
Total estimado:     ~${{total}}/mes
```

---

## Próximos pasos

1. **Implementador**: leer `PLAN-IMPLEMENTACION.md` + seguir `CHECKLIST-IMPLEMENTACION.md`
2. **Cliente**: validar accesos GHL + WhatsApp + dominios
3. **Andrés**: ejecutar `/preflight-ghl` + acompañar primeros 7 días post-launch

---

## Soporte

- **Tech**: Andrés Linares (Inflect / AL Consulting)
- **Cliente**: {{contacto_cliente}}
- **Fecha de generación**: {{fecha}}
- **Última actualización**: {{fecha_update}}
