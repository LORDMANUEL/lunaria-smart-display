# Arquitectura
Navegador (Echo Show/Silk, móvil, PC) → HTTP(S) → Nginx → archivos estáticos de Lunaria.
Los servicios externos son accesos directos desde el navegador; no hay proxy de cuentas ni backend de streaming.

- `dist/index.html`: interfaz y controles.
- `dist/app.js`: temas, carrusel, alarmas, tareas, radio, reproducción y EPUB.
- `dist/studio.js`: creación y ejecución local de widgets en iframe sandbox, sin acceso al almacenamiento del panel ni conexión arbitraria.
- `dist/*.css`: estilos responsive, animaciones ambientales, expresiones y estados.
- `dist/*.webp`, `dist/orbit-loop.mp4`: arte y loop propios de la aplicación.
- `dist/vendor/`, `dist/jszip.min.js`: dependencias de ejecución incorporadas.
- `deploy/`: plantilla Nginx; `install.sh` y `uninstall.sh`: instalación y operación.
- `tests/`: comprobaciones reproducibles.

Preferencias, alarmas, tareas, favoritos y widgets: localStorage; medios locales y EPUB: IndexedDB. No se guardan credenciales de Spotify ni ChatGPT. No hay almacenamiento en el servidor. Las animaciones se reducen cuando los widgets no están en pantalla o el documento no es visible.

## Desarrollo
Editá los archivos directamente y serví `dist/` por HTTP. Cambiá la versión de las referencias JS/CSS al modificarlas. Para nuevas imágenes, mantené WebP comprimido y fondos 2:1. Evitá agregar videos pesados o claves privadas.

```bash
bash -n install.sh uninstall.sh
node --check dist/app.js
node --check dist/studio.js
python3 tests/check.py
```
