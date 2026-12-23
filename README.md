<div align="center">

# ☾ Lunaria · Smart Display

**Una pantalla que se siente tuya.**  
Reloj animado · Radio · Apps · Lectura · Tareas · Widgets

**Creado por Luis Manuel Fajardo Rivera / Lunaria Studio** · V11

[▶ Probar en vivo](https://nexusmedi.org/lunaria/) · [Manual ilustrado](docs/MANUAL.md) · [Instalar](#instalar-en-debian-1213) · [Código documentado](docs/codigo/README.md)

</div>

Panel inteligente web para Echo Show 5, tablets, PC y pantallas de escritorio.
**Versión 11 — 23 de diciembre de 2026.**

<p align="center">
<a href="docs/media/lunaria-demo.mp4"><img src="docs/media/lunaria-preview.gif" alt="Lunaria en movimiento: primavera e invierno" width="920"></a>
</p>

[Ver captura de alta resolución](docs/media/01-reloj-primavera.jpg)

**[▶ Ver demostración en MP4 (21 s)](docs/media/lunaria-demo.mp4)** · **[Probar Lunaria en vivo](https://nexusmedi.org/lunaria/)**

![Licencia](https://img.shields.io/badge/licencia-Uso%20personal-gold) ![Static](https://img.shields.io/badge/HTML%20CSS%20JS-sin%20build-blue) ![Debian](https://img.shields.io/badge/Debian-12%20%7C%2013-red)

### Galería de la interfaz real

| Invierno | Cyberpunk | Kawaii |
|---|---|---|
| ![Reloj invierno](docs/media/02-reloj-invierno.jpg) | ![Reloj Cyberpunk](docs/media/03-reloj-cyberpunk.jpg) | ![Reloj Kawaii](docs/media/04-reloj-kawaii.jpg) |

| Radio | Apps | Tareas |
|---|---|---|
| ![Radio](docs/media/05-radio-anime.jpg) | ![Apps](docs/media/06-apps.jpg) | ![Tareas](docs/media/07-tareas.jpg) |

| EPUB | Studio | Temas |
|---|---|---|
| ![EPUB](docs/media/08-lectura-epub.jpg) | ![Studio](docs/media/09-studio.jpg) | ![Temas](docs/media/10-ajustes.jpg) |

Capturas y demo obtenidas de la aplicación publicada; tareas de ejemplo. La demostración no requiere audio. Las animaciones se ejecutan en el navegador.

## Funciones
- Reloj grande con diecisiete temas y efectos ambientales específicos; indicador de alarma solo cuando existe una activa.
- Carrusel táctil circular: reloj, radio, apps, tareas, lectura EPUB, Studio, alarmas y ajustes.
- Radio por internet, reproductores oficiales de YouTube, Spotify y TikTok cuando admiten incrustación.
- Fondos WebP, video local, configuraciones y favoritos guardados en el navegador.
- Studio: widgets de HTML/CSS/JS con animación GSAP y Three.js, ejecutados en un iframe aislado.
- Sin cuenta, base de datos, API de pago ni proceso de compilación obligatorio.

## Descargas · V11.0.0

[Ver release v11.0.0 y paquetes](https://github.com/LORDMANUEL/lunaria-smart-display/releases/tag/v11.0.0) · [Manual de paquetes](docs/PAQUETES.md) · [Pruebas y límites](docs/QA-11.0.0.md)

- Debian amd64/arm64: `.deb` con servicio systemd y arranque automático.
- Windows x64: ZIP con `Lunaria.exe` portable, acceso localhost y scripts de servicio Windows.
- Servidor embebido en Go: por defecto `http://127.0.0.1:8787/`, sin dependencias de Node/Python/Nginx.

## Instalar en Debian 12/13

```bash
sudo apt update
sudo apt install -y git
git clone https://github.com/LORDMANUEL/lunaria-smart-display.git
cd lunaria-smart-display
sudo bash install.sh
```

El instalador configura Nginx para servir solo la carpeta de la aplicación en el puerto **8080**, activa el servicio al arranque y verifica la respuesta HTTP local.
En el Echo, decí «Alexa, abre Silk» y escribí `http://IP_DEL_SERVIDOR:8080/`.
El servidor debe estar accesible desde la red del Echo.

Puerto alternativo: `sudo bash install.sh 8090` (puerto libre). En equipos con Nginx ya configurado, revisá el puerto antes de instalar. El instalador no reemplaza el sitio por defecto ni otros sitios.

## Alternativa: Docker Compose (servidores con otros servicios)

En un servidor Debian o Ubuntu que ya tenga Docker y Compose, esta opción no instala Nginx en el sistema ni ocupa los puertos 80/443:

```bash
git clone https://github.com/LORDMANUEL/lunaria-smart-display.git
cd lunaria-smart-display
docker compose up -d --wait
docker compose ps
```

Acceso: `http://IP_DEL_SERVIDOR:8080/`. Contenedor Nginx sobre Debian 12, con usuario sin privilegios, recursos limitados, healthcheck, sistema de archivos de solo lectura y reinicio automático. Imagen fijada por digest.

Para otro puerto, `LUNARIA_PORT=8090 docker compose up -d --wait`. Si usás un proxy HTTPS local, limitá `LUNARIA_BIND` a la dirección privada desde la cual se conecta el proxy. Para persistir estas opciones, definilas en un archivo `.env` local (no se sube al repo).

Actualización: `git pull --ff-only && docker compose up -d --wait`. Detener solo Lunaria: `docker compose down`.

## Vista previa sin instalar
Desde el repositorio:
```bash
python3 -m http.server 8080 --bind 127.0.0.1 --directory dist
```
Abrí http://localhost:8080/ en el navegador del mismo equipo.

## Operación y mantenimiento
```bash
sudo systemctl status nginx
sudo journalctl -u nginx -n 30 --no-pager
curl -I http://localhost:8080/
git pull --ff-only
sudo bash install.sh
```

Para quitar únicamente Lunaria: `sudo bash uninstall.sh`. Nginx y otros sitios quedan intactos.
En [guía Debian](docs/DEBIAN.md) encontrarás HTTPS, dispositivos y diagnóstico.
## Documentación

| Documento | Contenido |
|---|---|
| [Manual de usuario](docs/MANUAL.md) | Pasos ilustrados para usar cada tarjeta |
| [Casos de uso](docs/CASOS-DE-USO.md) | 12 escenarios y criterios de aceptación |
| [Debian](docs/DEBIAN.md) · [Docker](docs/DOCKER.md) · [Paquetes](docs/PAQUETES.md) | Instalación, HTTPS, mantenimiento y recuperación |
| [Arquitectura](docs/ARCHITECTURE.md) | Módulos, almacenamiento y despliegue |
| [Código explicado línea por línea](docs/codigo/README.md) | 1,555 líneas del código original y servidor/distribución |
| [Licencias](LICENSES.md) · [Dependencias](THIRD_PARTY_NOTICES.md) · [Contribuciones](CONTRIBUTING.md) | Titularidad, uso personal y licencias de terceros |

## Importante
- El panel HTTP local funciona sin servicios externos para reloj, temas y tareas. Radio, reproductores externos y medios remotos requieren Internet.
- El bloqueo de suspensión necesita HTTPS o localhost y compatibilidad del navegador. Silk/Fire OS puede suspender la pantalla o devolverla a Alexa; una web no puede garantizar el arranque automático del dispositivo.
- Alarmas web funcionan mientras la pestaña esté viva. Para despertarse, usá la alarma nativa de Alexa.
- Spotify, YouTube, TikTok y ChatGPT controlan su acceso, reproducción y limitaciones. No se eluden sus restricciones.
- Los datos se guardan en el navegador y están separados por origen (IP, puerto o dominio). No se sincronizan entre dispositivos.
- **Copyright © 2026 Luis Manuel Fajardo Rivera / Lunaria Studio.** [Licencia Lunaria de uso personal](LICENSE): podés clonar, instalar y adaptar para uso personal no comercial. La redistribución de versiones modificadas o explotación comercial requiere permiso del titular. [Política de contribución](CONTRIBUTING.md) · [Licencias de terceros](LICENSES.md).
