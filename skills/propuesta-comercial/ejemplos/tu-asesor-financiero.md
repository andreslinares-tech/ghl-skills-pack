# Caso de uso · Tu Asesor Financiero

**Disparador:** Andrés tuvo reunión 1 con Ari + Anabel (Tu Asesor Financiero), pidió armar la propuesta comercial.

**Output publicado:**
- 🔗 Landing: https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/
- 🔗 v1.0 Esencial: https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/propuesta-v1.0.html
- 🔗 v2.0 Recomendada: https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/propuesta-v2.0.html

**Repo:** `andreslinares-tech/tu-asesor-financiero-propuesta` (GitHub Pages)

---

## Inputs usados (extraídos del discovery)

### Cliente

```
nombre:       Tu Asesor Financiero
slug:         tu-asesor-financiero
tagline:      Asesoramiento financiero a personas + formación de asesores
equipo:       Ari · Anabel · Eva · Cami · Mati
quote_ancla:  "Yo lo que quiero es que Ana, Eva, Mati, Cami y yo estemos
              laburando 20 o 25 horas por semana y el resto del tiempo
              estemos disfrutando de la vida."
quote_autor:  Ari · reunión 1
ecosistema:   ~200 personas (40 propios + 35 CABA + 130 Colombia)
diferencial:  9 líderes que solo venden y mentorean — TAF les entrega
              los asesores ya formados
stack_actual: HubSpot al 3% · pauta redes · WhatsApp manual
activos:      ChatGPT entrenado · 200 leads · pauta funcionando ·
              narrativa documentada
```

### Hero

```
H1 línea 1:  "Que la IA no [los coma]."        (gradient en "los coma")
H1 línea 2:  "Que les [devuelva tiempo]."      (gradient en "devuelva tiempo")
Subtítulo:   En 1 mes salimos con CRM vivo, bot Q&A operativo, 200 leads
             migrados, equipo entrenado para iterar — y horas/semana
             ahorradas medibles.
Pills:       5 sesiones · 60 min  |  5 personas en cada sesión  |
             200 leads migrados   |  1 bot Q&A interno          |
             5 workflows críticos |  USD 500 mentoring
```

### Pricing

```
GHL plan:           USD 67/mes (cuenta básica, hasta 10 usuarios)
WhatsApp:           USD 20/mes (oficial Meta) o USD 39/mes (no oficial)
Mentoring one-time: USD 500
Total mes 1:        USD 587 (estimado WhatsApp oficial)
Recurrente mes 2+:  USD 87/mes (USD 67 GHL + USD 20 WhatsApp)
```

### Sesiones

| Sesión | Foco | Bloques (60 min total) | Deliverable |
|---|---|---|---|
| **S1** | Discovery + GHL onboarding | Bienvenida (5) · Tour GHL (20) · Walk-through HubSpot (15) · Boceto pipeline v0 (15) · Cierre (5) | Workspace GHL + boceto pipeline |
| **S2** | Pipeline + 200 leads + WhatsApp | Recap (10) · Pipeline GHL en vivo (15) · CFs (10) · Import 200 leads (15) · WhatsApp setup (10) | Pipeline operativo + 200 leads + WhatsApp |
| **S3** | Bot Q&A + KB | Recap KB (5) · Diseño bot V2 (20) · Cargar KB (15) · Test sandbox (15) · Cierre (5) | Bot Q&A en sandbox + KB con 15-20 entries |
| **S4** | 5 Workflows críticos | WF1 routing (10) · WF2 mensajes etapa (12) · WF3 follow-up (10) · WF4 reactivación 160 leads (10) · WF5 nurturing (8) · Cierre (10) | 5 workflows operativos · pipeline end-to-end |
| **S5** | Bot go live + Consolidación | Refinamiento bot (15) · Bot a producción (10) · Pipeline end-to-end (15) · Cómo siguen (15) · Cierre (5) | Bot Q&A en producción + Doc "Cómo iteramos" |

### Riesgos (v2.0 only)

```
R1 · Equipo no hace tarea entre sesiones
     → Tarea explícita por persona en grupo WhatsApp + checkpoint mid-week.

R2 · Bot Q&A en S3 sin KB suficiente
     → Eva manda 20 FAQs como tarea S2. Sin esas FAQs, S3 se reagenda 3 días.

R3 · WhatsApp Meta tarda 1-3 días en aprobar plantillas
     → Decisión oficial vs no oficial cerrada con Ari pre-S1.
       Plantillas se piden en S2, aprobadas en S5.

R4 · 60 min por sesión es ajustado
     → Tareas asíncronas + soporte WhatsApp descomprimen.

R5 · Import 200 leads rompe data
     → Backup HubSpot intacto + dry-run con 10 leads antes del import completo.
```

### Horas ahorradas (v2.0 only)

| Deliverable | Hs/sem | Quién recupera |
|---|---|---|
| Pipeline migrado + routing automático | ~5-8 hs | Ana + Mati |
| Bot Q&A interno | ~6-10 hs | Eva + Cami |
| Follow-ups automáticos + reactivación | ~4-6 hs | Líderes |
| Conversaciones unificadas IG/FB/WSP | ~4-6 hs | Cami |
| **Total** | **~19-30 hs/sem** | Equipo de 5 |

### Próximos pasos

```
1. Confirman aceptación por el grupo de WhatsApp.
2. Ari + Andrés cierran decisión WhatsApp oficial vs no oficial (asíncrono).
3. Andrés crea subcuenta GHL + carga a los 5 del equipo.
4. Sumamos a Eva, Cami, Mati al grupo de WhatsApp.
5. Agendamos S1 (la "reunión 2" con el equipo completo) — arranca el reloj.
```

### Deploy

```
REPO_OWNER:  andreslinares-tech
REPO_NAME:   tu-asesor-financiero-propuesta
LIVE_URL:    https://andreslinares-tech.github.io/tu-asesor-financiero-propuesta/
```

---

## Notas del caso

- **Discovery muy completo**: Ari es ingeniero químico (técnico-de-fondo), entendió el modelo rápido. La filosofía "la IA no nos come" es del cliente, no nuestra → la pull-quote del hero potencia muchísimo.
- **Pricing acordado en reunión 1**: Andrés mencionó "4 clases = USD 300". Andrés ajustó a 5 sesiones × 60 min × 5 personas + soporte WhatsApp = USD 500.
- **Bot reclutamiento**: descartado del scope mes 1 (Andrés decidió focalizarse en pipeline + bot Q&A interno + workflows).
- **Plataforma cursos**: descartada del scope (Andrés decidió no entrar en esa área).
- **160 leads en limbo**: dato del pipeline HubSpot actual (etapa "Se cancelaron" tiene 160 negocios). Se vuelve selling point en WF4 reactivación.

---

## Archivos generados

```
ALCONSULTING/TU ASESOR FINANCIERO/
├── index.html                                       (landing selector)
├── propuesta-v1.0-tu-asesor-financiero.html         (esencial)
├── propuesta-v2.0-tu-asesor-financiero.html         (recomendada)
├── publish.sh                                       (deploy GitHub Pages)
└── .publish/                                        (cache git, ignorable)
```

Más los archivos de discovery (no publicados, locales):
- `discovery-resumen.md`
- `transcript-reunion-1-discovery.md`
- `pipeline-actual-hubspot.md`
- `export_tu_asesor_financiero_1_y_2.{md,json}`
