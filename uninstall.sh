#!/usr/bin/env bash
set -Eeuo pipefail
[[ $EUID -eq 0 ]] || { echo 'Ejecutá sudo bash uninstall.sh'; exit 1; }
conf=/etc/nginx/sites-available/lunaria-smart-display
link=/etc/nginx/sites-enabled/lunaria-smart-display
[[ ! -e "$conf" ]] || grep -q '^# Lunaria Smart Display — sitio independiente$' "$conf" || { echo 'Configuración ajena: cancelado.'; exit 1; }
if [[ -e "$link" || -L "$link" ]]; then
  [[ -L "$link" && "$(readlink "$link")" == "$conf" ]] || { echo 'Enlace ajeno: cancelado.'; exit 1; }
  rm "$link"
  if ! nginx -t || ! systemctl reload nginx; then ln -s "$conf" "$link"; nginx -t && systemctl reload nginx || true; exit 1; fi
fi
rm -f "$conf"
echo 'Sitio Lunaria deshabilitado. Nginx y copias en /var/www/lunaria-smart-display quedan conservados.'
