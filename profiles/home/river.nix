# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../modules/home/packages/river.nix

    ../../modules/home/river
    ../../modules/home/desktop
    ../../modules/home/editors
    ../../modules/home/files
    ../../modules/home/shell
    ../../modules/home/terminal
    ../../modules/home/theme

    ../../modules/home/cliphist.nix
  ];

  home.sessionVariables.TERMINAL = "foot";
}
