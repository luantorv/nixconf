# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ pkgs, ... }:

{
  virtualisation.docker.enable = true;

  virtualisation.libvirtd.enable = true;

  environment.systemPackages = with pkgs; [
    docker-compose
    lazydocker
  ];

  # El acceso al daemon se concede por usuario en users.nix.
}
