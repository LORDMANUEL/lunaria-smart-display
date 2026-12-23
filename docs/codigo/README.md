# Código documentado línea por línea · Lunaria V11

**1555 líneas de código original, configuración de despliegue y pruebas**, distribuidas en 32 archivos. Cada fila enlaza el número exacto del código en GitHub y explica el propósito de la línea. Las líneas extensas contienen varias instrucciones: resumimos su operación completa o los selectores y propiedades relevantes, preservando el código sin cambiar la lógica.

El JavaScript de producción se mantiene como se probó en Nexus. No se reformatea ni se duplican las bibliotecas de terceros (GSAP, Three.js, JSZip); conservan sus fuentes y licencias respectivas. En cada actualización de código, revisar los números de línea y actualizar su SHA-256.

| Archivo | Líneas | Referencia |
|---|---:|---|
| `dist/app.js` | 215 | [Explicación línea por línea](dist-app-js.md) |
| `dist/studio.js` | 49 | [Explicación línea por línea](dist-studio-js.md) |
| `dist/index.html` | 34 | [Explicación línea por línea](dist-index-html.md) |
| `install.sh` | 57 | [Explicación línea por línea](install-sh.md) |
| `uninstall.sh` | 13 | [Explicación línea por línea](uninstall-sh.md) |
| `deploy/lunaria.conf.template` | 21 | [Explicación línea por línea](deploy-lunaria-conf-template.md) |
| `deploy/nginx-container.conf` | 28 | [Explicación línea por línea](deploy-nginx-container-conf.md) |
| `compose.yaml` | 26 | [Explicación línea por línea](compose-yaml.md) |
| `tests/check.py` | 34 | [Explicación línea por línea](tests-check-py.md) |
| `dist/ambient-v9.css` | 56 | [Explicación línea por línea](dist-ambient-v9-css.md) |
| `dist/donghua-v11.css` | 127 | [Explicación línea por línea](dist-donghua-v11-css.md) |
| `dist/media-v8.css` | 21 | [Explicación línea por línea](dist-media-v8-css.md) |
| `dist/premium.css` | 166 | [Explicación línea por línea](dist-premium-css.md) |
| `dist/studio.css` | 57 | [Explicación línea por línea](dist-studio-css.md) |
| `dist/themes-v10.css` | 88 | [Explicación línea por línea](dist-themes-v10-css.md) |
| `dist/themes.css` | 70 | [Explicación línea por línea](dist-themes-css.md) |
| `dist/widgets.css` | 74 | [Explicación línea por línea](dist-widgets-css.md) |

**Servidor y paquetes:** [referencia de 419 líneas adicionales en 15 archivos](servidor-distribucion.md).

## Flujo de aplicación

1. index.html define los elementos y carga hojas CSS, JSZip, app.js y Studio.
2. app.js recupera preferencias locales, inicializa el carrusel y renderiza widgets; cada cambio persiste solo en navegador.
3. Studio registra tarjetas con el puente LunariaDeck, ejecuta HTML en iframe sandbox y desmonta widgets fuera de vista.
4. Nginx sirve dist en Debian o contenedor; HTTPS lo puede proporcionar un proxy reverso.
5. tests/check.py valida integridad de las referencias y archivos, no equivale a pruebas físicas de Silk.

[Arquitectura](../ARCHITECTURE.md) · [Manual](../MANUAL.md) · [README](../../README.md)
