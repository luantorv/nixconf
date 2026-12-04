# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  programs.steam.enable = true;

  imports = [
    ../../modules/nixos/core
    ../../modules/nixos/boot/grub.nix
    ../../modules/nixos/greetd.nix

    ../../modules/nixos/packages.nix
    ../../modules/nixos/services.nix
    ../../modules/nixos/security.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/variables.nix
    ../../modules/nixos/android.nix
  ];
}
