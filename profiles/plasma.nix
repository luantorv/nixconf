# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, globalVars, plasma-manager, ... }:

{
  programs.steam.enable = true;
  
  imports = [
    ../modules/nixos/core
    ../modules/nixos/boot/grub.nix

    ../modules/nixos/packages.nix
    ../modules/nixos/services.nix
    ../modules/nixos/plasma.nix
    ../modules/nixos/security.nix
    ../modules/nixos/users.nix
    ../modules/nixos/variables.nix
    ../modules/nixos/android.nix
  ];

  home-manager.sharedModules = [
    plasma-manager.homeModules.plasma-manager
  ];

  home-manager.users.${globalVars.username} = { pkgs, ... }: {
    imports = [
      ../modules/home/packages/plasma.nix

      ../modules/home/plasma

      ../modules/home/desktop
      ../modules/home/editors
      ../modules/home/files
      ../modules/home/shell
      ../modules/home/terminal
      ../modules/home/theme

      ../modules/home/cliphist.nix
      ../modules/home/sops.nix
      ../modules/home/variables.nix
    ];

    home = {
      inherit (globalVars) username homeDirectory;
    };
  };
}
