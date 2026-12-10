# Retro Gaming

The `retro` system and Home Manager profiles turn `server` into an emulation console while retaining its SSH, Tailscale, Docker, and maintenance tools. The laptop keeps its existing profiles.

## Login and session

Boot opens the tuigreet password prompt on tty1. After authentication, a minimal Sway session starts Pegasus. New emulator windows fill the screen; setup dialogs remain available. There is no panel, application launcher, or terminal shortcut. Sway's built-in virtual terminal switching remains enabled:

- `Ctrl+Alt+F2`: maintenance console, with a separate normal login.
- `Ctrl+Alt+F1`: return to Pegasus or the graphical login prompt.

Closing Pegasus ends the graphical session and returns to the password prompt. Exiting an emulator returns to Pegasus; stopping emulation inside a standalone emulator may leave its own interface open until you quit it. This is a console-style interface for a normal user account; the account retains its existing administrative permissions.

## Initial setup

On the server, build and then activate the profile:

```bash
cd ~/nixconf
nix flake check --no-build
sudo nixos-rebuild build --flake .#server
sudo nixos-rebuild switch --flake .#server
```

With the currently pinned packages, RPCS3 builds from source. Allow extra time and memory for the first build; later rebuilds reuse it unless the package or its dependencies change.

Activation starts the graphical login service. If the machine is already in use, finish ongoing work first. Existing account passwords are retained; an account without a password needs one set with `sudo passwd luis` before graphical login.

The first Home Manager activation creates the library directories. Add your game dumps and required BIOS/firmware, then open Pegasus. No games or proprietary firmware are included.

## Library layout

```text
~/Games/
├── roms/
│   ├── nes/
│   ├── snes/
│   ├── psx/
│   ├── ps2/
│   └── ...
├── bios/
├── saves/
└── states/
```

Pegasus reads generated collections from `~/.config/pegasus-frontend/metafiles/`. Each collection scans its corresponding ROM directory, including subdirectories. Put games in the folders below and restart Pegasus or reload its game list. Empty collections do not supply games, but the **Emulators and configuration** collection is available immediately for initial emulator setup.

| ROM folder under `~/Games/roms/` | System | Default emulator |
|---|---|---|
| `nes` | NES, Famicom, Famicom Disk System | RetroArch / Mesen |
| `snes` | Super Nintendo | RetroArch / Snes9x |
| `gb`, `gbc` | Game Boy, Game Boy Color | RetroArch / Gambatte |
| `gba` | Game Boy Advance | RetroArch / mGBA |
| `n64` | Nintendo 64 | RetroArch / Mupen64Plus-Next |
| `virtualboy` | Virtual Boy | RetroArch / Beetle VB |
| `pokemini`, `gameandwatch` | Pokemon Mini, Game and Watch | RetroArch / PokeMini, GW |
| `nds` | DS, DSi | melonDS |
| `3ds` | Nintendo 3DS | Azahar |
| `gamecube`, `wii` | GameCube, Wii | Dolphin |
| `wiiu` | Wii U | Cemu |
| `switch` | Nintendo Switch | Eden |
| `sg1000` | Sega SG-1000 | RetroArch / Genesis Plus GX |
| `mastersystem`, `gamegear`, `megadrive`, `segacd` | Master System, Game Gear, Mega Drive, Sega CD | RetroArch / Genesis Plus GX |
| `sega32x` | Sega 32X | RetroArch / PicoDrive |
| `saturn` | Sega Saturn | RetroArch / Beetle Saturn |
| `dreamcast` | Dreamcast, Naomi, Atomiswave | Flycast |
| `psx` | PlayStation | RetroArch / SwanStation |
| `ps2` | PlayStation 2 | PCSX2 |
| `psp` | PlayStation Portable | PPSSPP |
| `ps3` | PlayStation 3 | RPCS3 |
| `xbox` | Original Xbox | xemu |
| `pcengine`, `pcenginecd` | PC Engine, TurboGrafx-16, PC Engine CD | RetroArch / Beetle PCE Fast |
| `supergrafx`, `pcfx` | SuperGrafx, PC-FX | RetroArch / corresponding Beetle cores |
| `ngp`, `wonderswan` | Neo Geo Pocket/Color, WonderSwan/Color | RetroArch / corresponding Beetle cores |
| `atari2600`, `atari5200`, `atari7800` | Atari 2600, 5200, 7800 | RetroArch / Stella, Atari800, ProSystem |
| `lynx`, `jaguar` | Atari Lynx, Jaguar | RetroArch / Handy, Virtual Jaguar |
| `3do` | 3DO | RetroArch / Opera |
| `arcade` | FinalBurn Neo arcade sets, including Neo Geo | RetroArch / FinalBurn Neo |
| `neogeocd`, `channelf` | Neo Geo CD, Fairchild Channel F | RetroArch / NeoCD, FreeChaF |
| `vectrex`, `odyssey2`, `intellivision` | Vectrex, Odyssey 2/Videopac, Intellivision | RetroArch / VecX, O2EM, FreeIntv |
| `msx` | MSX, MSX2, ColecoVision | RetroArch / blueMSX |
| `amiga`, `c64` | Amiga, Commodore 64 | RetroArch / PUAE, VICE |
| `amstradcpc`, `zxspectrum` | Amstrad CPC, ZX Spectrum | RetroArch / Caprice32, Fuse |
| `dos` | DOS games | RetroArch / DOSBox Pure |

Vita3K, MAME, DOSBox Staging, and ScummVM are also available in **Emulators and configuration**. Install PS Vita firmware and games through Vita3K, and launch the installed titles from its interface. Add ScummVM games through its own interface and launch them there. MAME requires a ROM set matching its version; arcade files in `roms/arcade` use FinalBurn Neo by default.

The exact supported extensions and launch commands are declared in [`systems.nix`](../modules/home/retro/systems.nix). Important format details:

- Disc systems use formats supported by their emulator. For PlayStation and Saturn, `.cue`, `.chd`, or `.m3u` avoid listing individual `.bin` tracks. Keep the tracks next to their `.cue` files. A playlist and its discs can appear separately; custom Pegasus metadata can exclude duplicates.
- GameCube/Wii accept `.rvz` as well as the other extensions listed in the module. Wii U collections accept `.wua`, `.wud`, `.wux`, and `.rpx`.
- PS3 collections select only `EBOOT.BIN` inside extracted game directories. Install firmware and package-format games through RPCS3 first. Installed games outside the ROM library can be opened through RPCS3 or added with custom metadata.
- Xbox expects disc images suitable for xemu. Its flash BIOS, MCPX ROM, and hard disk image must be configured separately in xemu.
- Azahar's collection accepts `.3ds`, `.cxi`, and `.app`. Installable titles and additional system data need setup in Azahar.
- Configure your Switch keys and firmware in Eden before launching Switch games. The firmware/keys directory is managed by Eden separately from RetroArch's BIOS directory.

These are available emulators, not a guarantee of full-speed compatibility. Modern systems, especially PS3 and Switch, depend heavily on the server's CPU/GPU and each game's compatibility. Vita3K is experimental. Xbox 360 and PS4/newer PlayStation/Xbox systems are not configured.

## BIOS, saves, and settings

RetroArch initially uses:

- BIOS/system files: `~/Games/bios`.
- Save files: `~/Games/saves`.
- Save states: `~/Games/states`.

Required BIOS names and subdirectories vary by core. Use each core's documentation, especially for disc systems, MSX, Amiga, and Atari 5200. Standalone emulators keep their own settings and saves; configure their firmware locations through **Emulators and configuration**. They do not automatically share RetroArch's BIOS directory.

The initial `~/.config/retroarch/retroarch.cfg` is copied only if it does not already exist. It remains writable, so controller mappings and changes made in RetroArch survive rebuilds. If RetroArch was already configured, set its BIOS/save paths and controller menu shortcut manually. Cores come from Nix and are updated with the configuration.

To relocate the library for a user, set the Home Manager option, for example in that host's user definition:

```nix
nixconf.users.luis.homeModules = [
  ../../profiles/home/retro.nix
  { nixconf.retroDirectory = "/data/games"; }
];
```

The directory must be writable by that user. Move existing files yourself and update paths in any existing RetroArch configuration; rebuilding changes collections and creates directories but does not move ROMs or overwrite emulator settings.

For additional collections, create your own files under `~/.config/pegasus-frontend/metafiles/` with a different filename, or add game directories in Pegasus settings. Generated files are managed by Home Manager. See the [Pegasus metadata reference](https://pegasus-frontend.org/docs/user-guide/meta-files/) for collections, custom launch commands, artwork, and per-game overrides.

## Controllers and sound

USB controllers use the system's device rules, including Steam-supported devices and Dolphin/RPCS3 rules. Bluetooth is enabled; pair controllers from tty2 using `bluetoothctl` (`power on`, `agent on`, `default-agent`, `scan on`, then `pair`, `trust`, and `connect` with the device address).

Configure Pegasus controls in its menu and each standalone emulator's controls separately. Fresh RetroArch settings enable gamepad autodetection and use **Start+Select** to open its menu. Choose **Quit RetroArch** to return to Pegasus, or use `Escape` on a keyboard. Standalone emulator exit shortcuts vary; configure them in the corresponding emulator.

PipeWire supplies audio. To inspect or select outputs from tty2 while the graphical session is running:

```bash
pactl list short sinks
pactl set-default-sink <sink-name>
alsamixer
```

Restart a running game if it continues using the old output. This is useful when switching between HDMI audio and the machine's analog output.

## Updating from tty2

Press `Ctrl+Alt+F2`, log in, and use the normal repository workflow:

```bash
cd ~/nixconf
git pull --ff-only
nix flake check --no-build
sudo nixos-rebuild build --flake .#server
sudo nixos-rebuild switch --flake .#server
```

To refresh dependency versions yourself, run `nix flake update`, review `git diff -- flake.lock`, then evaluate and build before switching. Return with `Ctrl+Alt+F1`. Log out of the TTY with `exit` when maintenance is finished. A running graphical session may need to be restarted to use new emulators or session settings.

For diagnostics, use `journalctl -b -u greetd`, `journalctl --user -b`, and `pactl info`. Existing authorized-key SSH access remains available for recovery.
