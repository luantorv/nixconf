# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ sops-nix, pkgs-new, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./boot.nix
    ./hardware.nix
    ./docker.nix
    ./users.nix
    #../../modules/nixos/cachyos-kernel.nix
    ../../profiles/system/plasma.nix
  ];

  home-manager = {
    useUserPackages = true;
    extraSpecialArgs = { inherit pkgs-new; };
    sharedModules = [ sops-nix.homeManagerModules.sops ];
    backupFileExtension = "backup";
  };

  nixpkgs.config.allowUnfree = true;
  networking.hostName = "nichos";
}
