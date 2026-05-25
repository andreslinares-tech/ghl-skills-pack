# Plantilla — Custom Fields organizados por bot

> Memoria `feedback_bot_custom_fields_text.md`: TEXT + carpeta por bot.

## Estructura general

```
📁 Bot {{nombre_bot}}
   - {{campo_1}}_text          (TEXT, una sola línea)
   - {{campo_2}}_text          (TEXT)
   - ...

📁 Datos transversales
   - handoff_motivo            (TEXT)
   - origen_campana            (TEXT)
   - notas_calificacion        (TEXT)
```

## Reglas obligatorias

| Regla | Detalle |
|---|---|
| **Tipo** | Single Line Text siempre cuando lo llena bot Conversation AI |
| **Naming** | snake_case sin tildes ni espacios |
| **Carpeta** | una por bot (orquestador + cada especialista) |
| **Output Example** | obligatorio — lista variantes esperadas separadas por `/` |

## Template por campo

```yaml
nombre: tipo_tratamiento
tipo: Single Line Text
carpeta: Bot Atena
descripcion: |
  En este campo guarda el tipo de tratamiento que motiva la consulta
  del paciente. Si es más específico, mapealo al más cercano.
output_example: "odontología general / armonización facial / implantología / cirugía"
llenado_por: bot (Add Contact Info action)
usado_por:
  - workflow: wf-routing-tratamiento
  - bot prompt: "Si tipo_tratamiento es 'cirugía', enviar handoff inmediato"
```

## Add Contact Info action (4 campos del modal)

> Memoria `feedback_ghl_add_contact_info_format.md`: el modal tiene 4 campos. NO omitir el último.

| Campo (UI) | Valor del template arriba |
|---|---|
| **Action Name** | "Actualizar tipo de tratamiento" |
| **Which contact field to be updated** | `tipo_tratamiento` |
| **What to update in the field** | la descripción |
| **Output Example** | la lista separada por `/` |

## Filtros de reporte → tags, no CFs

> Memoria: filtros precisos se hacen con **tags**, no con CFs (porque los CFs son TEXT libre).

Ejemplo:
- ❌ Filtrar Smart List por `tipo_tratamiento = "cirugía"` (frágil — el bot puede escribir "cirugia" o "Cirugía")
- ✅ Bot aplica tag `tratamiento_cirugia` cuando el TEXT matchea, y filtramos por tag
