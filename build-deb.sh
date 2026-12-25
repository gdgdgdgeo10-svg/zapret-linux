#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
d=$(mktemp -d)
trap 'rm -rf -- "$d"' EXIT
chmod 755 "$d"
cp -a usr "$d/"
mkdir -p "$d/DEBIAN" "$d/usr/share/doc/zapret-linux"
cat "$d"/usr/share/licenses/zapret-linux/* > "$d/usr/share/doc/zapret-linux/copyright"
sed -i 's|/usr/bin/nft|/usr/sbin/nft|g;s/Arch Linux/Debian/g' "$d/usr/lib/zapret-linux/flow" "$d/usr/lib/systemd/system/flowseal.service"
cat > "$d/DEBIAN/control" <<'CONTROL'
Package: zapret-linux
Version: 1.4.0-1
Architecture: amd64
Section: net
Priority: optional
Maintainer: zapret-linux <gdgdgdgeo10-svg@users.noreply.github.com>
Depends: libc6 (>= 2.38), libluajit-5.1-2, libnetfilter-queue1, libnfnetlink0, libmnl0, libsystemd0, zlib1g, python3, python3-gi, gir1.2-gtk-4.0, gsettings-desktop-schemas, pkexec, polkitd, nftables, systemd-sysv, curl
Description: GTK 4 controller for zapret2 profiles
 Compare profiles and manage the flowseal systemd service.
CONTROL
cat > "$d/DEBIAN/postinst" <<'POST'
#!/bin/sh
set -e
if [ -d /run/systemd/system ]; then systemctl daemon-reload; fi
POST
cp "$d/DEBIAN/postinst" "$d/DEBIAN/postrm"
cat > "$d/DEBIAN/prerm" <<'PRE'
#!/bin/sh
set -e
if [ "$1" = remove ] && [ -d /run/systemd/system ]; then
    systemctl disable --now flowseal.service
fi
PRE
chmod 755 "$d"/DEBIAN/{postinst,postrm,prerm}
dpkg-deb --root-owner-group -Zxz --build "$d" zapret-linux_1.4.0-1_amd64.deb
