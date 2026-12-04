# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

let
  staticWallpaper = ../../../assets/wallpapers/IMG_1770408326174.jpg;
  wallpaperDirectory = ../../../assets/wallpapers;
in

{
  programs.plasma = {
    workspace = {
      colorScheme = "Verdigris";
      theme = "Dracula-Solid";

      cursor = {
        theme = "Dracula-cursors";
        size = 24;
      };

      windowDecorations = {
        library = "org.kde.kwin.aurorae.v2";
        theme = "__aurorae__svg__Scratchy";
      };
    };

    fonts = {
      general = {
        family = "JetBrainsMono Nerd Font Mono";
        pointSize = 11;
      };
      fixedWidth = {
        family = "JetBrainsMono Nerd Font Mono";
        pointSize = 11;
      };
      menu = {
        family = "JetBrainsMonoNL Nerd Font Mono";
        pointSize = 11;
      };
      small = {
        family = "JetBrainsMono Nerd Font Mono";
        pointSize = 8;
      };
      toolbar = {
        family = "JetBrainsMono Nerd Font Mono";
        pointSize = 11;
      };
      windowTitle = {
        family = "JetBrainsMonoNL Nerd Font Mono";
        pointSize = 11;
      };
    };

    startup.desktopScript.wallpapers = {
      priority = 4;
      text = ''
        const allDesktops = desktops();
        for (const desktop of allDesktops) {
          if (desktop.screen === 0) {
            desktop.wallpaperPlugin = "org.kde.slideshow";
            desktop.currentConfigGroup = ["Wallpaper", "org.kde.slideshow", "General"];
            desktop.writeConfig("SlidePaths", "${wallpaperDirectory}");
            desktop.writeConfig("SlideInterval", "300");
          } else {
            desktop.wallpaperPlugin = "org.kde.image";
            desktop.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
            desktop.writeConfig("Image", "file://${staticWallpaper}");
          }
        }
      '';
    };
  };

  home.file.".local/share/color-schemes/Verdigris.colors".source = ./Verdigris.colors;
}
