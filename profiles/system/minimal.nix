# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../modules/nixos/core/base.nix
    ../../modules/nixos/core/nix.nix
    ../../modules/nixos/boot/systemd-boot.nix
    ../../modules/nixos/packages.nix
    ../../modules/nixos/users.nix
    ../../modules/nixos/variables.nix
  ];
}
