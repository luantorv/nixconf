# NixConf

Personal NixOS configuration for a Plasma laptop and a minimal server, managed as a flake with Home Manager and SOPS.

The repository separates machine capabilities from user environments:

- `profiles/system/` selects NixOS services, boot configuration, and desktop availability.
- `profiles/home/` selects Home Manager packages and preferences.
- `users/` stores reusable user identities and personal settings.
- `hosts/<host>/users.nix` decides which users exist on each machine and grants host-specific permissions.

## Hosts

| Flake output | Hostname | System profile | Home profile |
|---|---|---|---|
| `laptop` | `nichos` | Plasma | Plasma |
| `server` | `server` | Minimal | Minimal |

Both hosts currently include the reusable `luis` account. Their groups, SSH keys, and Home Manager profiles are selected independently.

## Structure

```text
.
├── assets/                 # Wallpapers and screenshots
├── docs/                   # Installation and configuration guides
├── hosts/                  # Hardware and per-machine composition
│   ├── laptop/
│   │   ├── default.nix
│   │   └── users.nix
│   └── server/
│       ├── default.nix
│       └── users.nix
├── modules/
│   ├── home/               # Reusable Home Manager modules
│   └── nixos/              # Reusable NixOS modules
├── profiles/
│   ├── home/               # minimal, River, and Plasma user profiles
│   └── system/             # minimal, River, and Plasma system profiles
├── shells/                  # Language-specific development flakes
├── users/
│   └── luis/               # Reusable identity and personal settings
├── flake.nix
└── flake.lock
```

See [Modules and Importing](./docs/MODULES.md) for the complete composition model and instructions for adding another user.

## Profiles

### Minimal

The minimal Home Manager profile provides a Zsh and Starship environment with Neovim, yazi, btop, fastfetch/hyfetch, Git utilities, archive tools, and common CLI/TUI programs. The corresponding system profile avoids graphical desktop services and is used by the server.

### River

The River profile provides the River Wayland compositor with Foot, Waybar, Wofi, Mako, Swaylock, Thunar, screenshot tools, clipboard integration, and custom keybindings.

<div align="center">
  <img src="assets/screenshoots/river/foot-fastfetch.png" alt="Foot and Fastfetch under River" width="45%">
  <img src="assets/screenshoots/river/waybar.png" alt="Waybar under River" width="45%">
  <img src="assets/screenshoots/river/wofi.png" alt="Wofi launcher" width="45%">
  <img src="assets/screenshoots/river/nvim.png" alt="Neovim under River" width="45%">
</div>

### Plasma

The Plasma profile enables KDE Plasma through NixOS and applies personal Plasma settings through Plasma Manager. The shared graphical package tier includes Firefox, Chromium, VSCodium, OnlyOffice, media tools, communication clients, and development utilities.

<div align="center">
  <img src="assets/screenshoots/plasma/general.png" alt="KDE Plasma desktop" width="95%">
</div>

## Common commands

Evaluate every flake output:

```bash
nix flake check --no-build
```

Build a host without activating it:

```bash
sudo nixos-rebuild build --flake .#laptop
sudo nixos-rebuild build --flake .#server
```

Activate a configuration only after a successful build:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

Enter a development shell:

```bash
nix develop ./shells/go
```

## Documentation

| Guide | Purpose |
|---|---|
| [Installation and Updating](./docs/INSTALLATION%20and%20UPDATING.md) | Fresh installation, adoption on an existing system, and updates |
| [Modules and Importing](./docs/MODULES.md) | Architecture, profiles, multi-user composition, and module placement |
| [Secrets Management](./docs/SECRETS.md) | SOPS bootstrap, recipients, and user-specific secrets |
| [Android Integration](./docs/ANDROID-INTEGRATION.md) | ADB, MTP, scrcpy, and per-user device access |
| [River Keybindings](./docs/KEYBINDS.md) | Default River shortcuts |
| [Credits](./CREDITS.md) | Wallpaper and artwork sources |

## Disclaimer

This project is primarily designed for personal use. Review host hardware, users, storage paths, encrypted-secret recipients, and state versions before adapting it to another system.

## License

Copyright © 2026 Luis Reis Viera

Licensed under the Apache License, Version 2.0. See [LICENSE](./LICENSE) for details.

## Author

- [GitHub](https://github.com/luantorv/) — `@luantorv`
- Matrix — `@luis-rv:matrix.org`
