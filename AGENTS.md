# Repository Guidelines

## Project Structure & Module Organization

`flake.nix` is the entry point and defines the `laptop` and `server` NixOS configurations. Keep machine-specific settings in `hosts/<host>/`; each host selects a system bundle from `profiles/system/`, while `hosts/<host>/users.nix` assigns a bundle from `profiles/home/` to each user. Reusable system modules belong in `modules/nixos/`, while Home Manager configuration belongs in `modules/home/`. Development-shell flakes live under `shells/`. Put explanatory material in `docs/` and images in `assets/`. See `docs/MODULES.md` before changing imports or module arguments.

## Build, Test, and Development Commands

- `nix flake check --no-build` evaluates the flake and catches structural errors without building system closures.
- `sudo nixos-rebuild build --flake .#laptop` builds the laptop configuration without activating it; substitute `server` when relevant.
- `sudo nixos-rebuild switch --flake .#laptop` builds and activates a verified configuration.
- `nix flake update` refreshes inputs and rewrites `flake.lock`; review and build the result before committing.
- `nix develop ./shells/go` enters a language-specific development shell; replace `go` with another directory under `shells/`.

## Coding Style & Naming Conventions

Use two-space indentation in Nix files, one attribute per line where blocks grow, and trailing semicolons. Preserve the SPDX header used by existing source files. Prefer lowercase descriptive filenames such as `systemd-boot.nix`; use `default.nix` as the import boundary for a module directory. Keep host-only values out of reusable modules and pass shared values through explicit module options or arguments. No repository-wide formatter is configured, so match surrounding code and inspect `git diff --check` before committing.

## Testing Guidelines

There is no separate unit-test framework or coverage requirement. Treat flake evaluation and a successful `nixos-rebuild build` for every affected host as required validation. For profile or shared-module changes, build both `laptop` and `server` when their import paths are affected. Use `switch` only after a successful build.

## Commit & Pull Request Guidelines

Recent commits use short, imperative summaries such as `add chromium` and `correct NeoVim warnings`. Keep each commit focused; commit `flake.lock` with the input change that generated it. Pull requests should explain the affected host/profile, list validation commands, link relevant issues, and include screenshots for visible River or Plasma changes.

## Secrets & Configuration

Manage `secrets/secrets.yaml` only through SOPS (`nix run nixpkgs#sops -- secrets/secrets.yaml`). Never commit decrypted values, SSH private keys, or age key files. Follow `docs/SECRETS.md` when adding recipients or secret declarations.
