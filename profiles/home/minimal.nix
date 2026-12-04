# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../modules/home/packages/minimal.nix

    ../../modules/home/editors
    ../../modules/home/files/yazi.nix

    ../../modules/home/shell
    ../../modules/home/terminal/btop.nix
    ../../modules/home/theme/colors.nix
  ];
}
