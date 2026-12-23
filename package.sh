#!/bin/sh
# Builds build/vos-help_<version>_all.deb: the V\OS Help page in /system/data/help (run on the V or any Debian).
set -e
cd "$(dirname "$0")"
ver=${VERSION:-1.0.1-4}
mkdir -p build
root=$(mktemp -d); trap 'rm -rf "$root"' EXIT; chmod 755 "$root"
mkdir -p "$root/DEBIAN" "$root/system/data/help"
install -m 644 index.html "$root/system/data/help/index.html"
cat > "$root/DEBIAN/control" <<EOC
Package: vos-help
Version: $ver
Architecture: all
Maintainer: ablyssx74 <noreply@users.noreply.github.com>
Depends: vos (>= 0.7.0+git250), vos (<< 0.8~)
Section: doc
Priority: optional
Description: Help page of the unofficial, stateless V\\OS
 How the stateless system is laid out, apps and bundles, upgrades and rollback, the boot menu, speed features, CPU
 requirements and fallbacks, and every command with its flags. Opens in the web browser from /system/data/help/index.html.
EOC
dpkg-deb --root-owner-group --build "$root" "build/vos-help_${ver}_all.deb"
