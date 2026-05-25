# Módulo 0b — Estructura de creación del ecosistema

> Transcripción cruda del curso de Andrés. Continuación del Módulo 0.
> Explica el flujo completo: discovery → infraestructura comercial.

## Visión por bloques

```
1. Preguntas + documento → reunión con el cliente
2. Cruzar las preguntas con el transcript de la reunión
   → output: respuestas completas
3. Crear la estructura comercial usando IA
   (Antigravity / Claude.ai / ChatGPT — equivalentes)
4. Output: pipeline + campos + automatizaciones + bots de IA
```

## Plataformas para hacer el cruce

Tres plataformas equivalentes:
- **Antigravity** — internamente corre Claude. Ventaja: trabajo más práctico con miembros del equipo.
- **Claude.ai** — directo. Más ordenado por proyectos y estructura.
- **ChatGPT** — también funciona.

> La gracia es que las tres dan una infraestructura. La elección depende del contexto del equipo.

## Cómo entrenar al agente con la documentación de GHL

**Andrés le pasa al agente la documentación oficial de GHL para que pueda iterar mejor.**

Workflow para entrenar el agente:

1. Tomar el link de la doc oficial de GHL (ej. el de Conversation AI / Workflow AI / Pipelines).
2. Pedirle a la IA que **estudie ese link** (deep research).
3. Esa documentación queda integrada como "infraestructura" del agente.
4. Cada vez que el agente arma un bot, pipeline, o flujo, lo hace **con la doc de GHL como base**.

> *"Esto es sumamente importante para que la IA tenga estructura y cada vez pueda iterar mejor los bots."*

## Habilidades del agente — qué genera

Una vez entrenado, el agente recibe el documento de respuestas y devuelve la **infraestructura completa**:

```
Input  → respuestas de la reunión + preguntas cruzadas
Skill  → habilidad con doc de GHL cargada
Output → pipeline comercial + custom fields + automatizaciones + bots de IA
```

Ejemplo de output: Andrés muestra que cuando termina, la IA le da:
- estructura del pipeline
- campos personalizados (custom fields)
- automatizaciones (workflows)
- bots de IA estructurados

## Cómo materializar la habilidad por plataforma

| Plataforma | Cómo se materializa la habilidad |
|---|---|
| **ChatGPT** | Crear un GPT custom con la doc cargada |
| **Claude.ai** | Crear un skill con la doc cargada |
| **Antigravity** | Igual que Claude — usa skills (corre Claude por detrás) |

> *"Estas son habilidades para hacer ciertas tareas."*

## Resumen del bloque

```
Reunión + Preguntas
   ↓ (cruce con IA)
Respuestas estructuradas
   ↓ (entrega al agente con skill GHL cargada)
Infraestructura comercial completa
```

El módulo deja como mensaje:
1. La doc oficial de GHL **entrena al agente** — no se la complican mucho, copian el link y le piden a la IA que lo estudie.
2. La habilidad (skill / GPT) queda **reutilizable** para el siguiente proyecto.
3. Próximos módulos del curso ahondan en cada parte (pipeline, custom fields, workflows, bots, KB, WhatsApp).

---

**Notas para implementación de skills**:

Esto es exactamente el patrón que estamos construyendo. Las URLs que Andrés menciona como "doc oficial de GHL para entrenar al agente" deben vivir en `~/.claude/skills/_shared/ghl-docs/docs-oficiales/` (fetched + curated a markdown), y cada skill (`pipeline-ghl`, `workflows-ghl`, etc.) las consulta.
