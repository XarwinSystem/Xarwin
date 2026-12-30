<p align="center">
  <img src="branding/xarwin-logo-transparent.png" alt="Xarwin logo" width="200">
</p>

<h1 align="center">Xarwin</h1>

<p align="center">
  <b>An operating system on the Darwin / XNU kernel</b><br>
  Darwin 25.5 · Argon Wayland desktop · own branding, packages and image flavour
</p>

---

**Xarwin** is a free operating system built on the open-source Darwin core: the **XNU kernel**
(Darwin 25.5, the kernel behind macOS 26.5) together with the **Argon** desktop on Wayland.
It is a fork of [PureDarwin](https://github.com/PureDarwin/PureDarwin) 2026.12.1 with its own
name, logo, desktop picture, branding package and image flavour.

> Xarwin is an independent community project. It is **not** affiliated with, endorsed by or
> sponsored by Apple Inc. Darwin is licensed under the Apple Public Source License (APSL).
> PureDarwin is a separate project by the PureDarwin/PD-Devs community.

![Xarwin wallpaper](branding/wallpaper-xarwin-1280.jpg)

## What is in Xarwin 1.0

| | |
| --- | --- |
| **Kernel** | XNU / Darwin 25.5, with PureDarwin's drivers and kernel collections |
| **Desktop** | Argon on Wayland: compositor, Finder, Dock, Menu Bar, Terminal, Settings, browser, Wine |
| **Package manager** | Nix — the system lives in `/nix/store` |
| **Architecture** | x86_64 (UEFI), runs on real PCs and in QEMU |
| **Branding** | Xarwin mascot logo, Xarwin desktop picture, dark `#070A14` desktop colour |
| **Own package** | `xarwin-branding` — wallpapers, logo, `/etc/xarwin-release` and the `xarwin-about` command |
| **Own image** | `nix build .#image-xarwin` → `xarwin-wayland.img` |

## What Xarwin changes compared to PureDarwin 2026.12.1

- **Product identity** — `SystemVersion.plist` reports **Xarwin 1.0** (`ProductName`,
  `ProductUserVisibleVersion`); `ProductVersion` stays `26.5` (build `25F74`) so applications
  built for macOS 26.5 keep working (`nix/version.nix`, `image.nix`).
- **Desktop picture** — `branding/wallpaper-xarwin.jpg` is installed as `Xarwin.jpg` and is the
  default picture in the Dock and the login window, with Xarwin's dark colour `#070A14`
  (`src/Userspace/Dock/`, `src/Userspace/loginwindow/`).
- **Logo** — `branding/xarwin-logo.jpeg` (original artwork), `xarwin-logo-transparent.png`
  (transparent background) and `xarwin-logo-icon.png` (1024×1024 icon), shipped as
  `/usr/share/xarwin/logo.png` by `xarwin-branding`.
- **Own package** — `nix/pkgs/apps/xarwin-branding.nix`: wallpapers in
  `/usr/share/xarwin/wallpapers`, the logo, `/etc/xarwin-release` and `/usr/bin/xarwin-about`
  (prints the Xarwin version, XNU kernel, desktop and current picture).
- **Own image flavour** — `nix/image-contents.nix` defines `image-xarwin`, the Argon Wayland
  image with Xarwin branding and `xarwin-wayland.img` as its file name.

## Building Xarwin

Xarwin uses the same Nix flake as PureDarwin. You need a **Linux host with Nix and flakes
enabled** (a full image build needs 60 GB or more of disk):

```sh
git clone --recurse-submodules https://github.com/XarwinSystem/Xarwin.git
cd Xarwin
nix build .#image-xarwin
nix run .#vm
```

PureDarwin's binary cache is public and speeds up the build by reusing the base system:

```ini
# /etc/nix/nix.conf
experimental-features = nix-command flakes
extra-substituters = https://hydra.lab004.dev
extra-trusted-public-keys = hydra.lab004.dev-1:gPXVaEarmWgIFDuqmpf+9gXetBCC9jxzkZg+CZ8cC+M=
```

The result is `result/xarwin-wayland.img`: a fully installed disk image, not an installer.
Write it to a USB stick or boot it in QEMU (UEFI x86_64, 4 GB RAM, AHCI disk, `-vga std`).
The first boot asks to set the password of the `user` account; the desktop logs in as that user.

To build only a part:

```sh
nix build .#pd.x86_64.xarwin-branding   # the branding package
nix build .#pd.x86_64.dock              # the Dock with the Xarwin default picture
nix build .#pd.x86_64.loginwindow       # login window with the Xarwin fallback
```

## Repository layout

| Path | What it is |
| --- | --- |
| `branding/` | Xarwin logo, wallpapers and previews |
| `nix/version.nix` | Versions and Xarwin product identity (`productName`, `productRelease`, `productCopyright`) |
| `nix/pkgs/apps/xarwin-branding.nix` | The `xarwin-branding` package |
| `nix/image-contents.nix` | Image flavours, including `image-xarwin` |
| `src/Userspace/Dock/`, `src/Userspace/loginwindow/` | Default desktop picture and colour |

Everything else in the tree (`kernel`, `src/`, `nix/`, `tools/`, `linux/`, …) comes from
PureDarwin 2026.12.1.

## Credits and licence

Xarwin stands on the work of [PureDarwin](https://github.com/PureDarwin/PureDarwin) and everything
PureDarwin builds on: Apple's open-source Darwin releases, Cocotron, ravynOS, Darling, Wayland,
wlroots, Mesa, FreeBSD, Haiku and many others. See `NOTICE`, `AUTHORS` and PureDarwin's handbook
for the full credits.

Xarwin's own additions are licensed under **MPL-2.0 OR BSD-2-Clause** unless stated otherwise.
Darwin is licensed under the APSL. "Apple", "Mac" and "macOS" are trademarks of Apple Inc.
