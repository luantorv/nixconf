# SPDX-FileCopyrightText: 2026 Luis
# SPDX-License-Identifier: Apache-2.0

{ config, ... }:

let
  wallpaperDirectory = "${config.home.homeDirectory}/${config.nixconf.wallpaperRelativePath}";
in
{
  home.activation.copyWallpapers = config.lib.dag.entryAfter [ "writeBoundary" ] ''
    if [ ! -d "${wallpaperDirectory}" ] || [ -z "$(ls -A "${wallpaperDirectory}")" ]; then
      mkdir -p "${wallpaperDirectory}"
      cp ${../../../assets/wallpapers}/* "${wallpaperDirectory}/"
    fi
  '';
}
