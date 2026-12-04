# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ ... }:

{
  programs.plasma.panels = [
    {
      location = "top";
      height = 40;
      lengthMode = "fill";
      floating = true;
      opacity = "opaque";

      widgets = [
        {
          kickoff = {
            applicationsDisplayMode = "grid";
            icon = "start-here-kde";
            showButtonsFor.custom = [
              "suspend"
              "hibernate"
              "reboot"
              "shutdown"
            ];
          };
        }
        {
          pager.general = {
            displayedText = "desktopNumber";
            navigationWrapsAround = true;
          };
        }
        "org.kde.plasma.panelspacer"
        "org.kde.plasma.brightness"
        {
          digitalClock = {
            time.format = "24h";
            font = {
              family = "SFNS Display";
              size = 15;
            };
          };
        }
        "org.kde.plasma.notifications"
        "org.kde.plasma.panelspacer"
        "org.kde.plasma.marginsseparator"
        {
          systemTray.items = {
            extra = [
              "org.kde.plasma.clipboard"
              "org.kde.plasma.manage-inputmethod"
              "org.kde.plasma.devicenotifier"
              "org.kde.plasma.cameraindicator"
              "org.kde.plasma.keyboardindicator"
              "org.kde.plasma.bluetooth"
              "org.kde.plasma.weather"
              "org.kde.plasma.keyboardlayout"
              "org.kde.kscreen"
              "org.kde.plasma.battery"
              "org.kde.plasma.networkmanagement"
              "org.kde.plasma.volume"
              "org.kde.plasma.dwellclicker"
              "org.kde.merkuro.contact.applet"
            ];
            shown = [
              "org.kde.plasma.battery"
              "org.kde.plasma.networkmanagement"
              "org.kde.plasma.volume"
            ];
          };
        }
      ];
    }
    {
      location = "bottom";
      height = 48;
      lengthMode = "fit";
      hiding = "autohide";
      floating = true;

      widgets = [
        {
          iconTasks.launchers = [
            "applications:org.kde.konsole.desktop"
            "preferred://filemanager"
            "preferred://browser"
            "applications:codium.desktop"
            "applications:clickup.desktop"
          ];
        }
      ];
    }
  ];
}
