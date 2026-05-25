# Ejemplo: KB AL Odontología

> **1 bot** (Atena) | **3 KBs** total | KB transversal + Tables servicios + FAQs precios

## Distribución de KBs

| KB | Tipo | Asignada a |
|---|---|---|
| `KB-Transversal` | Web Crawler + FAQs | Bot Atena |
| `KB-Servicios-Tabla` | Tables CSV | Bot Atena |
| `KB-Custom-Responses` | FAQ manuales (Custom Bot Responses) | Bot Atena |

Total: 3 / 15 KBs (location), 3 / 7 (bot).

## KB-Transversal — fuentes

```yaml
- url: https://al-odontologia.com.ar
  modo: All URLs in Domain
  uso: web del cliente — bio Dra. Atena, servicios genéricos, dirección

- doc: bio-profesional-atena.pdf
  estructura: H1-H4
  uso: detalle de credenciales, especializaciones

- google-doc: faqs-generales (Anyone with link)
  uso: horarios, ubicación, accesibilidad
```

## KB-Servicios-Tabla — CSV

```csv
tratamiento,categoria,precio_ars,duracion_min,descripcion,info_adicional
limpieza,general,15000,30,Limpieza profesional con ultrasonido,Sin turno previo
ortodoncia_metalica,ortodoncia,250000,120,Brackets metálicos completos,Cuotas disponibles
ortodoncia_estetica,ortodoncia,350000,120,Brackets estéticos transparentes,Cuotas disponibles
implante,implantologia,180000,90,Implante titanio + corona,Requiere radiografía
blanqueamiento,estetica,80000,60,Blanqueamiento con luz LED,Consulta previa
cirugia_extraccion,cirugia,40000,45,Extracción simple,Anestesia local incluida
endodoncia,endodoncia,60000,90,Tratamiento de conducto,1 a 3 sesiones según pieza
```

## KB-Custom-Responses — FAQs

```
P: ¿Cuánto cuesta la consulta inicial?
R: La consulta cuesta $40,000 ARS + seña 50% para reservar el turno.
   La seña se descuenta del total del tratamiento.

P: ¿Trabajan con obra social?
R: Trabajamos con OSDE, Galeno, particular.
   Si tenés otra obra social, consultanos antes de coordinar.

P: ¿Atienden urgencias?
R: Sí, atendemos urgencias en horario de atención.
   Llamanos al {{custom_values.telefono_contacto}} para coordinar.

P: ¿Tienen estacionamiento?
R: Sí, contamos con estacionamiento propio sin cargo.

P: ¿Cómo es el método de pago?
R: Aceptamos efectivo, transferencia y cuotas con tarjeta.
   Para tratamientos largos (ortodoncia, implantes) tenemos planes en cuotas.
```

## Pre-launch validado

- [x] CSV UTF-8 sin nulos
- [x] Web del cliente accesible públicamente
- [x] Google Doc compartido como "Anyone with link"
- [x] FAQs cubren las 5 preguntas más frecuentes
- [x] Total KBs ≤ 7 por bot

## Post-launch operación

- Cliente revisa **AI Response Info panel** semanalmente
- Si una respuesta está mal → Thumbs Down → genera FAQ entry para corrección
- Auto Refresh del web crawler activado (catalogos cambian poco pero por si acaso)
