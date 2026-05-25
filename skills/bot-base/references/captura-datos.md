# Captura de datos en el prompt

El modelo mental que hay que tener:

> **El Bot Action "Add Contact Info" no pregunta. Solo guarda.**
> **El prompt pregunta. Sin instrucción explícita en el prompt, no hay pregunta.**

Por eso la captura de datos se implementa en **dos lugares simultáneos**: el Bot Action lo habilita, el prompt lo activa.

---

## Campos que se capturan automáticamente (sin prompt ni Bot Action)

**Email y phone** se actualizan automáticamente en el contacto en background cuando el usuario los menciona en la conversación. No hace falta configurar Add Contact Info para estos dos.

Pero **sí** hace falta que el prompt le pida al bot preguntar por ellos, si no, el bot nunca los va a pedir y el usuario rara vez los da espontáneamente.

---

## Sintaxis mandatory instruction (el patrón canónico)

Esta sintaxis va siempre en el campo **Additional Information**, como último sub-bloque. Es la sintaxis oficial documentada por GHL.

### Patrón base

```
###mandatory instruction: antes de [acción final], siempre inicia la conversación preguntando estos datos uno tras otro:
1. Pregunta el nombre del contacto.
2. Pregunta el email del contacto.
3. Pregunta el teléfono del contacto.
4. Pregunta [campo custom 1].
5. Pregunta [campo custom 2].
```

### Reglas sobre este patrón

- **Literal `###mandatory instruction`**: el triple hash y el texto en inglés son parte del patrón que GHL reconoce con más peso. No traducir esa línea.
- **"antes de [acción final]"**: anclar la captura a un momento concreto (antes de agendar, antes de pagar, antes de mandar el link). Sin ancla, el bot pregunta en cualquier momento y rompe el flow.
- **"uno tras otro"**: evita que el bot dispare las 5 preguntas juntas en un solo mensaje. Fuerza secuencia.
- **Numerar**: mantiene orden. El bot sigue el orden literal.
- **Una instrucción por ítem**: "Pregunta el [campo]". No mezclar ("pregunta el nombre y el email") porque entonces el bot los junta en un mensaje.

### Ejemplo aplicado — lead qualification con booking

```
###mandatory instruction: antes de agendar la cita, siempre inicia la conversación preguntando estos datos uno tras otro:
1. Pregunta el nombre del contacto.
2. Pregunta el email del contacto.
3. Pregunta el teléfono del contacto.
4. Pregunta el nombre del negocio del contacto.
5. Pregunta la fecha de nacimiento del contacto.
```

Si alguno de estos campos necesita guardarse en el CRM (más allá de email/phone que ya se guardan solos), hay que configurar **Add Contact Info** con el field correspondiente.

---

## Configurar Add Contact Info + Prompt: la dupla

Para cada campo custom que se quiera capturar y guardar, seguir estos 2 pasos:

### Paso 1 — Configurar Add Contact Info
Bot Goals > Setup your Actions > Add Contact Info > Añadir acción:

- **Action Name**: "Actualizar [campo]"
- **Which contact field to be updated**: seleccionar el campo del dropdown
- **What to update in the field**: descripción del campo ("Este es el nombre del negocio del contacto")

### Paso 2 — Agregar la pregunta al prompt
En el Additional Information, asegurar que el mandatory instruction incluya ese campo en la lista numerada.

**Sin el paso 2, el Add Contact Info queda configurado pero nunca dispara**, porque el bot nunca pregunta.

---

## Campos custom (Custom Fields)

Los custom fields se crean primero en **Settings > Custom Fields** del CRM, antes de configurar el Add Contact Info. No se pueden crear desde el Bot Action.

Tipos de custom field comunes en los bots de Patricio:

| Tipo | Ejemplo de uso |
|---|---|
| Text | RUT, nombre del negocio, URL de IG |
| Large Text | descripción del problema, notas del lead |
| Number | ingresos mensuales, cantidad de empleados |
| Date | fecha de nacimiento, fecha preferida de cita |
| Dropdown | nivel de facturación (A/B/C), servicio interesado |
| Multiple Options | servicios que le interesan (pueden ser varios) |

**Para dropdown y multiple options**: el bot necesita las opciones disponibles explícitas en el prompt, si no va a inventar una. Agregar al Additional Information:

```
# Campo "Nivel de facturación":
<context>
Opciones válidas: A (>$10M/año), B ($1M-10M/año), C (<$1M/año).
Si el contacto da un número, mapéalo a una de estas letras antes de guardar.
</context>
```

---

## Límites de Add Contact Info

Add Contact Info tiene un **tope de fields por bot**. Si hay que capturar muchos datos (ej: formulario extenso de onboarding con 12 campos), la estrategia es:

1. Capturar los 4-5 más críticos con Add Contact Info dentro del bot
2. Configurar un **Trigger Workflow** que dispare cuando el bot termina la captura básica
3. Dentro del workflow, usar múltiples "Update Contact Field" actions para los campos restantes que se extraen de la conversación

Esto reparte la carga y evita exceder el límite.

---

## Diagnóstico rápido: el bot no está guardando el campo X

Checklist cuando Patricio reporta "configuré Add Contact Info pero el campo no se guarda":

1. **¿El custom field existe en Settings > Custom Fields?** Si no existe, crear primero.
2. **¿El Add Contact Info está configurado para ese field exacto?** Verificar el dropdown.
3. **¿El Additional Information tiene el mandatory instruction con ese campo en la lista numerada?** Este es el error más frecuente.
4. **¿El campo del contacto está vacío?** Add Contact Info solo actualiza campos vacíos. Si el contacto ya tenía un valor, no lo sobreescribe.
5. **¿El bot realmente está preguntando?** Abrir la conversación en Conversations y revisar. Si no pregunta, es problema del prompt (paso 3). Si pregunta pero no guarda, es problema del Add Contact Info (paso 2).
6. **¿El usuario está contestando con un formato que la IA entiende?** Ej: para DOB, si el user escribe "tengo 35", la IA no puede guardar eso como fecha. Agregar en el prompt: "si el usuario da su edad en vez de la fecha, pedile la fecha completa".

---

## Patrón de captura progresiva (para bots largos)

Para conversaciones de lead qualification largas donde pedir 5 datos al inicio mata el engagement, alternativa:

```
###mandatory instruction: durante la conversación, captura estos datos en el orden indicado, **entre respuesta y respuesta del Script**, no todos al inicio:
1. Después del saludo inicial, pide el nombre del contacto.
2. Después de la pregunta 2 del Script, pide el email del contacto.
3. Antes de proponer agendar la cita, pide el teléfono y la fecha de nacimiento.
```

Esto distribuye la fricción de la captura a lo largo del flow en vez de concentrarla al inicio. Cambia la percepción del contacto: pasa de "formulario disfrazado de chat" a "conversación natural que pide lo necesario cuando es necesario".
