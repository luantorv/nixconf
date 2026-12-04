# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, lib, pkgs, ... }:

let
  cfg = config.nixconf.users;
in
{
  options.nixconf = {
    flakeConfiguration = lib.mkOption {
      type = lib.types.str;
      description = "Flake configuration name used to rebuild this host";
    };

    users = lib.mkOption {
      description = "Users managed by this NixOS configuration";
      default = { };
      type = lib.types.attrsOf (lib.types.submodule ({ name, ... }: {
        options = {
          description = lib.mkOption {
            type = lib.types.str;
            default = name;
            description = "Human-readable account description";
          };

          homeDirectory = lib.mkOption {
            type = lib.types.str;
            default = "/home/${name}";
            description = "Absolute path to the user's home directory";
          };

          homeStateVersion = lib.mkOption {
            type = lib.types.str;
            description = "Home Manager state version for this user";
          };

          shell = lib.mkOption {
            type = lib.types.package;
            default = pkgs.zsh;
            description = "Login shell";
          };

          extraGroups = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "Supplementary groups assigned to the user";
          };

          authorizedKeys = lib.mkOption {
            type = lib.types.listOf lib.types.str;
            default = [ ];
            description = "SSH public keys authorized for the user";
          };

          homeModules = lib.mkOption {
            type = lib.types.listOf lib.types.deferredModule;
            default = [ ];
            description = "Home Manager modules enabled for the user";
          };
        };
      }));
    };
  };

  config = {
    programs.zsh.enable = true;

    users.users = lib.mapAttrs (_: user: {
      isNormalUser = true;
      home = user.homeDirectory;
      inherit (user) description shell extraGroups;
      openssh.authorizedKeys.keys = user.authorizedKeys;
    }) cfg;

    home-manager.users = lib.mapAttrs (username: user: {
      imports = [ ../home/variables.nix ] ++ user.homeModules;

      home = {
        inherit username;
        homeDirectory = user.homeDirectory;
        stateVersion = user.homeStateVersion;
      };

      nixconf.flakeConfiguration = config.nixconf.flakeConfiguration;
    }) cfg;
  };
}
