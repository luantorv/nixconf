# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  # Enable bluetooth
  hardware.bluetooth.enable = true;
  services.blueman.enable = true;

  services.tlp.enable = false;
  services.power-profiles-daemon.enable = true;

  hardware.graphics.enable = true;
}
