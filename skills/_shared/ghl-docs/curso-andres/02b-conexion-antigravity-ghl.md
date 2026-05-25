# Módulo 02b — Conexión Antigravity ↔ GHL (carga automática de campos)

> Transcripción del curso. Anexo técnico al módulo 02.
> Cómo Andrés conecta Antigravity (con Claude por detrás) directamente con GHL para crear custom fields automáticamente vía API.

## Por qué importa

> *"Yo tenía que cargar a mano 50 de estas y no terminamos más."*

Para proyectos con muchos campos (20-50+), cargar manual es inviable. Antigravity con MCP de GHL los crea instantáneamente.

---

## Setup en 4 pasos

### Paso 1 — Crear archivo `.env` en el proyecto

En Antigravity, dentro del proyecto del cliente (ej. `al-odontologia`):

> *"Quiero que me crees el archivo `.env`. Este archivo `.env` lo que hace es guardar nuestras claves."*

El `.env` necesita 2 valores:
- `GHL_PIT_TOKEN`
- `GHL_LOCATION_ID`

### ⚠️ Reglas de seguridad

> *"Estas claves jamás lo deben compartir con nadie. Esto nunca se debe subir cuando suben todo a GitHub o alguna plataforma."*

- ✅ Antigravity las detecta y las deja solo en la computadora local
- ❌ Nunca subir `.env` a git (agregar a `.gitignore`)
- ❌ Nunca compartir el PIT token

---

### Paso 2 — Obtener `GHL_LOCATION_ID`

`Configuración → Perfil de empresa → ID de la ubicación`

Copiar el valor. Es el identificador único de la cuenta del cliente.

> *"El location ID es referencia a la cuenta para que sepa qué es esta."*

---

### Paso 3 — Crear `GHL_PIT_TOKEN` (Private Integration Token)

1. `Integraciones → Privado → Crear nueva integración`
2. **Nombre**: nombre del cliente (ej. "AL Odontología")
3. **Seleccionar ámbitos** (scopes) — qué puede ver/hacer la integración
   - Permisos de lectura (read)
   - Permisos de escritura (write) — editar contactos, asociaciones, cursos, formularios, etc.
4. **Crear → Confirmar**
5. Copiar el **PIT Token** que aparece

> *"Los ámbitos son los que nos permiten ver, por ejemplo, lo que puede ver la plataforma y lo que puede ver la interconexión."*

---

### Paso 4 — Probar la conexión

En Antigravity:
- Pegar PIT token y Location ID en `.env`
- Pedirle a la IA: *"hace una prueba — ¿podés conectarte a la cuenta?"*
- Esperar el test
- Confirmación: *"la conexión está OK"*

---

## Uso — crear custom fields automáticamente

### Workflow probado

1. **Crear la carpeta primero** en GHL UI (`Configuración → Campos Personalizados → Nueva carpeta`)
2. Volver a Antigravity y darle:
   - **Lista de campos** a crear (copy-paste o screenshot)
   - **Nombre de la carpeta destino**
3. Decir: *"Quiero que me crees estos campos personalizados en la carpeta [nombre]"*
4. Esperar
5. Refrescar GHL — los campos aparecen creados

### Quirk operativo

> *"A veces sí lo toma o no, pero siempre creé en la carpeta antes."*

- Crear carpeta primero **a mano en la UI** mejora la consistencia
- Si Andrés deja que la IA cree carpeta + campos en la misma operación, **a veces no funciona**
- Workaround: separar — carpeta manual, campos vía API

### Screenshot vs copy-paste

> *"Si usan pantallazo recuerden que les consume más tokens."*

Para listas de campos largas, **copy-paste de texto** es más eficiente que screenshot. El screenshot solo se justifica si la fuente original es visual (ej. otra UI sin opción de copiar).

---

## Notas para skills

- **Skill `custom-fields-ghl` modo dual**:
  1. **Modo documental** (default) — genera markdown con lista de campos. El usuario los carga manual.
  2. **Modo automático** (si hay `.env` con credenciales) — invoca al MCP de GHL para crearlos vía API.
- **Pre-check** — antes del modo automático, la skill debe correr `/preflight-ghl` (ya existe en `OLYMPUS/olympus-team/skills/preflight-ghl/`) para validar que las credenciales están vigentes y los scopes son correctos.
- **Patrón `.env`** — la skill debe generar también el bloque para `.env.example` (sin valores) y agregar `.env` a `.gitignore` automáticamente cuando inicializa el proyecto del cliente.
- **Scopes mínimos requeridos** para crear custom fields:
  - Probable: `customFields.write`, `customFields.readonly`, `locations.readonly`
  - Verificar contra la doc oficial de GHL API (URL no provista todavía).
- **Carpeta primero, campos después** — la skill debe siempre seguir este orden, no intentar crearlos en una sola operación. Documentar este quirk en el playbook.
- **Reutilización entre clientes** — el patrón de crear PIT por cliente significa que cada cliente tiene su propio `.env` en su propia carpeta. La skill debe respetar la separación: el `.env` vive en `<proyecto-cliente>/.env`, no global.
