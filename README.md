# NixConf

My personal [NixOS](https://nixos.org) configuration using [Home Manager](https://github.com/nix-community/home-manager) and [SOPS](https://getsops.io) as a flake module.

Contains separate [system profiles](https://github.com/luantorv/nixconf/tree/main/profiles/system) and [Home Manager profiles](https://github.com/luantorv/nixconf/tree/main/profiles/home) for minimal, River, and Plasma configurations. Each host independently selects which users exist and which Home Manager profile each user receives.

## Structure

```sh
.
├── assets/            # Wallpapers and screenshots
├── docs/              # Configuration documentation
│   ├── INSTALLATION and UPDATING.md
│   ├── KEYBINDS.md
│   └── SECRETS.md
├── flake.nix          # Flake inputs and NixOS configurations
├── hosts/             # Per-machine configuration
│   ├── laptop/
│   │   ├── default.nix
│   │   ├── boot.nix
│   │   ├── docker.nix
│   │   ├── hardware-configuration.nix
│   │   ├── hardware.nix
│   │   └── users.nix
│   └── server/
│       ├── default.nix
│       ├── boot.nix
│       ├── docker.nix
│       ├── hardware-configuration.nix
│       ├── hardware.nix
│       └── users.nix
├── modules/
│   ├── home/          # Home Manager modules
│   │   ├── desktop/
│   │   ├── editors/
│   │   ├── files/
│   │   ├── packages/
│   │   ├── plasma/
│   │   ├── river/
│   │   ├── shell/
│   │   ├── terminal/
│   │   └── theme/
│   └── nixos/         # NixOS modules
│       ├── boot/
│       ├── core/
│       └── scripts/
├── profiles/          # System and Home Manager bundles
│   ├── home/
│   │   ├── minimal.nix
│   │   ├── plasma.nix
│   │   └── river.nix
│   └── system/
│       ├── minimal.nix
│       ├── plasma.nix
│       └── river.nix
├── shells/            # Dirs with flakes for devShell templates
│   ├── node/
│   ├── py-basic/
│   └── py-notebooks/
├── secrets/           # Secrets handled by SOPS
├── users/             # Reusable user definitions and preferences
│   └── luis/
├── CREDITS.md
└── README.md
```

## Profiles

### Minimal

| Components |  |
|---|---|
| WM/DE | TTY (CLI/TUI only) |
| Shell | [Bash](https://www.gnu.org/software/bash/) |
| Editor | [NeoVim](https://neovim.io/) |
| File Manager | [yazi](https://github.com/sxyazi/yazi) |
| System Monitor | [btop](https://github.com/aristocratos/btop) |
| Fetch | [fastfetch](https://github.com/fastfetch-cli/fastfetch) - [onefetch](https://github.com/o2sh/onefetch) |
| CLI Utilities | [atuin](https://github.com/atuinsh/atuin) - [zoxide](https://github.com/ajeetdsouza/zoxide) - [eza](https://github.com/eza-community/eza) - [fzf](https://github.com/junegunn/fzf) - [bat](https://github.com/sharkdp/bat) - [fd](https://github.com/sharkdp/fd) - [ripgrep](https://github.com/BurntSushi/ripgrep) |
| TUI tools| [lazygit](https://github.com/jesseduffield/lazygit) - [lazydocker](https://github.com/jesseduffield/lazydocker) |

### Desktop

> Isn't a profile, but is the common packages and modules for graphical profiles (with GUIs).

| Components | |
|---|---|
| Editors | [NeoVim](https://neovim.io/) - [VSCodium](https://vscodium.com/) |
| Browser | [Brave](https://brave.com/) |
| Office Suite | [OnlyOffice](https://www.onlyoffice.com/) |
| GUI Dev Tools | [DBeaver](https://dbeaver.io/) - [Boxes](https://apps.gnome.org/es/Boxes/) |
| Brightness Control | [brightnessctl](https://github.com/Hummer12007/brightnessctl) |
| Media Tools | [mpv](https://mpv.io) |
| Sound | [pamixer](https://github.com/cdemoulins/pamixer) - [playerctl](https://github.com/acrisci/playerctl) |
| Screenshoot Tools | [grim](https://gitlab.freedesktop..org/emersion/grim) - [slurp](https://github.com/emersion/slurp) - [swappy](https://github.com/jtheoof/swappy) |
| Clipboard | [wl-clipboard](https://github.com/bugaevc/wl-clipboard) - [cliphist](https://github.com/sentriz/cliphist) |
| Game Apps | [Steam](https://store.steampowered.com) - [Discord](https://discordapp.com) - [PrismLauncher](https://prismlauncher.org) - [KMahjongg](https://invent.kde.org/games/kmanjongg) - [KMines](https://invent.kde.org/games/kmines)|

### River

<div align="center">
  <img src="assets/screenshoots/river/foot-fastfetch.png" alt="Fastfetch" width="45%">
  <img src="assets/screenshoots/river/waybar.png" alt="Waybar" width="45%">
  <img src="assets/screenshoots/river/wofi.png" alt="Wofi launcher" width="45%">
  <img src="assets/screenshoots/river/wofi-energy_menu.png" alt="Wofi power menu" width="45%">
  <img src="assets/screenshoots/river/nvim.png" alt="Vim" width="45%">
  <img src="assets/screenshoots/river/btop.png" alt="Htop" width="45%">
</div>

| Components |  |
|---|---|
| WM | [River (wayland)](https://codeberg.org/river/river-classic) |
| Terminal | [Foot](https://codeberg.org/dnkl/foot/) |
| File Manager | [Thunar](https://gitlab.xfce.org/xfce/thunar) |
| Status Bar | [waybar](https://github.com/alexays/waybar) |
| Launcher | [Wofi](https://hg.sr.ht/~scoopta/wofi) |
| Notifications | [Mako](https://github.com/emersion/mako) - [Libnotify](https://gitlab.gnome.org/GNOME/libnotify) |
| Screen Locker| [SwayLock](https://github.com/swaywm/swaylock) |
| Calendar | [Orage](https://gitlab.xfce.org/apps/orage) |
| Media Tools | [nomacs](https://nomacs.org) - [zathura](https://pwnet.org/projects/zathura) |

### Plasma

Just declare Plasma in a basic way

<div align="center">
  <img src="assets/screenshoots/plasma/general.png" alt="Fastfetch" width="95%">
</div>

| Components| |
|---|---|
| DE | [KDE/Plasma](https://kde.org/plasma-desktop/) |
| WM | [KWin](https://invent.kde.org/plasma/kwin) |
| Terminal | [Konsole](https://apps.kde.org/en/konsole/) |
| File Manager | [Dolphin](https://invent.kde.org/system/dolphin) - [Photos (Koko)](https://invent.kde.org/graphics/koko) |
| Media Tools | [Elisa](https://invent.kde.org/multimedia/elisa) - [Okular](https://invent.kde.org/graphics/okular) - [Gwenview](https://invent.kde.org/graphics/gwenview) - [Kamera](https://invent.kde.org/graphics/kamera) |

## Documentation

In the [docs folder](https://github.com/luantorv/nixconf/tree/main/docs) you can find a summary of the [logic of modules and imports](https://github.com/luantorv/nixconf/blob/main/docs/MODULES.md), detailed documentation on implementing [secrets](https://github.com/luantorv/nixconf/blob/main/docs/SECRETS.md), [keybinds](https://github.com/luantorv/nixconf/blob/main/docs/KEYBINDS.md), [android integration](https://github.com/luantorv/nixconf/blob/main/docs/ANDROID-INTEGRATION.md) and [how to prove or test](https://github.com/luantorv/nixconf/blob/main/docs/INSTALLATION%20and%20UPDATING.md) this configuration.

## Credits

In [CREDITS.md](CREDITS.md) you can find the sources for the images (except for the [screenshoots](https://github.com/luantorv/nixconf/tree/main/assets/screenshoots), obviously) available in this repository.

## Disclaimer

This project is primarily designed for personal use.

Feel free to adapt it, fork it, or break it.

## License

Copyright © 2026 Luis Reis Viera

Licensed under the Apache License, Version 2.0. See the `LICENSE` file for details.

## Author:

- [GitHub](https://github.com/luantorv/) @luantorv
- **Matrix**: @luis-rv:matrix.org
