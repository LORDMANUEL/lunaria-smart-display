# install.sh · referencia línea por línea

Referencia técnica del código fuente original.

**57 líneas.** [Abrir archivo original](../../install.sh) · SHA-256: `61f4ab33064566b0`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../install.sh#L1) | `#!/usr/bin/env bash` | Selecciona Bash con env para ejecutar el instalador. |
| [2](../../install.sh#L2) | `set -Eeuo pipefail` | Interrumpe ante errores, variables no definidas y fallos en tuberías; propaga trap ERR. |
| [3](../../install.sh#L3) | `cd -- "$(dirname -- "${BASH_SOURCE[0]}")"` | Cambia al directorio real del instalador, para resolver rutas relativas. |
| [4](../../install.sh#L4) | `PORT="${1:-8080}"` | Toma puerto del primer argumento; usa 8080 si no se indicó. |
| [5](../../install.sh#L5) | `if [[ $EUID -ne 0 ]]; then echo "Ejecutá con sudo: sudo bash install.sh [puerto]" &gt;&2; exit 1; fi` | Exige ejecución con root y muestra comando sudo si falta. |
| [6](../../install.sh#L6) | `if [[ ! $PORT =~ ^[1-9][0-9]{0,4}$ ]] \|\| (( PORT &lt; 1024 \|\| PORT &gt; 65535 )); then` | Verifica sintaxis numérica y rango no privilegiado 1024–65535. |
| [7](../../install.sh#L7) | `echo "Puerto inválido (1024–65535)." &gt;&2; exit 1` | Muestra error y termina sin modificar Nginx cuando puerto es inválido. |
| [8](../../install.sh#L8) | `fi` | Cierra validación de puerto. |
| [9](../../install.sh#L9) | `if [[ ! -f dist/index.html \|\| ! -f dist/app.js \|\| ! -f dist/vendor/gsap.min.js ]]; then` | Comprueba que existen HTML, JS y dependencia local imprescindible. |
| [10](../../install.sh#L10) | `echo "Faltan archivos del proyecto. Cloná el repositorio completo." &gt;&2; exit 1` | Muestra error si el checkout está incompleto y cancela. |
| [11](../../install.sh#L11) | `fi` | Cierra validación de archivos. |
| [12](../../install.sh#L12) | `if ! command -v nginx &gt;/dev/null \|\| ! command -v curl &gt;/dev/null; then` | Comprueba disponibilidad de Nginx y curl. |
| [13](../../install.sh#L13) | `apt-get update` | Actualiza índices de paquetes APT si hace falta instalar dependencias. |
| [14](../../install.sh#L14) | `apt-get install -y nginx curl` | Instala Nginx y curl mediante gestor de paquetes del sistema. |
| [15](../../install.sh#L15) | `fi` | Cierra comprobación de dependencias. |
| [16](../../install.sh#L16) | `base=/var/www/lunaria-smart-display` | Define directorio raíz dedicado al proyecto. |
| [17](../../install.sh#L17) | `conf=/etc/nginx/sites-available/lunaria-smart-display` | Define archivo de sitio Nginx dedicado a Lunaria. |
| [18](../../install.sh#L18) | `enabled=/etc/nginx/sites-enabled/lunaria-smart-display` | Define enlace habilitador del sitio dentro de sites-enabled. |
| [19](../../install.sh#L19) | `if [[ -e "$enabled" \|\| -L "$enabled" ]]; then` | Comprueba si existe ya el enlace/archivo. |
| [20](../../install.sh#L20) | `[[ -L "$enabled" && "$(readlink "$enabled")" == "$conf" ]] \|\| { echo "Existe otro archivo en $enabled; cancelado." &gt;&2; exit 1; }` | Solo permite enlace previamente apuntado a nuestra configuración; rechaza otro archivo. |
| [21](../../install.sh#L21) | `fi` | Cierra comprobación del enlace. |
| [22](../../install.sh#L22) | `if [[ -e "$conf" ]] && ! grep -q '^# Lunaria Smart Display — sitio independiente$' "$conf"; then` | Si existe config anterior, valida su cabecera de identificación. |
| [23](../../install.sh#L23) | `echo "Configuración ajena en $conf; cancelado." &gt;&2; exit 1` | Cancela en vez de reemplazar configuración de otro servicio. |
| [24](../../install.sh#L24) | `fi` | Cierra comprobación del archivo. |
| [25](../../install.sh#L25) | `install -d -m 0755 "$base/releases"` | Crea directorio de publicaciones con permisos de lectura. |
| [26](../../install.sh#L26) | `release="$(mktemp -d "$base/releases/release.XXXXXXXX")"` | Crea un directorio de release nuevo con nombre temporal único. |
| [27](../../install.sh#L27) | `chmod 0755 "$release"` | Permite lectura y acceso al release para Nginx. |
| [28](../../install.sh#L28) | `cp -a dist/. "$release/"` | Copia archivos estáticos conservando atributos. |
| [29](../../install.sh#L29) | `chmod -R a+rX "$release"` | Hace legibles los recursos para el servidor HTTP. |
| [30](../../install.sh#L30) | `tmp="$(mktemp -d)"` | Crea directorio temporal para respaldo de configuración y prueba. |
| [31](../../install.sh#L31) | `old_target="$(readlink "$base/current" \|\| true)"` | Recupera destino actual del symlink para poder revertir; tolera ausencia. |
| [32](../../install.sh#L32) | `if [[ -e "$base/current" && ! -L "$base/current" ]]; then echo "current no es un enlace; cancelado." &gt;&2; exit 1; fi` | Cancela si current es un archivo/directorio ajeno en vez de enlace. |
| [33](../../install.sh#L33) | `had_conf=0; had_link=0` | Inicializa indicadores de existencia previa del sitio y su enlace. |
| [34](../../install.sh#L34) | `if [[ -f "$conf" ]]; then cp -a "$conf" "$tmp/previous.conf"; had_conf=1; fi` | Respalda config anterior y marca existencia. |
| [35](../../install.sh#L35) | `if [[ -L "$enabled" ]]; then had_link=1; fi` | Marca el enlace previo. |
| [36](../../install.sh#L36) | `rollback(){` | Declara función de recuperación ante fallo. |
| [37](../../install.sh#L37) | `if (( had_conf )); then cp -a "$tmp/previous.conf" "$conf"; else rm -f "$conf"; fi` | Restaura archivo previo o quita solo archivo nuevo de Lunaria. |
| [38](../../install.sh#L38) | `if (( ! had_link )); then rm -f "$enabled"; fi` | Quita enlace habilitador solo si no existía antes. |
| [39](../../install.sh#L39) | `if [[ -n "$old_target" ]]; then ln -sfn "$old_target" "$base/current"; else rm -f "$base/current"; fi` | Recupera symlink anterior o retira el recién creado. |
| [40](../../install.sh#L40) | `nginx -t && systemctl reload nginx \|\| true` | Valida y recarga Nginx con configuración restaurada, sin abortar la limpieza si no está activo. |
| [41](../../install.sh#L41) | `rm -rf "$tmp"` | Limpia directorio temporal propio. |
| [42](../../install.sh#L42) | `echo "Instalación no confirmada. Se restauró la configuración previa." &gt;&2` | Informa rollback al administrador. |
| [43](../../install.sh#L43) | `}` | Cierra función rollback. |
| [44](../../install.sh#L44) | `trap rollback ERR` | Registra rollback como trap ERR durante la fase de cambios. |
| [45](../../install.sh#L45) | `sed "s/@PORT@/$PORT/g" deploy/lunaria.conf.template &gt; "$tmp/lunaria.conf"` | Reemplaza marcador @PORT@ en la plantilla con puerto validado. |
| [46](../../install.sh#L46) | `install -m 0644 "$tmp/lunaria.conf" "$conf"` | Instala archivo dedicado con permiso 0644. |
| [47](../../install.sh#L47) | `if (( ! had_link )); then ln -s "$conf" "$enabled"; fi` | Habilita el sitio con enlace solo cuando faltaba. |
| [48](../../install.sh#L48) | `ln -sfn "$release" "$base/current"` | Apunta current al release recién instalado. |
| [49](../../install.sh#L49) | `nginx -t` | Comprueba sintaxis completa de Nginx. |
| [50](../../install.sh#L50) | `systemctl enable --now nginx` | Habilita servicio para arrancar y lo inicia si hace falta. |
| [51](../../install.sh#L51) | `systemctl reload nginx` | Recarga configuración sin sustituir otros bloques. |
| [52](../../install.sh#L52) | `curl --fail --silent --show-error --max-time 10 "http://127.0.0.1:$PORT/" &gt; "$tmp/response"` | Solicita HTTP local con timeout y captura HTML para prueba. |
| [53](../../install.sh#L53) | `grep -qi 'Lunaria' "$tmp/response"` | Verifica que el HTML recibido contiene Lunaria. |
| [54](../../install.sh#L54) | `trap - ERR` | Retira trap al concluir satisfactoriamente. |
| [55](../../install.sh#L55) | `rm -rf "$tmp"` | Limpia temporal propio; los releases quedan conservados. |
| [56](../../install.sh#L56) | `echo "Lunaria activa en http://IP_DEL_SERVIDOR:$PORT/"` | Imprime URL de acceso con puerto. |
| [57](../../install.sh#L57) | `hostname -I \|\| true` | Muestra direcciones IP disponibles; no falla si no se pueden consultar. |

[Índice de código](README.md)
