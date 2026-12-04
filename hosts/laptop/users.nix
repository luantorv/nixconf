# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../users/luis
  ];

  nixconf.users.luis = {
    extraGroups = [
      "adbusers"
      "docker"
    ];
    homeModules = [ ../../profiles/home/plasma.nix ];
  };
}
