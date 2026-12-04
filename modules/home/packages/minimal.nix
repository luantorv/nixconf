# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono
    procps

    unar
    zip

    yazi
    exiftool
    ffmpegthumbnailer
    poppler-utils
    fzf
    lazygit
    atuin
    zoxide
    eza
    bat
    fd
    ripgrep
    btop
    tailscale
    onefetch
    hyfetch
    git-fame

    benhsm-minesweeper
    cmatrix

    (pkgs.writeShellApplication {
      name = "gen-mt";
      text = builtins.replaceStrings
        [ "@flakeConfiguration@" ]
        [ config.nixconf.flakeConfiguration ]
        (builtins.readFile ./scripts/gen-mt.sh);
    })
  ];
}
