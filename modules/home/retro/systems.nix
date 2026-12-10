# SPDX-FileCopyrightText: 2026 Luis Reis Viera
# SPDX-License-Identifier: Apache-2.0

{ pkgs }:

let
  retro = directory: name: extensions: core: {
    inherit directory name extensions core;
  };
  standalone = directory: name: extensions: package: arguments: {
    inherit directory name extensions package arguments;
  };
in
with pkgs;
[
  (retro "nes" "Nintendo NES / Famicom" "nes, unf, unif, fds, zip, 7z" libretro.mesen)
  (retro "snes" "Super Nintendo" "sfc, smc, zip, 7z" libretro.snes9x)
  (retro "gb" "Nintendo Game Boy" "gb, zip, 7z" libretro.gambatte)
  (retro "gbc" "Nintendo Game Boy Color" "gbc, zip, 7z" libretro.gambatte)
  (retro "gba" "Nintendo Game Boy Advance" "gba, zip, 7z" libretro.mgba)
  (retro "n64" "Nintendo 64" "n64, z64, v64, zip, 7z" libretro.mupen64plus)
  (retro "virtualboy" "Nintendo Virtual Boy" "vb, vboy, zip, 7z" libretro.beetle-vb)
  (retro "pokemini" "Nintendo Pokemon Mini" "min, zip, 7z" libretro.pokemini)
  (retro "gameandwatch" "Nintendo Game and Watch" "mgw, zip, 7z" libretro.gw)
  (retro "sg1000" "Sega SG-1000" "sg, bin, zip, 7z" libretro.genesis-plus-gx)
  (retro "mastersystem" "Sega Master System" "sms, zip, 7z" libretro.genesis-plus-gx)
  (retro "gamegear" "Sega Game Gear" "gg, zip, 7z" libretro.genesis-plus-gx)
  (retro "megadrive" "Sega Mega Drive / Genesis" "md, gen, bin, smd, zip, 7z" libretro.genesis-plus-gx)
  (retro "segacd" "Sega CD / Mega-CD" "cue, chd, m3u" libretro.genesis-plus-gx)
  (retro "sega32x" "Sega 32X" "32x, zip, 7z" libretro.picodrive)
  (retro "saturn" "Sega Saturn" "cue, chd, m3u" libretro.beetle-saturn)
  (retro "psx" "Sony PlayStation" "cue, chd, pbp, m3u" libretro.swanstation)
  (retro "pcengine" "NEC PC Engine / TurboGrafx-16" "pce, zip, 7z" libretro.beetle-pce-fast)
  (retro "pcenginecd" "NEC PC Engine CD" "cue, chd, m3u" libretro.beetle-pce-fast)
  (retro "supergrafx" "NEC SuperGrafx" "sgx, pce, zip, 7z" libretro.beetle-supergrafx)
  (retro "pcfx" "NEC PC-FX" "cue, chd" libretro.beetle-pcfx)
  (retro "ngp" "SNK Neo Geo Pocket / Color" "ngp, ngc, zip, 7z" libretro.beetle-ngp)
  (retro "wonderswan" "Bandai WonderSwan / Color" "ws, wsc, zip, 7z" libretro.beetle-wswan)
  (retro "atari2600" "Atari 2600" "a26, bin, zip, 7z" libretro.stella)
  (retro "atari5200" "Atari 5200" "a52, bin, car, zip, 7z" libretro.atari800)
  (retro "atari7800" "Atari 7800" "a78, bin, zip, 7z" libretro.prosystem)
  (retro "lynx" "Atari Lynx" "lnx, zip, 7z" libretro.handy)
  (retro "jaguar" "Atari Jaguar" "j64, jag, abs, cof, rom, zip, 7z" libretro.virtualjaguar)
  (retro "3do" "3DO" "iso, cue, chd" libretro.opera)
  (retro "arcade" "Arcade / Neo Geo (FinalBurn Neo)" "zip, 7z" libretro.fbneo)
  (retro "neogeocd" "SNK Neo Geo CD" "cue, chd" libretro.neocd)
  (retro "channelf" "Fairchild Channel F" "chf, bin, rom, zip, 7z" libretro.freechaf)
  (retro "vectrex" "GCE Vectrex" "vec, bin, zip, 7z" libretro.vecx)
  (retro "odyssey2" "Magnavox Odyssey 2 / Videopac" "bin, zip, 7z" libretro.o2em)
  (retro "intellivision" "Mattel Intellivision" "int, bin, rom, zip, 7z" libretro.freeintv)
  (retro "msx" "MSX / MSX2 / ColecoVision" "rom, mx1, mx2, col, dsk, cas, zip" libretro.bluemsx)
  (retro "amiga" "Commodore Amiga" "adf, adz, dms, ipf, hdf, lha, m3u" libretro.puae)
  (retro "c64" "Commodore 64" "d64, t64, tap, prg, crt, m3u, zip" libretro.vice-x64)
  (retro "amstradcpc" "Amstrad CPC" "dsk, cdt, sna, zip" libretro.cap32)
  (retro "zxspectrum" "Sinclair ZX Spectrum" "tzx, tap, z80, sna, szx, zip" libretro.fuse)
  (retro "dos" "DOS (DOSBox Pure)" "zip, dosz, exe, com, bat, conf" libretro.dosbox-pure)

  (standalone "nds" "Nintendo DS / DSi" "nds, dsi, srl" melonds "")
  (standalone "3ds" "Nintendo 3DS" "3ds, cxi, app" azahar "--fullscreen")
  (standalone "gamecube" "Nintendo GameCube" "iso, gcm, rvz, gcz, ciso" dolphin-emu "--batch --exec")
  (standalone "wii" "Nintendo Wii" "iso, wbfs, rvz, gcz, ciso, wad" dolphin-emu "--batch --exec")
  (standalone "wiiu" "Nintendo Wii U" "wua, wud, wux, rpx" cemu "-f -g")
  (standalone "switch" "Nintendo Switch" "nsp, xci, nro" eden "-f -g")
  (standalone "ps2" "Sony PlayStation 2" "iso, bin, chd, cso, m3u" pcsx2 "-batch -fullscreen --")
  (standalone "psp" "Sony PlayStation Portable" "iso, cso, chd, pbp" ppsspp "--fullscreen")
  ((standalone "ps3" "Sony PlayStation 3" "" rpcs3 "--no-gui") // {
    regex = "(?i)(^|.*/)EBOOT\\.BIN$";
  })
  (standalone "dreamcast" "Sega Dreamcast / Naomi / Atomiswave" "gdi, cdi, chd, zip, 7z" flycast "")
  (standalone "xbox" "Microsoft Xbox" "iso" xemu "-full-screen -dvd_path")
]
