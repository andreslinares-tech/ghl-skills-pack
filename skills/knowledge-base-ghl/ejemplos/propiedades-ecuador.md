# Ejemplo: KB Propiedades Ecuador

> **4 bots** | **5 KBs** total | KB transversal + inventario CSV + 3 especializadas

## Distribución de KBs

| KB | Tipo | Asignada a |
|---|---|---|
| `KB-Transversal` | Web + FAQs | Orquestador + 4 especialistas |
| `KB-Inventario-Propiedades` | Tables CSV (40 props) | Bot Compra + Bot Requerimiento |
| `KB-Compra` | FAQs específicas + cláusulas | Bot Compra |
| `KB-Captacion` | FAQs + cláusula de exclusividad | Bot Captación |
| `KB-Alianza` | Política de alianzas + FAQs | Bot Alianza |

Total: 5 / 15 KBs (location). Cada bot tiene 1-2 KBs (no llega al límite de 7).

## KB-Transversal — fuentes (compartida por todos)

```yaml
- url: https://propiedadesecuador.com
  modo: All URLs in Domain
  uso: web del cliente — sobre nosotros, equipo, oficinas

- doc: licencias-profesionales.pdf
  uso: matrículas MAE, certificaciones

- google-doc: cma-analisis-mercado-zonas (Anyone with link)
  uso: análisis legal + CMA por zona

- video-transcript: presentacion-jefe.txt
  uso: tono de marca + visión del negocio
```

## KB-Inventario-Propiedades — CSV (40 propiedades)

```csv
id,sector,tipo,precio_usd,dormitorios,banos,m2_construido,m2_terreno,estado,exclusividad,link
PROP001,Samborondon,casa,250000,3,2,150,300,disponible,si,https://washi.com/...
PROP002,Via a la Costa,departamento,120000,2,1,80,0,disponible,si,https://washi.com/...
PROP003,Daule,terreno,80000,0,0,0,500,disponible,no,https://washi.com/...
... (40 filas total)
```

> Auto Refresh activado — el inventario cambia frecuentemente (ventas, nuevos listings).

## KB-Compra — FAQs específicas

```
P: ¿Cómo es el proceso de compra?
R: 1) Selección de propiedad. 2) Visita coordinada por Emilio.
   3) Reserva con seña. 4) Calificación crediticia (si aplica).
   5) Firma de promesa. 6) Escritura.

P: ¿Trabajan con crédito bancario?
R: Sí, trabajamos con BIESS, Banco Pichincha, Banco Pacífico, etc.
   Te asistimos en la calificación.

P: ¿Validan identidad?
R: Sí, antes de coordinar visita pedimos cédula para validar
   que sos comprador directo (no corredor).

P: ¿Cuál es la seña de reserva?
R: La seña estándar es 10% del valor de la propiedad.
   Aplicable al precio final si se concreta la compra.
```

## KB-Captacion — FAQs + cláusula

```
P: ¿Cómo es el contrato de exclusividad?
R: El contrato de exclusividad nos da 3 meses para vender la propiedad.
   Comisión 2.5% + IVA. Si vos vendés sin nosotros, no hay comisión
   pero sí gastos de marketing ya invertidos.

P: ¿Qué publicación hacen?
R: Publicación en nuestro portal Washi + redes + Plusvalía + Property.
   Sesión fotográfica profesional incluida.

P: ¿Plazo del contrato?
R: 3 meses renovables. Podés cancelar con 15 días de aviso.

CLÁUSULA DE EXCLUSIVIDAD (texto legal):
"El propietario otorga a Propiedades Ecuador la exclusividad de venta
de la propiedad ubicada en [DIRECCIÓN] por un plazo de 3 meses..."
```

## KB-Alianza — política

```
P: ¿Trabajan con otros corredores?
R: Sí, tenemos política de alianzas formales.
   Comisión compartida 50/50 con corredor referente.

P: ¿Qué necesitan para formalizar la alianza?
R: 1) Datos del corredor (nombre + matrícula).
   2) Confirmación escrita de la propiedad referida.
   3) Acuerdo de comisión por adelantado.

P: ¿Detectan intentos de "robo de data"?
R: Sí, no compartimos data de clientes sin acuerdo formal previo.
   Si nos pasaste un cliente, te avisamos del progreso pero
   no compartimos sus datos directos.
```

## Asignación bots ↔ KBs

```
Bot Orquestador  →  KB-Transversal
Bot Compra       →  KB-Transversal + KB-Inventario + KB-Compra
Bot Captación    →  KB-Transversal + KB-Captacion
Bot Alianza      →  KB-Transversal + KB-Alianza
Bot Requerimiento → KB-Transversal + KB-Inventario
```

Máximo: 3 KBs por bot. Margen para crecer.

## Pre-launch validado

- [x] CSV con 40 filas, UTF-8, sin nulos en `id`/`precio_usd`
- [x] Web del cliente con sitemap.xml
- [x] Google Doc CMA como "Anyone with link"
- [x] Cada bot tiene su KB especializada cargada
- [x] AI Response Info testeado: las respuestas devuelven chunks de la KB correcta
