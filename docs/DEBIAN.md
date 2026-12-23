# Instalación y operación
Debian 12/13 con systemd, conexión a repositorios apt y usuario con sudo. No requiere escritorio, Node en producción ni Docker. Es una aplicación estática.

1. SeguÍ las instrucciones del README y elegí un puerto libre.
2. Consultá la IP con `hostname -I`. Desde otra PC en la misma red, abrí la dirección; luego abrila en Silk.
3. Si el firewall está activo, permití TCP únicamente desde tu LAN. Este instalador no modifica firewall, DNS ni reglas NAT. Evitá abrir el puerto a Internet sin TLS.
4. Para acceso público, asigná un dominio propio y un certificado TLS válido. Si ya tenés un proxy reverso, configurá el dominio HTTPS para servir el directorio `/var/www/lunaria-smart-display/current` o redirigir a `http://127.0.0.1:8080`. No permitas listados de directorios ni expongas el repositorio. HTTPS permite solicitar Wake Lock cuando el dispositivo lo soporta.
5. La aplicación se reinicia automáticamente con Nginx al arrancar el servidor. El Echo debe abrir Silk; no se instala firmware ni altera Alexa.
6. Para actualizar, `git pull --ff-only` y repetí el instalador con el mismo puerto. Las publicaciones anteriores quedan conservadas en `/var/www/lunaria-smart-display/releases`. Para volver atrás, apuntá el enlace `current` a la versión anterior, validá con `nginx -t` y recargá Nginx. No borres la instalación hasta revisar qué versión usás.

## Diagnóstico
- `sudo nginx -t`: sintaxis de configuración.
- `sudo ss -ltnp`: puertos y procesos.
- `curl -I http://127.0.0.1:8080/`: respuesta.
- `sudo journalctl -u nginx -n 50 --no-pager`: mensajes de servicio.
- Si la pantalla se apaga, comprobá HTTPS y el botón de activación. Fire OS puede impedir Wake Lock.
- Si una aplicación no admite iframe, usá el botón para abrir su página oficial.
- Si cambiás de IP/dominio/puerto, las preferencias del navegador no migran solas.

Desinstalación: `sudo bash uninstall.sh` deshabilita el sitio sin eliminar Nginx ni sus otros sitios. Las copias locales quedan disponibles para recuperación. 
