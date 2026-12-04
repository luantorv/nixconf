# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Common Commands

**Rebuild and switch (laptop):**
```bash
sudo nixos-rebuild switch --flake .#laptop
```

**Rebuild and switch (server):**
```bash
sudo nixos-rebuild switch --flake .#server
```

**Update flake inputs then rebuild:**
```bash
nix flake update
sudo nixos-rebuild switch --flake .#laptop
```

**Edit secrets:**
```bash
nix run nixpkgs#sops -- secrets/secrets.yaml
```

**Test a build without switching:**
```bash
sudo nixos-rebuild build --flake .#laptop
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

Secrets use `sops-nix` with age encryption derived from the user's SSH ed25519 key. `secrets/secrets.yaml` is encrypted and safe to commit. `.sops.yaml` at the repo root declares which age keys can decrypt it. Secrets are declared in `modules/home/sops.nix` and decrypted at activation time. See `docs/SECRETS.md` for the full bootstrap procedure for new machines.

### Adding a New Machine

1. Copy `hardware-configuration.nix` from `nixos-generate-config` output into `hosts/<newmachine>/`.
2. Create `hosts/<newmachine>/default.nix` importing hardware files and a profile.
3. Create `hosts/<newmachine>/users.nix` and import the required reusable users.
4. Add a `nixosConfigurations.<newmachine>` entry in `flake.nix` with the appropriate `specialArgs`.
5. Bootstrap SOPS for each user that enables personal secrets (see `docs/SECRETS.md`).
