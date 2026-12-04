# SPDX-FileCopyrightText: 2026 Luis
# SPDX-License-Identifier: Apache-2.0

{ config, lib, ... }:

{
  options.nixconf = {
    notesDirectory = lib.mkOption {
      type = lib.types.str;
      default = "${config.home.homeDirectory}/Notes";
      description = "Directory opened by the notes shortcuts";
    };

    wallpaperRelativePath = lib.mkOption {
      type = lib.types.str;
      default = "Images/Wallpapers";
      description = "Wallpaper directory relative to the user's home";
    };
  };

  config = {
    home.sessionVariables = {
      TERMINAL = "foot";
    };

    nixpkgs.config.allowUnfree = true;
  };
}
