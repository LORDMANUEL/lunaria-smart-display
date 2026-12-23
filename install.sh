#!/usr/bin/env bash
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
PORT="${1:-8080}"
if [[ $EUID -ne 0 ]]; then echo "Ejecutá con sudo: sudo bash install.sh [puerto]" >&2; exit 1; fi
if [[ ! $PORT =~ ^[1-9][0-9]{0,4}$ ]] || (( PORT < 1024 || PORT > 65535 )); then
  echo "Puerto inválido (1024–65535)." >&2; exit 1
fi
if [[ ! -f dist/index.html || ! -f dist/app.js || ! -f dist/vendor/gsap.min.js ]]; then
  echo "Faltan archivos del proyecto. Cloná el repositorio completo." >&2; exit 1
fi
if ! command -v nginx >/dev/null || ! command -v curl >/dev/null; then
  apt-get update
  apt-get install -y nginx curl
fi
base=/var/www/lunaria-smart-display
conf=/etc/nginx/sites-available/lunaria-smart-display
enabled=/etc/nginx/sites-enabled/lunaria-smart-display
if [[ -e "$enabled" || -L "$enabled" ]]; then
  [[ -L "$enabled" && "$(readlink "$enabled")" == "$conf" ]] || { echo "Existe otro archivo en $enabled; cancelado." >&2; exit 1; }
fi
if [[ -e "$conf" ]] && ! grep -q '^# Lunaria Smart Display — sitio independiente$' "$conf"; then
  echo "Configuración ajena en $conf; cancelado." >&2; exit 1
fi
install -d -m 0755 "$base/releases"
release="$(mktemp -d "$base/releases/release.XXXXXXXX")"
chmod 0755 "$release"
cp -a dist/. "$release/"
chmod -R a+rX "$release"
tmp="$(mktemp -d)"
old_target="$(readlink "$base/current" || true)"
if [[ -e "$base/current" && ! -L "$base/current" ]]; then echo "current no es un enlace; cancelado." >&2; exit 1; fi
had_conf=0; had_link=0
if [[ -f "$conf" ]]; then cp -a "$conf" "$tmp/previous.conf"; had_conf=1; fi
if [[ -L "$enabled" ]]; then had_link=1; fi
rollback(){
  if (( had_conf )); then cp -a "$tmp/previous.conf" "$conf"; else rm -f "$conf"; fi
  if (( ! had_link )); then rm -f "$enabled"; fi
  if [[ -n "$old_target" ]]; then ln -sfn "$old_target" "$base/current"; else rm -f "$base/current"; fi
  nginx -t && systemctl reload nginx || true
  rm -rf "$tmp"
  echo "Instalación no confirmada. Se restauró la configuración previa." >&2
}
trap rollback ERR
sed "s/@PORT@/$PORT/g" deploy/lunaria.conf.template > "$tmp/lunaria.conf"
install -m 0644 "$tmp/lunaria.conf" "$conf"
if (( ! had_link )); then ln -s "$conf" "$enabled"; fi
ln -sfn "$release" "$base/current"
nginx -t
systemctl enable --now nginx
systemctl reload nginx
curl --fail --silent --show-error --max-time 10 "http://127.0.0.1:$PORT/" > "$tmp/response"
grep -qi 'Lunaria' "$tmp/response"
trap - ERR
rm -rf "$tmp"
echo "Lunaria activa en http://IP_DEL_SERVIDOR:$PORT/"
hostname -I || true
