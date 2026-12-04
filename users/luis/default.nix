# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  nixconf.users.luis = {
    description = "luis";
    homeDirectory = "/home/luis";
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
