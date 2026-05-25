# Plantilla — Web Crawler config

> Cargar manualmente en GHL UI: `AI Agents → Knowledge Base → [KB] → Add Source → Web Crawler`.

## 3 modos de profundidad

| Modo | Cuándo usar |
|---|---|
| **Exact URL** | una página específica (ej. `/precios/`) |
| **All URLs with Path** | subdirectorio (ej. `/servicios/*`) |
| **All URLs in Domain** | sitio completo (cuidado con 4,000 URL límite) |

## ⚠️ Quirk crítico

> Si ingresás URL con path (ej. `empresa.com/promo`), el crawler identifica el **dominio raíz** (`empresa.com`) y rastrea **TODAS las URLs** asociadas, no solo el path.
>
> Para limitar al path, usar modo **All URLs with Path** explícito.

## Configuración cliente típico

### Inmobiliaria

```yaml
- url: https://propiedadesecuador.com
  modo: All URLs in Domain
  uso: web del cliente con info general

- url: https://washi.com/propiedades-ecuador
  modo: All URLs with Path
  uso: portal de inventario (40 propiedades)
```

### Clínica

```yaml
- url: https://al-odontologia.com.ar
  modo: All URLs in Domain
  uso: web del cliente con servicios + bio profesional

- url: https://al-odontologia.com.ar/blog
  modo: All URLs with Path
  uso: blog con educación dental
```

## Pre-launch checklist Web Crawler

- [ ] URLs públicas (no requieren login)
- [ ] Sitemap.xml accesible (mejora la indexación)
- [ ] Sin redirects rotos
- [ ] Texto principal accesible sin JS pesado (el crawler tiene problemas con SPAs)
- [ ] `robots.txt` no bloquea el rastreo

## Auto Refresh

GHL refresca automáticamente las URLs entrenadas. Frecuencia configurable. Útil para:
- Catálogos de productos cambiantes
- Listados de servicios actualizados
- Precios en página

## Casos donde Web Crawler NO es ideal

| Caso | Mejor alternativa |
|---|---|
| Inventario dinámico (40+ items con datos estructurados) | Tables CSV |
| Precios fijos / términos legales | FAQ manual |
| Documentación interna no publicada | PDF/DOCX upload |
| Datos sensibles | Rich Text manual |
