# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../users/luis
  ];

  nixconf.users.luis = {
    extraGroups = [ "docker" ];
    authorizedKeys = [
      # This is a public key, no worry
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK6Gf9ipzbPYD6zADlf9y4ZV6I8ntNG9JIzHjBLEJybh luantorv@gmail.com"
    ];
    homeModules = [ ../../profiles/home/minimal.nix ];
  };
}
