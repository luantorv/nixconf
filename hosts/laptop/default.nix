# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ pkgs, sops-nix, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./hardware.nix
    ./docker.nix
    ./users.nix
    ../../profiles/system/plasma.nix
  ];

  home-manager = {
    useUserPackages = true;
    sharedModules = [ sops-nix.homeManagerModules.sops ];
    # Plasma can recreate GTK files; preserve each backup on repeated activations.
    backupCommand = pkgs.writeShellScript "home-manager-backup" ''
      exec ${pkgs.coreutils}/bin/mv --backup=numbered -- "$1" "$1.backup"
    '';
  };

  nixconf.flakeConfiguration = "laptop";
  nixpkgs.config.allowUnfree = true;
  networking.hostName = "nichos";
}
