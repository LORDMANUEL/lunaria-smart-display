# Despliegue Docker Compose

Esta modalidad evita interferir con aplicaciones que ya usan los puertos 80/443. Usa Nginx 1.28 sobre Debian 12 (imagen fijada por digest).

```bash
git clone https://github.com/LORDMANUEL/lunaria-smart-display.git
cd lunaria-smart-display
docker compose config --quiet
docker compose up -d --wait
docker compose ps
curl -I http://127.0.0.1:8080/
```

El puerto predeterminado se publica en todas las interfaces; limitá el acceso a la LAN o utilizá un proxy con TLS. Para servidores con proxy, configurá el archivo local `.env` con `LUNARIA_BIND` igual a la dirección privada (o 127.0.0.1 si el proxy vive en el host) y `LUNARIA_PORT=8080`. Si tu proxy corre en otro contenedor, verificá conectividad al host antes de cambiar el bind. No se modifican DNS, firewall ni otros servicios.

## Ruta HTTPS opcional en Caddy
En el bloque de un dominio existente, agregá una ruta exclusiva (adaptá la dirección a tu red):

```caddy
handle /lunaria {
    redir /lunaria/ 308
}
handle_path /lunaria/* {
    reverse_proxy 127.0.0.1:8080
}
```

Validá la configuración y respaldala antes de recargar. La barra final permite cargar los recursos relativos del panel.

## Mantenimiento
```bash
docker compose logs --tail 30 lunaria
docker compose exec -T lunaria nginx -t
docker compose up -d --wait
docker compose down
```

Para actualizar, revisá las versiones seguras de la imagen y su digest, y probá el contenedor antes de cambiar producción. Las preferencias están en el navegador. Eliminar el contenedor no borra la configuración del navegador.
