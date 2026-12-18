# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ pkgs, ... }:

{
  imports = [
    ../../users/luis
    ../../users/lual
  ];

  nixconf.users.luis = {
    extraGroups = [
      "adbusers"
      "docker"
    ];
    homeModules = [
      ../../profiles/home/plasma.nix
      {
        programs.plasma.input.touchpads = [
          {
            name = "ELAN06E9:00 04F3:332E Touchpad";
            vendorId = "04f3";
            productId = "332e";
            disableWhileTyping = false;
            naturalScroll = true;
          }
        ];

        programs.plasma.input.mice = [
          {
            name = "ELAN06E9:00 04F3:332E Mouse";
            vendorId = "04f3";
            productId = "332e";
            naturalScroll = true;
          }
        ];

        programs.plasma.startup.startupScript.laptop-display = {
          runAlways = true;
          text = ''
            ${pkgs.kdePackages.libkscreen}/bin/kscreen-doctor output.eDP-1.scale.1.1
          '';
        };
      }
    ];
  };

  nixconf.users.lual = {
    extraGroups = [
      "adbusers"
      "docker"
    ];
    homeModules = [ ../../profiles/home/river.nix ];
  };
}
