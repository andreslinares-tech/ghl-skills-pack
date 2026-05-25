# Plantilla — FAQs manuales (Custom Bot Responses)

> Para datos críticos donde no se permite variación creativa del LLM (precios, términos legales, datos exactos).
> Cargar manualmente en GHL UI: `AI Agents → Knowledge Base → [KB] → Custom Bot Responses`.

## Formato canónico

Cada FAQ es un par Pregunta-Respuesta:

```
P: <pregunta exacta>
R: <respuesta literal — el LLM no la varía>
```

## FAQs típicas por rubro

### Clínica (AL Odontología)

```
P: ¿Cuánto cuesta la consulta?
R: La consulta cuesta $40,000 ARS + seña 50% para reservar el turno. La seña se descuenta del total del tratamiento.

P: ¿Trabajan con obra social?
R: Trabajamos con OSDE, Galeno, particular. Si tenés otra obra social, consultanos antes de coordinar.

P: ¿Dónde están ubicados?
R: Atendemos en Av. ... Neuquén, Argentina. La dirección exacta te la pasamos al confirmar el turno.

P: ¿Qué tratamientos hacen?
R: Odontología general, ortodoncia, implantología, blanqueamiento, cirugía oral, armonización facial.

P: ¿Cuál es el horario?
R: Lunes a viernes 9 a 18hs. Sábados 9 a 13hs. Domingos cerrados.
```

### Inmobiliaria (Propiedades Ecuador)

```
P: ¿Cuál es la comisión por venta?
R: La comisión estándar es del 3% del precio de venta + IVA. En contrato de exclusividad, se reduce al 2.5%.

P: ¿Trabajan con crédito bancario?
R: Sí, trabajamos con todos los bancos principales. Te asistimos en el proceso de calificación si necesitás.

P: ¿Qué zonas cubren?
R: Operamos en Guayaquil, Samborondón, Vía a la Costa, Daule. Para otras zonas, consultanos.

P: ¿Tienen propiedades en exclusividad?
R: Sí, manejamos 40 propiedades en exclusividad. Podés ver el inventario completo en {{custom_values.link_portal_propiedades}}.
```

## Reglas

- ✅ Respuestas literales (sin variación)
- ✅ Datos exactos (precios, horarios, direcciones)
- ✅ Cláusulas legales si aplican
- ✅ CTA al final si corresponde
- ❌ No inventar
- ❌ No usar variables `{{X}}` (la KB no las renderiza igual que workflows)

## Cuándo usar FAQ manual vs Web Crawler / Documents

| Tipo de info | Mejor fuente |
|---|---|
| **Precios fijos** | ✅ FAQ manual |
| **Términos legales** | ✅ FAQ manual |
| **Datos de contacto** | ✅ FAQ manual |
| **Catálogo de servicios genérico** | Documentos PDF/DOCX |
| **Inventario dinámico** | Tables CSV |
| **Sitio web del cliente** | Web Crawler |

## Feedback Loop

Después del go-live, monitorear con **Thumbs Down** en el chat. Cada thumbs down genera **automáticamente** una FAQ entry para corrección manual.
