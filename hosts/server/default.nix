# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ sops-nix, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./hardware.nix
    ./docker.nix
    ./users.nix
    ../../profiles/system/minimal.nix
    ../../modules/nixos/server.nix
  ];

  home-manager = {
    useUserPackages = true;
    sharedModules = [ sops-nix.homeManagerModules.sops ];
    backupFileExtension = "backup";
  };

  nixconf.flakeConfiguration = "server";
  nixpkgs.config.allowUnfree = true;
  networking.hostName = "server";
}
