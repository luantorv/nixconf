# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ pkgs, ... }:

{
  programs.plasma = {
    enable = true;

    input.touchpads = [
      {
        name = "SYNA2BA6:00 06CB:CE2D Touchpad";
        vendorId = "06cb";
        productId = "ce2d";
        naturalScroll = true;
      }
    ];

    kscreenlocker = {
      timeout = 15;
      appearance.wallpaper = "${pkgs.kdePackages.plasma-workspace-wallpapers}/share/wallpapers/ScarletTree";
    };

    kwin = {
      effects.desktopSwitching.navigationWrapping = true;
      tiling.padding = 4;
      virtualDesktops = {
        number = 6;
        rows = 2;
      };
    };

    powerdevil.battery = {
      powerButtonAction = "sleep";
      whenLaptopLidClosed = "doNothing";
      whenSleepingEnter = "standbyThenHibernate";
    };

    configFile = {
      kdeglobals = {
        General = {
          XftAntialias = true;
          XftHintStyle = "hintslight";
          XftSubPixel = "vbgr";
        };
        KDE = {
          AnimationDurationFactor = 0.125;
          LookAndFeelPackage = "Nothing";
        };
      };

      kwinrc.MouseBindings.CommandTitlebarWheel = "Change Opacity";
    };
  };
}
