# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  nixconf.users.lual = {
    description = "lual";
    homeDirectory = "/home/lual";
    homeStateVersion = "26.05";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "audio"
      "render"
      "libvirtd"
      "kvm"
    ];
    homeModules = [ ./home.nix ];
  };
}
