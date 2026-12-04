# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common Commands

**Evaluate all configurations:**

```bash
nix flake check --no-build
```

**Build without activating:**

```bash
sudo nixos-rebuild build --flake .#laptop
sudo nixos-rebuild build --flake .#server
```

**Activate a verified configuration:**

```bash
sudo nixos-rebuild switch --flake .#laptop
sudo nixos-rebuild switch --flake .#server
```

**Update and validate flake inputs:**

```bash
nix flake update
nix flake check --no-build
sudo nixos-rebuild build --flake .#laptop
sudo nixos-rebuild build --flake .#server
```

**Edit secrets:**

```bash
nix run nixpkgs#sops -- secrets/secrets.yaml
```

## Architecture

### Entry Point

`flake.nix` is the single entry point. It selects the target system and system state version, then passes external module inputs through `specialArgs`. User identities are selected per host rather than defined globally.

### Layer Structure

```
flake.nix
  └── hosts/<machine>/default.nix
        ├── profiles/system/<profile>.nix
        └── hosts/<machine>/users.nix
              ├── users/<name>/default.nix
              └── profiles/home/<profile>.nix
```

**hosts/** — machine-specific concerns: hardware, boot loader, hostname, services, system profile, and the users present on that host.

**profiles/system/** — NixOS module sets for minimal, River, and Plasma machines.

**profiles/home/** — Home Manager module sets independently assigned to each user.

**users/** — reusable account identity and personal Home Manager settings. Host-only groups, SSH keys, and profile selection stay in `hosts/<machine>/users.nix`.

**modules/nixos/** — NixOS system modules. `users.nix` defines `nixconf.users` and generates both NixOS accounts and Home Manager users.

**modules/home/** — Home Manager modules organized by concern: `desktop/`, `editors/`, `files/`, `plasma/`, `river/`, `shell/`, `terminal/`, and `theme/`. Package lists live in `modules/home/packages/`.

### Secrets

Secrets use `sops-nix` with age identities derived from SSH ed25519 keys. `secrets/secrets.yaml` is encrypted, while `.sops.yaml` at the repository root declares which age recipients can decrypt it. Luis enables `modules/home/sops.nix` from his personal Home Manager module; other users must declare their own secret set. See `docs/SECRETS.md` for the bootstrap procedure.

### Adding a New Machine

1. Copy `hardware-configuration.nix` from `nixos-generate-config` output into `hosts/<newmachine>/`.
2. Create `hosts/<newmachine>/default.nix` importing hardware files and a profile.
3. Set `nixconf.flakeConfiguration = "<newmachine>"` in the host module.
4. Create `hosts/<newmachine>/users.nix` and import the required reusable users.
5. Add a `nixosConfigurations.<newmachine>` entry in `flake.nix` with the appropriate `specialArgs`.
6. Bootstrap SOPS for each user that enables personal secrets (see `docs/SECRETS.md`).
