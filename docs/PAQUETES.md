# Lunaria 11.0.0 · Paquetes instalables y portables

La aplicación web de V11 también se distribuye en un pequeño servidor HTTP compilado con Go. Todos sus recursos están incorporados en el ejecutable: no descarga páginas, ni instala un navegador, Python, Node ni Nginx. No se modifica el despliegue existente de Nexus.

## Debian 12/13 — paquete .deb

Elegí `amd64` (Intel/AMD x64) o `arm64` (equipos ARM 64 bit).

```bash
sha256sum -c SHA256SUMS --ignore-missing
sudo apt install ./lunaria-smart-display_11.0.0_amd64.deb
systemctl status lunaria-smart-display
curl -I http://127.0.0.1:8787/
```

El servicio se habilita al arranque de systemd. Usa un usuario dinámico sin privilegios, límites de 96 MiB RAM y 0,5 CPU, y sistema de archivos protegido. El puerto 8787 es local por defecto, distinto de 8080 del método Nginx/Docker.

Para permitir acceso desde una LAN de confianza, editá `/etc/default/lunaria-smart-display`:

```bash
LUNARIA_LISTEN=0.0.0.0:8787
```

Luego `sudo systemctl restart lunaria-smart-display`. No cambia firewall ni TLS. Para acceso público, preferí un proxy HTTPS y conserva la escucha localhost si el proxy corre en el host.

- Logs: `journalctl -u lunaria-smart-display -n 30`
- Detener: `sudo systemctl stop lunaria-smart-display`
- Eliminar paquete: `sudo apt remove lunaria-smart-display`; purge elimina también configuración del servicio.
- La información del navegador no se elimina con el paquete.

## Windows 10/11 y Windows Server x64

1. Descargá y extraé `Lunaria_11.0.0_windows_x64.zip`. Verificá SHA-256.
2. Abrí `Run-Lunaria.cmd` (servidor local y navegador) o directamente `Lunaria.exe`.
3. Visita `http://127.0.0.1:8787/`. Cerrá la ventana del servidor o presioná Ctrl+C para detener.

Si necesitás servicio automático, desde PowerShell **como administrador** en la carpeta extraída:

```powershell
.\Install-Service.ps1
Get-Service LunariaSmartDisplay
.\Uninstall-Service.ps1
```

La instalación se limita al servicio LunariaSmartDisplay y un ejecutable en Program Files. Usa LocalService en vez de LocalSystem. Si un puerto está ocupado, se cancela. No altera firewall ni otras aplicaciones. La escucha explícita LAN se activa con `.\Install-Service.ps1 -Listen 0.0.0.0:8787`. Usá el puerto que elegiste en el navegador.

## Construcción reproducible

Con Go 1.24 o posterior, dpkg-deb y zip (compilación desde Linux):
```bash
go test ./...
bash packaging/build.sh
cd downloads && sha256sum -c SHA256SUMS
```

El servidor se compila con CGO deshabilitado y recursos embebidos. El build produce tres artefactos, los instaladores de Debian amd64/arm64 y el ZIP Windows x64. Nginx y Docker siguen disponibles como alternativas para servidores compartidos.

## Limitaciones
- Los paquetes no instalan ni cambian Alexa/Echo Show. En Echo se abre la URL del servidor a través de Silk.
- La escucha HTTP local sirve para la misma PC. Para el Echo desde otra red, configurá acceso LAN o HTTPS.
- El soporte Wake Lock y las alarmas dependen del navegador. Para alarmas importantes, usá Alexa de forma nativa.
- Los archivos de usuario se guardan en el navegador, no en el ejecutable.
