# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ plasma-manager, ... }:

{
  programs.steam.enable = true;

  imports = [
    ../../modules/nixos/core
    ../../modules/nixos/boot/grub.nix

    ../../modules/nixos/packages.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/plasma.nix
    ../../modules/nixos/security.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/variables.nix
    ../../modules/nixos/android.nix
  ];

  home-manager.sharedModules = [
    plasma-manager.homeModules.plasma-manager
  ];
}
