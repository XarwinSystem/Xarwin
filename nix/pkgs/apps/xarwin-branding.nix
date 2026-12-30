# xarwin-branding.nix - Xarwin's own branding package: desktop pictures, release metadata and xarwin-about.
# Copyright (c) 2026 Xarwin contributors, SPDX-License-Identifier: MPL-2.0 OR BSD-2-Clause
{ lib, runCommand, logo ? null }:

runCommand "xarwin-branding-1.0" {
  meta.license = with lib.licenses; [ mpl20 bsd2 ];
  meta.description = "Xarwin branding: desktop pictures, xarwin-release and the xarwin-about command";
} ''
  mkdir -p $out/usr/share/xarwin/wallpapers $out/usr/bin $out/etc
  install -m444 ${../../../branding/wallpaper-xarwin.jpg} "$out/usr/share/xarwin/wallpapers/xarwin.jpg"
  install -m444 ${../../../branding/wallpaper-xarwin-login.jpg} "$out/usr/share/xarwin/wallpapers/xarwin-login.jpg"
  ${lib.optionalString (logo != null) ''
    install -m444 ${logo} "$out/usr/share/xarwin/logo.png"
  ''}

  cat > $out/etc/xarwin-release <<'EOF'
NAME=Xarwin
VERSION="1.0"
ID=xarwin
ID_LIKE=puredarwin darwin macos
PRETTY_NAME="Xarwin 1.0"
VERSION_ID="1.0"
ANSI_COLOR="0;36"
HOME_URL="https://github.com/PureDarwin/PureDarwin"
KERNEL_NAME=XNU
KERNEL_FLAVOUR=Darwin
BASED_ON=Darwin 25.5 (XNU) / PureDarwin 2026.12.1
DESKTOP=Argon (Wayland)
EOF
  chmod 444 $out/etc/xarwin-release

  cat > $out/usr/bin/xarwin-about <<'EOF'
#!/bin/sh
# xarwin-about - prints what this Xarwin system is
set -e
kernel="$(uname -s 2>/dev/null || echo Darwin)"
release="$(uname -r 2>/dev/null || echo unknown)"
if [ -r /etc/xarwin-release ]; then
  name="$(sed -n 's/^PRETTY_NAME="\(.*\)"$/\1/p' /etc/xarwin-release)"
  base="$(sed -n 's/^BASED_ON=\(.*\)$/\1/p' /etc/xarwin-release)"
else
  name="Xarwin"
  base="Darwin 25.5 (XNU) / PureDarwin 2026.12.1"
fi
echo "$name"
echo "Kernel:  $kernel $release (XNU)"
echo "Based:   $base"
echo "Desktop: Argon (Wayland)"
if command -v wallpaper >/dev/null 2>&1; then
  echo "Picture: $(wallpaper 2>/dev/null | sed -n 's/^picture: *//p' | head -n 1)"
fi
EOF
  chmod 755 $out/usr/bin/xarwin-about
''
