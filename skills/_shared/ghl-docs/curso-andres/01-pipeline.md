# Módulo 01 — Pipeline

> Transcripción del curso. Cómo Andrés crea el pipeline en GHL / SHARP.
> Caso de referencia: AL Odontología.

## Estructura siempre igual

> *"Recuerden que siempre va a ser esta misma estructura para que a la hora de cargar un proyecto sea sumamente eficiente."*

```
Pipeline → Campos Personalizados → Automatizaciones → Bot
```

Ese es el orden. No es capricho — es lógica estructural para que toda la información esté acorde.

## SHARP = High Level (white label)

> *"Cuando hable de SHARP o High Level voy a estar hablando de lo mismo, ya que SHARP es una marca blanca y nosotros le damos nuestro logo."*

Mucha gente tiene su propio High Level con marca propia. Andrés usa SHARP con marca YARN. Es la misma plataforma.

## Cómo se crea el pipeline en la plataforma

### Navegación

`Plataforma → Oportunidades → Pipelines (Secuencia)`

> En español la UI dice "Clientes Potenciales / Oportunidades". En inglés es "Opportunities / Pipelines".

### Crear

1. Click en **Crear secuencia** (Create new pipeline)
2. Nombre — ej. "Pipeline de venta"
3. Empezar a cargar etapas

## Etapas — caso AL Odontología

| # | Etapa | Tipo |
|---|---|---|
| 1 | Lead nuevo | Bot (automático) |
| 2 | Lead levanta la mano | Humano |
| 3 | Fecha ofrecida | Humano |
| 4 | Turno confirmado | Humano (mixto) |
| 5 | Consulta + diagnóstico | Humano |
| 6 | Lead no asiste a la visita | Humano |
| 7 | Seña enviada | Humano |
| 8 | Cierre ganado | Cierre |
| 9 | Cierre alerta | Cierre |
| 10 | Perdido | Cierre |

> *"Esto obviamente ya nos lo dio, nos lo fue contando el cliente. Yo esto no me lo estoy inventando."*

El pipeline sale del discovery con el cliente, no se inventa.

## Patrón de colores por tipo

Usar emojis o puntos de color para distinguir visualmente las etapas:

| Color / emoji | Significado |
|---|---|
| Punto **violeta** | Etapa automática del bot |
| Punto **azul** / **celeste** | Etapa humana |
| Punto **amarillo** | (variantes según contexto) |
| Punto **verde** | Confirmado / avanzado |
| Punto **gris** | Estado inicial / espera |

> *"Es muy importante a veces poner colores como para que identifiquen la parte humana."*

Los emojis se buscan en internet y se pegan al inicio del nombre de la etapa.

## Múltiples pipelines en una sola cuenta

> *"Ustedes pueden tener varios pipelines dentro de un mismo, sí."*

Cada cuenta de GHL/SHARP soporta múltiples pipelines simultáneos. Esto importa cuando un cliente tiene varios procesos comerciales (ej. un canal de captación + un canal de compra).

## Descripción por etapa

Cada etapa permite agregar descripción que explique qué pasa ahí. Útil para que el cliente y el equipo entiendan el flujo cuando se les pasa la cuenta.

## Resultado final

> *"Y ahora si nos vamos a Clientes Potenciales, voilà, tenemos toda la infraestructura."*

El pipeline queda visible en la vista Kanban con todas sus etapas listas para ir moviendo oportunidades.

---

## Notas para skills

- **Skill `pipeline-ghl`** debe replicar este orden estructural: pipeline + custom fields + automatizaciones + bot. Es el patrón que hace que todo lo demás se acomode.
- **Memoria `feedback_pipeline_visual_kanban.md`** — el kanban horizontal con cards (número, título, trigger violeta, SLA amarillo, fields celestes) coincide con este patrón de colores. Tu HTML output sigue la lógica.
- **Mapping bot/humano por color**: violeta=bot, azul=humano. La skill debe respetar esa convención para que los pipelines generados sean visualmente coherentes con tu trabajo previo.
- **Validación contra doc oficial**: Won/Lost/Abandoned se crean automáticamente en GHL (`docs-oficiales/01-pipelines-step-by-step.md` Step 3). En tu pipeline AL Odontología las llamás "Cierre ganado / Cierre alerta / Perdido" — son las equivalentes en español. La skill no debe listar Won/Lost como etapas a crear manualmente, solo documentarlas como salidas finales.
- **Pipelines múltiples**: la skill debe preguntar al iniciar si el cliente requiere 1 o varios pipelines. AL Odontología usa 1 maestro. Propiedades Ecuador puede usar 1 maestro o separados por canal — depende del caso.
