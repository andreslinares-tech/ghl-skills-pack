# Ejemplo: Custom Fields Propiedades Ecuador

## 6 carpetas, 22 CFs

```
📁 Bot Orquestador (3 CFs)
   - canal_detectado         (TEXT) — "compra / captacion / alianza / requerimiento"
   - bifurcacion_compra      (TEXT) — "interesa_propiedad_listada / busca_otra"
   - intent_inicial          (TEXT)

📁 Bot Compra — Emilio (5 CFs)
   - presupuesto             (TEXT)
   - forma_pago              (TEXT) — "cash / credito_bancario / mixto"
   - es_corredor_directo     (TEXT) — "directo / intermediario / no_definido"
   - cedula_validada         (TEXT)
   - propiedad_interes_id    (TEXT)

📁 Bot Captación — Katherine (5 CFs)
   - tipo_propiedad          (TEXT) — "casa / departamento / terreno / oficina / local"
   - zona_propiedad          (TEXT)
   - estado_legal            (TEXT)
   - es_propietario_real     (TEXT)
   - tiempo_vendiendo        (TEXT)

📁 Bot Alianza — Katherine (4 CFs)
   - propiedad_referida      (TEXT)
   - corredor_data           (TEXT) — nombre + matrícula
   - formalidad_acordada     (TEXT)
   - matricula_validada      (TEXT)

📁 Bot Requerimiento — Katherine (4 CFs)
   - tipo_activo_buscado     (TEXT)
   - zona_buscada            (TEXT)
   - presupuesto_buscador    (TEXT)
   - uso_proyectado          (TEXT) — "vivienda / inversion / comercial / industrial"

📁 Datos transversales (3 CFs)
   - handoff_motivo          (TEXT)
   - origen_campana          (TEXT)
   - notas_calificacion      (TEXT)
```

## Custom Values (13)

```
correo_de_salida              = info@propiedadesecuador.com
nombre_remitente              = Propiedades Ecuador
direccion_oficina             = Av. ... Guayaquil
telefono_contacto             = +593 ...
nombre_negocio                = Propiedades Ecuador
horario_atencion              = "Lunes a sábado 9-18hs"
link_portal_propiedades       = https://washi.com/propiedades-ecuador
zonas_operacion               = "Guayaquil, Samborondón, Vía a la Costa, Daule"
licencia_profesional          = "MAE-..."

# Multi-responsable
link_calendario_emilio        = https://calendly.com/emilio-cordoba
link_calendario_katerin       = https://calendly.com/katerin-alfaro
nombre_emilio                 = Emilio Córdoba
nombre_katerin                = Katherine Alfaro
```

## Tags (27)

```
# Canales
canal_compra / canal_captacion / canal_alianza / canal_requerimiento

# Bifurcación canal compra
compra_propiedad_listada / compra_busca_otra

# Validaciones
validar_corredor / validar_cedula / corredor_directo / corredor_intermediario

# Calificación
calificado / descartado_corredor / descartado_sin_presupuesto

# Handoffs
handoff_compra / handoff_captacion / handoff_alianza / handoff_requerimiento

# Estados pipeline
visita_agendada / visita_realizada / negociacion / seguimiento_activo
oportunidad_futura / exclusividad_firmada / sin_exclusividad
```

## Modo de carga

Recomendado: **modo automático** vía PIT (`curso-andres/02b-conexion-antigravity-ghl.md`).
22 CFs es suficiente volumen para justificar la API.
