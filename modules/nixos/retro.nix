# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, ... }:

let
  frontend = pkgs.writeShellApplication {
    name = "retro-frontend";
    text = ''
      status=0
      ${pkgs.pegasus-frontend}/bin/pegasus-fe || status=$?
      # Closing Pegasus, including a crash, returns to the password prompt.
      ${config.programs.sway.package}/bin/swaymsg exit || true
      exit "$status"
    '';
  };

  swayConfig = pkgs.writeText "retro-sway.conf" ''
    include /etc/sway/config.d/nixos.conf
    output * bg #000000 solid_color
    default_border none
    default_floating_border none
    focus_follows_mouse no
    popup_during_fullscreen smart
    xwayland enable

    input type:keyboard {
      xkb_layout us
      xkb_variant intl
    }

    # New games cover Pegasus; emulator setup dialogs remain usable.
    for_window [tiling] fullscreen enable
    for_window [all] inhibit_idle fullscreen

    # No desktop shortcuts. Sway's built-in Ctrl+Alt+Fn VT switching stays enabled.
    exec ${frontend}/bin/retro-frontend
  '';

  session = pkgs.writeShellScript "retro-session" ''
    export XDG_SESSION_TYPE=wayland
    export XDG_CURRENT_DESKTOP=sway
    exec ${config.programs.sway.package}/bin/sway --config ${swayConfig}
  '';
in
{
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings.default_session = {
      user = "greeter";
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd ${session}";
    };
  };

  programs.sway = {
    enable = true;
    extraPackages = [ ];
    wrapperFeatures.gtk = true;
  };

  # Reserve a password-protected maintenance console, also after a GUI failure.
  systemd.targets.multi-user.wants = [ "getty@tty2.service" ];

  hardware = {
    graphics.enable = true;
    bluetooth.enable = true;
    steam-hardware.enable = true;
  };

  services = {
    dbus.enable = true;
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };
    udev.packages = with pkgs; [ dolphin-emu rpcs3 ];
  };

  security.rtkit.enable = true;
  fonts.packages = [ pkgs.dejavu_fonts ];

  environment.systemPackages = with pkgs; [
    pegasus-frontend
    alsa-utils
    pulseaudio # pactl for choosing an HDMI/analog output from the maintenance TTY.
    bluez # bluetoothctl for pairing controllers from the maintenance TTY.
  ];
}
