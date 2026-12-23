# uninstall.sh · referencia línea por línea

Referencia técnica del código fuente original.

**13 líneas.** [Abrir archivo original](../../uninstall.sh) · SHA-256: `407acca7d05dbacd`

| Línea | Extracto del código | Explicación |
|---:|---|---|
| [1](../../uninstall.sh#L1) | `#!/usr/bin/env bash` | Selecciona Bash. |
| [2](../../uninstall.sh#L2) | `set -Eeuo pipefail` | Termina ante fallos y errores de variables/tuberías. |
| [3](../../uninstall.sh#L3) | `[[ $EUID -eq 0 ]] \|\| { echo 'Ejecutá sudo bash uninstall.sh'; exit 1; }` | Exige root para administrar configuración Nginx. |
| [4](../../uninstall.sh#L4) | `conf=/etc/nginx/sites-available/lunaria-smart-display` | Define configuración exclusiva de Lunaria. |
| [5](../../uninstall.sh#L5) | `link=/etc/nginx/sites-enabled/lunaria-smart-display` | Define enlace habilitador exclusivo. |
| [6](../../uninstall.sh#L6) | `[[ ! -e "$conf" ]] \|\| grep -q '^# Lunaria Smart Display — sitio independiente$' "$conf" \|\| { echo 'Configuración ajena: cancelado.'; …` | Verifica identificación de configuración si existe, para no borrar otros sitios. |
| [7](../../uninstall.sh#L7) | `if [[ -e "$link" \|\| -L "$link" ]]; then` | Comprueba existencia del enlace/archivo. |
| [8](../../uninstall.sh#L8) | `[[ -L "$link" && "$(readlink "$link")" == "$conf" ]] \|\| { echo 'Enlace ajeno: cancelado.'; exit 1; }` | Rechaza un enlace ajeno. |
| [9](../../uninstall.sh#L9) | `rm "$link"` | Retira el enlace dedicado y deja de habilitar Lunaria. |
| [10](../../uninstall.sh#L10) | `if ! nginx -t \|\| ! systemctl reload nginx; then ln -s "$conf" "$link"; nginx -t && systemctl reload nginx \|\| true; exit 1; fi` | Valida y recarga; restaura enlace y vuelve a intentar recarga si falla. |
| [11](../../uninstall.sh#L11) | `fi` | Cierra rama del enlace. |
| [12](../../uninstall.sh#L12) | `rm -f "$conf"` | Elimina solo configuración identificada de Lunaria. |
| [13](../../uninstall.sh#L13) | `echo 'Sitio Lunaria deshabilitado. Nginx y copias en /var/www/lunaria-smart-display quedan conservados.'` | Comunica que Nginx, otros sitios y releases de Lunaria se conservan. |

[Índice de código](README.md)
