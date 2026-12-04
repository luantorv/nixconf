# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      ff = "fastfetch";
      of = "onefetch";
      hf = "hyfetch";
      ls = "eza";
      ll = "eza -l";
      la = "eza -la";
      lt = "eza --tree";
      cat = "bat";
      fm = "yazi";
      find = "fd";
      grep = "rg";
      cd = "z";
      lg = "lazygit";
      ld = "lazydocker";
      gf = "git-fame";

      new = "nvim $(date +%Y-%m-%d_%H:%M:%S).md";
      vim = "nvim";
      vi  = "nvim";
      v = "nvim";
      
      dev = "nix develop";
      shell = "nix shell";
      ns = "nix-shell -p";
      
      gen-rb = "sudo nixos-rebuild switch --flake ~/nixconf#${config.nixconf.flakeConfiguration}";
      gen-up = "nix flake update ~/nixconf";
      gen-gc = "sudo nix-collect-garbage --delete-older-than 7d";
      gen-op = "nix-store --optimise";
      gen-ls = "sudo nix-env --list-generations --profile /nix/var/nix/profiles/system";

      bm = "minesweeper";
      buscaminas = "minesweeper";
    };
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.atuin = {
    enable = true;
    enableBashIntegration = true;
    settings = {
      auto_sync = true;
      sync_frequency = "5m";
      search_mode = "fuzzy";
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };
}
