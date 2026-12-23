# Lunaria · Smart Display

Panel inteligente web para Echo Show 5, tablets, PC y pantallas de escritorio.
**Versión 11 — 23 de diciembre de 2026.**

![Vista previa del tema de primavera](dist/donghua-spring.webp)

## Funciones
- Reloj grande con diecisiete temas y efectos ambientales específicos; indicador de alarma solo cuando existe una activa.
- Carrusel táctil circular: reloj, radio, apps, tareas, lectura EPUB, Studio, alarmas y ajustes.
- Radio por internet, reproductores oficiales de YouTube, Spotify y TikTok cuando admiten incrustación.
- Fondos WebP, video local, configuraciones y favoritos guardados en el navegador.
- Studio: widgets de HTML/CSS/JS con animación GSAP y Three.js, ejecutados en un iframe aislado.
- Sin cuenta, base de datos, API de pago ni proceso de compilación obligatorio.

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
[Arquitectura](docs/ARCHITECTURE.md) · [Dependencias y atribuciones](THIRD_PARTY_NOTICES.md).

## Importante
- El panel HTTP local funciona sin servicios externos para reloj, temas y tareas. Radio, reproductores externos y medios remotos requieren Internet.
- El bloqueo de suspensión necesita HTTPS o localhost y compatibilidad del navegador. Silk/Fire OS puede suspender la pantalla o devolverla a Alexa; una web no puede garantizar el arranque automático del dispositivo.
- Alarmas web funcionan mientras la pestaña esté viva. Para despertarse, usá la alarma nativa de Alexa.
- Spotify, YouTube, TikTok y ChatGPT controlan su acceso, reproducción y limitaciones. No se eluden sus restricciones.
- Los datos se guardan en el navegador y están separados por origen (IP, puerto o dominio). No se sincronizan entre dispositivos.
- El proyecto se publica para poder clonarlo e instalarlo; la licencia general de redistribución del código y arte original queda por definir. Las dependencias conservan sus propias licencias.
