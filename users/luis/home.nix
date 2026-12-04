# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  imports = [
    ../../modules/home/sops.nix
  ];

  nixconf.notesDirectory = "/data/notas";
}
