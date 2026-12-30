# Xarwin

**Xarwin** is a community operating system built on the open-source Darwin core: the XNU kernel
(Darwin 25.5, the kernel behind macOS 26.5) and the Argon Wayland desktop. It is a fork of
[PureDarwin](https://github.com/PureDarwin/PureDarwin) release 2026.12.1 with its own name,
branding, desktop picture, package and image flavour.

Xarwin is **not** affiliated with, endorsed by, or sponsored by Apple Inc. Darwin is licensed under
the Apple Public Source License (APSL). PureDarwin and Xarwin are independent projects.

## What Xarwin adds on top of PureDarwin 2026.12.1

| Area | Change |
| --- | --- |
| Product identity | `SystemVersion.plist` reports **Xarwin 1.0** (`ProductName`, `ProductUserVisibleVersion`); `ProductVersion` stays `26.5` (build `25F74`) so macOS 26.5 applications keep working |
| Desktop picture | `branding/wallpaper-xarwin.jpg` is the default desktop picture (`Xarwin.jpg`), used by the Dock and login window |
| Logo | `branding/xarwin-logo-icon.png` (transparent, 1024×1024) — the Xarwin mascot with two tridents |
| Own package | `xarwin-branding` (`nix/pkgs/apps/xarwin-branding.nix`): wallpapers, logo, `/etc/xarwin-release`, and the `xarwin-about` command |
| Own image flavour | `nix build .#image-xarwin` → `xarwin-wayland.img`, the Argon desktop image with Xarwin branding |
| Home screen / login | Dock and `loginwindow` default to the `Xarwin` picture and the Xarwin dark colour `#070A14` |

## Build

Xarwin is built with the same Nix flake as PureDarwin. On a Linux host with flakes enabled:

```
git clone https://github.com/XarwinSystem/Xarwin
cd Xarwin
nix build .#image-xarwin
nix run .#vm
```

A full image needs a Linux build host (macOS builds components only). PureDarwin's binary cache
can be used to avoid rebuilding the base system:

```
--option extra-substituters https://hydra.lab004.dev
--option extra-trusted-public-keys hydra.lab004.dev-1:gPXVaEarmWgIFDuqmpf+9gXetBCC9jxzkZg+CZ8cC+M=
```

## Branding files

- `branding/xarwin-logo.jpeg` — the original Xarwin logo artwork
- `branding/xarwin-logo-transparent.png` — the same logo with a transparent background
- `branding/xarwin-logo-icon.png` — square 1024×1024 icon on transparency
- `branding/wallpaper-xarwin.jpg` — default desktop picture (2560×1600)
- `branding/wallpaper-xarwin-login.jpg` — dimmed variant for the login window

## Credits

Xarwin exists only because of [PureDarwin](https://github.com/PureDarwin/PureDarwin) and the
projects it builds on (Apple's open-source Darwin releases, Cocotron, ravynOS, Darling, Wayland,
wlroots, Mesa, FreeBSD, Haiku and many others). See `NOTICE`, `AUTHORS` and PureDarwin's credits
page for the full list. Xarwin's own additions are licensed under MPL-2.0 OR BSD-2-Clause unless
stated otherwise.
