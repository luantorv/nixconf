# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, pkgs, ... }:

let
  wallpaperDirectory = "${config.home.homeDirectory}/${config.nixconf.wallpaperRelativePath}";
in
{
  systemd.user.targets.river-session = {
    Unit = {
      Description = "river compositor session";
      Decumentation = [ "man:river(1)" ];
      BindsTo = [ "graphical-session.target" ];
      Wants = [ "graphical-session-pre.target" "tray.target" ];
      After = [ "graphical-session-pre.target" ];
    };
  };

  xdg.configFile."river/init" = {
    executable = true;
    text = ''
      #!/bin/sh

      # Importar variables del entorno de systemd y activar el target gráfico
      dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=river
      systemctl --user start graphical-session.target
      systemctl --user start mako
      systemctl --user start udiskie

      # Configuración básica
      riverctl set-repeat 50 300

      riverctl background-color 0x141310
      riverctl border-width 2
      riverctl border-color-focused 0xae9afb
      riverctl border-color-unfocused 0xc7afab

      riverctl focus-follows-mouse  enabled
      riverctl focus-follows-cursor enabled

      riverctl keyboard-layout -variant intl us

      # Configuración de rivertile
      rivertile -view-padding 0 -outer-padding 0 &
      riverctl default-layout rivertile
      riverctl send-layout-cmd rivertile "main-ratio 0.5"

      awww-daemon &

      # ===== ATAJOS =====

      # Super + Enter -> terminal
      riverctl map normal Super Return spawn foot

      # Super + Space -> wofi
      riverctl map normal Super Space spawn "pgrep wofi && pkill wofi || wofi --show drun --layer overlay"

      # Super + E -> yazi
      riverctl map normal Super E spawn "foot -e yazi"

      # Super + Shift + E -> thunar
      riverctl map normal Super+Shift E spawn thunar

      # Super + C -> VSCodium
      riverctl map normal Super C spawn codium

      # Super + Shift + D -> Discord
      riverctl map normal Super+Shift D spawn discord

      # Super + Q -> cerrar ventana focused
      riverctl map normal Super Q close

      # Super + D -> toggle fullscreen
      riverctl map normal Super D toggle-fullscreen

      # Super + B -> Alternar Waybar
      riverctl map normal Super B spawn "pkill -SIGUSR1 waybar"

      # Super + O -> Enviar ventana al proximo monitor
      riverctl map normal Super O send-to-output next

      # Super + T -> btop
      riverctl map normal Super T spawn "pgrep btop && pkill btop || foot --app-id=float-term -e btop"

      # Super + N -> foot for notes
      riverctl map normal Super N spawn "foot --app-id=float-term --working-directory=${config.nixconf.notesDirectory}"

      # Super + Shift + N -> create a fast note
      riverctl map normal Super+Shift N spawn "foot --app-id=float-term --working-directory=${config.nixconf.notesDirectory} bash -i -c 'new; exec bash'"

      # Super + W -> Seleccionar fondo estático
      riverctl map normal Super W spawn 'pgrep wofi && pkill wofi || (DIR="${wallpaperDirectory}"; IMG=$(ls $DIR | wofi --dmenu --prompt "Seleccionar Fondo:"); [ -n "$IMG" ] && awww img "$DIR/$IMG" --transition-type center && notify-send "Wallpaper" "Cambiado a: $IMG" -t 2000)'

      # Super + Alt + W -> Iniciar presentación de fondos
      riverctl map normal Super+Alt W spawn "wallpaper-cycle ${wallpaperDirectory}"

      # Super + Shift + W -> Quitar fondo de pantalla (Modo por defecto)
      riverctl map normal Super+Shift W spawn 'awww clear 000000 && pkill -f wallpaper_cycle.sh && notify-send "Wallpaper" "Se quitó el wallpaper\tUse'Super+W' o 'Super+Alt+W' para volver a poner alguno" -t 2000'

      # Super + U -> Open Yazi in mounted disks dir
      riverctl map normal Super U spawn "foot --app-id=float-term -e yazi /run/media/${config.home.username}/"

      # Super + Z -> Translate Selected Text
      riverctl map normal Super Z spawn "foot --app-id=float-term -e tra"

      # Super + Shift + L -> Read Mode
      riverctl map normal Super+Shift L spawn modo-lectura

      # Salir de River
      riverctl map normal Super+Alt E exit 

      # Navegar entre ventanas con Super = J/K
      riverctl map normal Super J focus-view next
      riverctl map normal Super K focus-view previous

      # Mover ventanas con Super + Shift + J/K
      riverctl map normal Super+Shift J swap next
      riverctl map normal Super+Shift K swap previous

      # Redimencionar
      riverctl map normal Super Period send-layout-cmd rivertile "main-ratio -0.05"
      riverctl map normal Super Comma  send-layout-cmd rivertile "main-ratio +0.05"

      # Workpaces con Super + 1-9
      for i in 1 2 3 4 5 6 7 8 9; do
        tags=$((1 << (i - 1)))
        riverctl map normal Super $i set-focused-tags $tags
        riverctl map normal Super+Shift $i set-view-tags $tags
      done

      # Control de Volumen
      riverctl map normal None XF86AudioRaiseVolume spawn 'sh -c "pamixer -i 5; notify-send Volume \"$(pamixer --get-volume)%\" -t 2000"'
      riverctl map normal None XF86AudioLowerVolume spawn 'sh -c "pamixer -d 5; notify-send Volume \"$(pamixer --get-volume)%\" -t 2000"'
      riverctl map normal None XF86AudioMute        spawn 'sh -c "pamixer -t; if pamixer --get-mute | grep -q true; then notify-send Volume \"Muted\" -t 2000; else notify-send Volume \"$(pamixer --get-volume)%\" -t 2000; fi"'
      riverctl map normal None XF86AudioMicMute spawn 'sh -c "pamixer --default-source -t; if pamixer --default-source --get-mute | grep -q true; then notify-send Microphone \"Muted\" -t 2000; else notify-send Microphone \"Unmuted\" -t 2000; fi"'

      # Control de Brillo
      riverctl map normal None XF86MonBrightnessUp spawn "sh -c 'brightnessctl set +5% && notify-send Brightness \"$(brightnessctl | grep -oP '\d+(?=%)')%\" -t 2000'"
      riverctl map normal None XF86MonBrightnessDown spawn "sh -c 'brightnessctl set 5%- && notify-send Brightness \"$(brightnessctl | grep -oP '\d+(?=%)')%\" -t 2000'"

      # Controles Multimedia
      riverctl map normal None XF86AudioPlay spawn sh -c 'playerctl play-pause; notify-send Media "$(playerctl status)" -t 2000'
      riverctl map normal None XF86AudioNext spawn sh -c 'playerctl next; notify-send Media "$(playerctl metadata title)" -t 2000'
      riverctl map normal None XF86AudioPrev spawn sh -c 'playerctl previous; notify-send Media "$(playerctl metadata title)" -t 2000'
      riverctl map normal None XF86AudioStop spawn sh -c 'playerctl stop; notify-send Media Stopped -t 2000'

      # Menu de energia
      riverctl map normal Super L spawn 'pgrep wofi && pkill wofi || (echo -e "1. Bloquear\n2. Sesion\n3. Reiniciar\n4. Apagar\n5. Hibernar\n6. Portapapeles" | wofi --dmenu --header "SISTEMA:" | awk "{print \$2}" | xargs -I{} sh -c "case {} in Bloquear) swaylock -f;; Sesion) riverctl exit;; Reiniciar) reboot;; Apagar) poweroff;; Hibernar) systemctl hibernate;; Portapapeles) cliphist wipe;; esac")'

      # Portapapeles
      riverctl spawn "systemctl --user start cliphist"
      riverctl map normal Super V spawn "sh -c 'pgrep wofi && pkill wofi || (cliphist list | wofi --dmenu --prompt 'Portapapeles' | cliphist decode | wl-copy)' "

      # Super 0 -> Enviar ventanas de la pantalla actual al otro monitor
      riverctl map normal Super 0 spawn "riverctl focus-output next && riverctl set-focused-tags $(riverctl -view-get-tags)"

      # TouchPad
      riverctl input '*Touchpad*' tap enabled
      riverctl input '*Touchpad*' natural-scroll enabled
      riverctl input '*Touchpad*' accel_profile adaptive

      # Ventanas flotantes para módulos de Waybar
      riverctl rule-add -app-id 'float-term' float
      riverctl rule-add -app-id 'float-term' dimensions 1200 700
      riverctl rule-add -app-id 'float-term' border-color-focused "0x7ebae4ff"

      # Super + F1 -> Battery Save Power Mode
      riverctl map normal Super F1 spawn "powerprofilesctl set power-saver && notify-send 'Energía' 'Modo Ahorro de Batería Activo' -u low"

      # Super + F2 -> Balanced Power Mode
      riverctl map normal Super F2 spawn "powerprofilesctl set balanced && notify-send 'Energía' 'Modo Balanceado Activo' -u normal"

      # Super + F3 -> Performance Power Mode
      riverctl map normal Super F3 spawn "powerprofilesctl set performance && notify-send 'Energía' 'Modo Performance Activo' -u critical"

      # Screenshoots
      riverctl map normal Super+Shift P spawn 'grim -g "$(slurp -b 00000088 -c ffffffff -s 00000000)" - | swappy -f - && notify-send "Captura" "Imagen guardada o copiada" -i camera'
      riverctl map normal None Print    spawn 'grim - | swappy -f - && notify-send "Captura" "Imagen guardada o copiada" -i camera'
      riverctl rule-add -app-id 'swappy' float

      # Layout
      riverctl default-layout rivertile
      rivertile -view-padding 0 -outer-padding 0 &

      # Iniciar waybar
      pkill waybar
      (sleep 2 && waybar) &
    '';
  };
}
