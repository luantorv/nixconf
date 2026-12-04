# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{
  description = "NixOS configuration";

  inputs = {
    nixpkgs-new.url = "github:nixos/nixpkgs/nixos-unstable";

    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    plasma-manager = {
      url = "github:nix-community/plasma-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Kernel optimizado de CachyOS (con cache binario en Hydra CI).
    # Rama `release`: solo kernels ya construidos y presentes en el cache.
    #nix-cachyos-kernel.url = "github:xddxdd/nix-cachyos-kernel/release";

    grub2-themes = {
      url = "github:vinceliuice/grub2-themes";
    };
  };

  #outputs = { self, nixpkgs, nixpkgs-new, home-manager, sops-nix, plasma-manager, nix-cachyos-kernel, grub2-themes, ... }:
  outputs = { self, nixpkgs, nixpkgs-new, home-manager, sops-nix, plasma-manager, grub2-themes, ... }:
    let
      system = "x86_64-linux";
      systemStateVersion = "26.05";

      pkgs-new = import nixpkgs-new {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations = {
        laptop = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit systemStateVersion sops-nix pkgs-new plasma-manager grub2-themes;
          };

          modules = [
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            grub2-themes.nixosModules.default
            ./hosts/laptop/default.nix
          ];
        };

        server = nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit systemStateVersion sops-nix;
          };

          modules = [
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            ./hosts/server/default.nix
          ];
        };
      };
    };
}
