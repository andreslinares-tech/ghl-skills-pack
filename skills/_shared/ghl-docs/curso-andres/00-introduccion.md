# Módulo 0 — Introducción + Documentación

> Transcripción cruda del curso de Andrés sobre cómo armar un proyecto completo en Go High Level.
> Fuente: Andrés Linares (Inflect / AL Consulting).

## Idea general

Cómo hacer un proyecto completo dentro de Go High Level con una estructura simple y práctica.

Siempre que se desarrolla un proyecto se trabaja con **cierta documentación base**. La idea de este módulo es mostrar cómo armar esa documentación antes de tocar GHL.

## El paso cero — documentación pre-reunión

Andrés tiene **una serie de preguntas estructuradas** que le hace al cliente sobre:
- la clínica / el negocio
- los servicios y los precios
- el proceso comercial
- la operación de la agenda

Este documento de preguntas es lo que le permite cubrir todo lo que necesita para diseñar el sistema.

**Tres versiones del documento de discovery**:
1. **Base** — preguntas genéricas para cualquier nicho.
2. **Rubro inmobiliario** — variante específica.
3. **Clínicas estéticas** — variante específica.

Aunque tres versiones, el mismo proceso aplica para cualquier nicho.

> Este documento es el punto cero. Ir a la primera reunión con estas preguntas ahorra muchísimas horas de trabajo.

## Workflow del paso cero

```
1. Documento de preguntas (base/inmobiliario/clínicas)
   ↓
2. Reunión con el cliente — usar Fathom para grabar y transcribir
   ↓
3. Cruzar el transcript con las preguntas vía IA → reporte completo
   ↓
4. El reporte armado se integra a la IA (agente con habilidades cargadas)
   que desarrolla todo el ecosistema comercial
```

### Herramienta de grabación: Fathom

Fathom se mete en la reunión, graba, saca la transcripción y arma un resumen. Andrés la usa por defecto.

### Cruce con IA

Las preguntas + el transcript de la reunión se cruzan con IA. El output es:

> *La reunión ya con todas las respuestas en completo.*

Ese documento integrado se le pasa al agente de IA con habilidades cargadas, que desarrolla todo el ecosistema comercial (pipeline + bots + workflows).

## Resumen

> El punto cero, la base: ir a la primera reunión con las preguntas estructuradas y luego cruzar transcript + preguntas con IA. Eso ahorra horas y deja el material listo para que el agente arme la infraestructura.

---

**Plantilla operativa asociada**: ver [`../../plantillas/reunion-1-discovery-template.md`](../../plantillas/reunion-1-discovery-template.md) para el cuestionario de discovery (versión clínica/odontología) que Andrés usa en Reunión 1.
