#!/usr/bin/env bash
# Build downloadable packages from a clean checkout; no root required.
set -Eeuo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
GO="${GO:-go}"
VERSION=11.0.0
OUT="${OUT:-$PWD/downloads}"
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
export CGO_ENABLED=0
"$GO" test ./...
"$GO" vet ./...
for arch in amd64 arm64; do
  root="$WORK/deb-$arch"
  install -d "$root/DEBIAN" "$root/usr/bin" "$root/lib/systemd/system" "$root/etc/default" "$root/usr/share/doc/lunaria-smart-display/licenses"
  GOOS=linux GOARCH="$arch" "$GO" build -trimpath -ldflags="-s -w -buildid=" -o "$root/usr/bin/lunaria-smart-display" .
  install -m 0644 packaging/debian/lunaria-smart-display.service "$root/lib/systemd/system/lunaria-smart-display.service"
  install -m 0644 packaging/debian/lunaria-smart-display.default "$root/etc/default/lunaria-smart-display"
  for script in postinst prerm postrm; do install -m 0755 "packaging/debian/$script" "$root/DEBIAN/$script"; done
  printf '/etc/default/lunaria-smart-display\n' > "$root/DEBIAN/conffiles"
  install -m 0644 LICENSE "$root/usr/share/doc/lunaria-smart-display/copyright"
  install -m 0644 LICENSES.md THIRD_PARTY_NOTICES.md "$root/usr/share/doc/lunaria-smart-display/"
  cp -a licenses/. "$root/usr/share/doc/lunaria-smart-display/licenses/"
  cat > "$root/DEBIAN/control" <<CONTROL
Package: lunaria-smart-display
Version: $VERSION
Section: web
Priority: optional
Architecture: $arch
Maintainer: Lunaria Studio <43154524+LORDMANUEL@users.noreply.github.com>
Depends: systemd
Homepage: https://github.com/LORDMANUEL/lunaria-smart-display
Description: Lunaria local smart display
 Animated clock, internet radio, app launcher, local tasks, EPUB and widgets.
 Embedded static assets; default loopback HTTP binding 127.0.0.1:8787.
CONTROL
  dpkg-deb --root-owner-group -Zxz -z6 --build "$root" "$OUT/lunaria-smart-display_${VERSION}_${arch}.deb"
done
win="$WORK/windows"
install -d "$win/licenses"
GOOS=windows GOARCH=amd64 "$GO" build -trimpath -ldflags="-s -w -buildid=" -o "$win/Lunaria.exe" .
cp packaging/windows/* "$win/"
cp LICENSE LICENSES.md THIRD_PARTY_NOTICES.md "$win/"
cp -a licenses/. "$win/licenses/"
(cd "$win"; zip -q -r "$OUT/Lunaria_${VERSION}_windows_x64.zip" .)
(cd "$OUT"; sha256sum lunaria-smart-display_"${VERSION}"_amd64.deb lunaria-smart-display_"${VERSION}"_arm64.deb Lunaria_"${VERSION}"_windows_x64.zip > SHA256SUMS)
echo "Packages saved to $OUT"
