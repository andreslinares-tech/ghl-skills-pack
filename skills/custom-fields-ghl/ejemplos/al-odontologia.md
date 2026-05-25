# Ejemplo: Custom Fields AL Odontología

## Carpetas + CFs

```
📁 Bot Atena
   - tipo_tratamiento     (TEXT) — output: "odontología general / armonización facial / implantología / cirugía"
   - motivo_consulta      (TEXT) — output: frase corta resumiendo necesidad
   - urgencia             (TEXT) — output: "Urgente / Moderada / Baja / No mencionada"

📁 Datos transversales
   - handoff_motivo       (TEXT) — output: "agendar / imagen / no_se / pedido_humano"
   - origen_campana       (TEXT)
   - turno_fecha          (TEXT) — formato "YYYY-MM-DD HH:MM"
```

## Custom Values

```
correo_de_salida           = atena@al-odontologia.com.ar
nombre_remitente           = Atena · AL Odontología
direccion_oficina          = Av. ... Neuquén
telefono_contacto          = +54 299 ...
nombre_negocio             = AL Odontología
horario_atencion           = "Lunes a viernes 9-18hs · Sábados 9-13hs"
profesional_principal      = "Dra. Atena (M.N. 12345)"
obras_sociales_aceptadas   = "OSDE, Galeno, particular"
```

## Tags

```
canal_consulta
handoff_agendar / handoff_imagen / handoff_no_se / handoff_pedido_humano
no_responde / no_asiste
turno_confirmado / sena_enviada
ganado / perdido
stop_bot / transferencia_a_humano   (auto)
```

## Total

6 CFs + 8 Custom Values + 13 tags.
