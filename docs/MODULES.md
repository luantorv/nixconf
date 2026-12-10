# Modules and Importing

This document explains how machines, users, system profiles, and Home Manager profiles are composed.

## Overview

```text
flake.nix
  └── hosts/<machine>/default.nix
        ├── hardware and machine-specific modules
        ├── profiles/system/<profile>.nix
        └── hosts/<machine>/users.nix
              ├── users/<name>/default.nix
              └── profiles/home/<profile>.nix
```

The system profile describes what the machine provides. The host's `users.nix` describes who exists on that machine, which host-specific permissions they receive, and which Home Manager profile is applied to each account.

## 1. `flake.nix` — entry point

`flake.nix` declares inputs and builds `nixosConfigurations.laptop` and `nixosConfigurations.server`. It passes only values needed during NixOS module evaluation through `specialArgs`, such as `systemStateVersion`, `sops-nix`, and `plasma-manager`.

User identities do not live in `flake.nix`. The target architecture is selected with the local `system` binding, while each user owns their Home Manager state version.

## 2. `hosts/<machine>/default.nix` — machine assembly

Each host imports:

- Generated and hand-written hardware modules.
- Machine-specific services such as Docker.
- `./users.nix`, which selects the users present on the machine.
- Exactly one profile from `profiles/system/`.

For example, the laptop imports `profiles/system/plasma.nix`, while the server imports `profiles/system/retro.nix`.

Each host also sets `nixconf.flakeConfiguration` to its output name (`laptop` or `server`). The user adapter propagates this value to Home Manager so shared maintenance commands rebuild the current host instead of assuming a particular profile.

The host also configures the Home Manager NixOS module. `sharedModules` makes the SOPS Home Manager options available, but no secrets are declared until a user's personal module imports `modules/home/sops.nix`.

## 3. `modules/nixos/users.nix` — multi-user adapter

This module declares the `nixconf.users` option. Each entry supports:

```nix
nixconf.users.alice = {
  description = "Alice";
  homeDirectory = "/home/alice";
  homeStateVersion = "26.05";
  shell = pkgs.zsh;
  extraGroups = [ "wheel" ];
  authorizedKeys = [ ];
  homeModules = [ ];
};
```

It generates both `users.users.<name>` and `home-manager.users.<name>`. It also imports `modules/home/variables.nix` for every managed user, so common Home Manager options are always available.

List-valued settings merge through the NixOS module system. This lets the reusable user definition provide base groups and personal modules, while a host adds its own groups and Home Manager profile.

## 4. `users/<name>/` — reusable user identity

`users/<name>/default.nix` contains properties that follow a person between machines:

- Home directory and Home Manager state version.
- Base supplementary groups.
- Personal Home Manager modules.

`users/<name>/home.nix` contains personal Home Manager settings. For example, Luis imports his SOPS declarations there and selects his notes directory. A new user's module must not import another user's secrets.

A host selects a user by importing their directory:

```nix
imports = [
  ../../users/luis
];
```

## 5. `hosts/<machine>/users.nix` — per-host distribution

This file controls which users exist and adds permissions that only make sense on that machine:

```nix
{
  imports = [
    ../../users/luis
  ];

  nixconf.users.luis = {
    extraGroups = [ "docker" ];
    authorizedKeys = [ "ssh-ed25519 ..." ];
    homeModules = [ ../../profiles/home/minimal.nix ];
  };
}
```

Docker, ADB, administrative access, and SSH keys should be granted here rather than from the service module that creates the corresponding system capability.

## 6. Profiles

Profiles are divided by evaluation domain:

| Directory | Evaluated by | Responsibility |
|---|---|---|
| `profiles/system/` | NixOS | Boot, services, desktop availability, security, system packages |
| `profiles/home/` | Home Manager | User packages, dotfiles, shell, editor, and desktop preferences |

The available profiles are `minimal.nix`, `retro.nix`, `river.nix`, and `plasma.nix`. A system profile does not select a user, and a Home Manager profile does not create a system account.

Retro extends the minimal profiles. Its system module provides the authenticated Pegasus session, audio, and controller access; its Home Manager module provides emulators, collections, and writable initial RetroArch settings. The collection definitions live in `modules/home/retro/systems.nix`. See [Retro Gaming](./RETRO-GAMING.md) for the library layout and maintenance workflow.

## 7. Home Manager values

Home Manager modules should use `config.home.username` and `config.home.homeDirectory` instead of receiving identity data through `specialArgs`.

Repository-specific per-user options live under `config.nixconf`. Currently these include:

- `nixconf.notesDirectory`
- `nixconf.wallpaperRelativePath`

The Retro Home Manager module additionally declares `nixconf.retroDirectory`, defaulting to `~/Games`, for the ROM and BIOS library and RetroArch saves.

Values shared with every Home Manager user can still be passed through `home-manager.extraSpecialArgs`, but identity and personal paths should remain in the user configuration.

## 8. Adding a user

1. Create `users/<name>/default.nix` with a `nixconf.users.<name>` definition and a stable `homeStateVersion`.
2. Optionally create `users/<name>/home.nix` for personal Home Manager settings.
3. Import `../../users/<name>` from each host where the account should exist.
4. In that host's `users.nix`, add host-only groups, SSH keys, and a `profiles/home/` module.
5. Run `nix flake check --no-build` and build every affected host.

## 9. Adding a module

1. Put system modules under `modules/nixos/` and Home Manager modules under `modules/home/`.
2. Add the module to an aggregator `default.nix` or the appropriate profile.
3. Pass external flake inputs through `specialArgs` or `extraSpecialArgs` only when the module needs them.
4. Run `git diff --check` and `nix flake check --no-build` before building the affected host.
