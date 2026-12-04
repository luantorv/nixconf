# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  programs.plasma.shortcuts = {
    "KDE Keyboard Layout Switcher" = {
      "Switch to Last-Used Keyboard Layout" = "Meta+Alt+L";
      "Switch to Next Keyboard Layout" = "Meta+Alt+K";
    };

    kwin = {
      "Switch to Desktop 1" = "Meta+1";
      "Switch to Desktop 2" = "Meta+2";
      "Switch to Desktop 3" = "Meta+3";
      "Switch to Desktop 4" = "Meta+4";
      "Switch to Desktop 5" = "Meta+5";
      "Switch to Desktop 6" = "Meta+6";
      "Switch to Previous Screen" = "Meta+O";
      "Window Close" = "Meta+Q";
      "Window Maximize" = [
        "Meta+PgUp"
        "Meta+Ctrl+Alt+Up"
      ];
      "Window Minimize" = [
        "Meta+PgDown"
        "Meta+Ctrl+Alt+Down"
      ];
      "Window to Desktop 1" = "Meta+!";
      "Window to Desktop 2" = "Meta+@";
      "Window to Desktop 3" = "Meta+#";
      "Window to Desktop 4" = "Meta+$";
      "Window to Desktop 5" = "Meta+%";
      "Window to Desktop 6" = "Meta+^";
    };

    org_kde_powerdevil.powerProfile = [
      "Battery"
      "Meta+B"
    ];

    plasmashell = {
      "activate task manager entry 1" = [ ];
      "activate task manager entry 2" = [ ];
      "activate task manager entry 3" = [ ];
      "activate task manager entry 4" = [ ];
      "activate task manager entry 5" = [ ];
      "activate task manager entry 6" = [ ];
      clipboard_action = "Meta+Ctrl+X";
      "next activity" = "Meta+A";
      "previous activity" = "Meta+Shift+A";
    };

    "services/codium.desktop"._launch = "Meta+C";
    "services/org.kde.konsole.desktop"._launch = "Meta+Return";
  };
}
