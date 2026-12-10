# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ config, lib, pkgs, ... }:

let
  root = config.nixconf.retroDirectory;
  systems = import ./systems.nix { inherit pkgs; };
  cores = lib.unique (map (system: system.core) (builtins.filter (system: system ? core) systems));
  retroarch = pkgs.wrapRetroArch { inherit cores; };

  launch = system:
    if system ? core then
      let
        coreName = lib.replaceStrings [ "-" ] [ "_" ] system.core.core;
        coreFile = "${system.core}${system.core.libretroCore}/${coreName}_libretro.so";
      in
      ''${retroarch}/bin/retroarch --fullscreen -L "${coreFile}" "{file.path}"''
    else
      ''${lib.getExe system.package} ${system.arguments} "{file.path}"'';

  tools = [
    { name = "RetroArch"; package = retroarch; }
    { name = "Dolphin (GameCube / Wii)"; package = pkgs.dolphin-emu; }
    { name = "melonDS (DS / DSi)"; package = pkgs.melonds; }
    { name = "Azahar (3DS)"; package = pkgs.azahar; }
    { name = "PCSX2 (PS2)"; package = pkgs.pcsx2; }
    { name = "PPSSPP (PSP)"; package = pkgs.ppsspp; }
    { name = "RPCS3 (PS3)"; package = pkgs.rpcs3; }
    { name = "Flycast (Dreamcast / Naomi)"; package = pkgs.flycast; }
    { name = "Cemu (Wii U)"; package = pkgs.cemu; }
    { name = "Eden (Switch)"; package = pkgs.eden; }
    { name = "Vita3K (PS Vita)"; package = pkgs.vita3k; }
    { name = "xemu (Xbox)"; package = pkgs.xemu; }
    { name = "MAME"; package = pkgs.mame; }
    {
      name = "DOSBox Staging";
      package = pkgs.dosbox-staging;
      command = lib.getExe' pkgs.dosbox-staging "dosbox-staging";
    }
    { name = "ScummVM"; package = pkgs.scummvm; }
  ];

  toolCommand = tool: tool.command or (lib.getExe tool.package);

  initialRetroarchConfig = pkgs.writeText "retroarch.cfg" ''
    video_fullscreen = "true"
    menu_driver = "ozone"
    system_directory = "${root}/bios"
    savefile_directory = "${root}/saves"
    savestate_directory = "${root}/states"
    input_autodetect_enable = "true"
    input_menu_toggle_gamepad_combo = "4"
    input_exit_emulator = "escape"
    config_save_on_exit = "true"
    menu_show_core_updater = "false"
    menu_show_online_updater = "false"
  '';
in
{
  options.nixconf.retroDirectory = lib.mkOption {
    type = lib.types.str;
    default = "${config.home.homeDirectory}/Games";
    description = "Absolute directory for the ROM library, BIOS files, saves, and save states";
  };

  config = {
    home.packages = lib.unique (map (tool: tool.package) tools) ++ [ pkgs.pegasus-frontend ];

    # Global metadata is read automatically; users can still edit Pegasus settings.
    xdg.configFile = builtins.listToAttrs (map (system: {
      name = "pegasus-frontend/metafiles/${system.directory}.metadata.pegasus.txt";
      value.text = ''
        collection: ${system.name}
        shortname: ${system.directory}
        directory: ${root}/roms/${system.directory}
        ${if system ? regex then "regex: ${system.regex}" else "extensions: ${system.extensions}"}
        launch: ${launch system}
      '';
    }) systems) // {
      "pegasus-frontend/metafiles/tools.metadata.pegasus.txt".text = ''
        collection: Emulators and configuration
        shortname: tools

        ${lib.concatMapStringsSep "\n\n" (tool: ''
          game: ${tool.name}
          file: ${toolCommand tool}
          launch: ${toolCommand tool}
        '') tools}
      '';
    };

    # Seed a writable config once, preserving controller mappings and GUI changes.
    home.activation.retroDirectories = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      run mkdir -p ${lib.escapeShellArgs (
        [ "${root}/bios" "${root}/saves" "${root}/states" "${config.xdg.configHome}/retroarch" ]
        ++ map (system: "${root}/roms/${system.directory}") systems
      )}
      if [ ! -e ${lib.escapeShellArg "${config.xdg.configHome}/retroarch/retroarch.cfg"} ]; then
        run install -m 600 ${initialRetroarchConfig} ${lib.escapeShellArg "${config.xdg.configHome}/retroarch/retroarch.cfg"}
      fi
    '';
  };
}
