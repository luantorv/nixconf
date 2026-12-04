# Android Integration

Android device support is split between a system capability and per-user authorization.

## System configuration

`modules/nixos/android.nix` enables GVfs and installs:

- `android-tools` for ADB commands.
- `libmtp` for MTP file transfer.
- `scrcpy` for screen mirroring and remote control.

Graphical system profiles import this module. To enable it on another profile, add:

```nix
imports = [
  ../../modules/nixos/android.nix
];
```

## User access

Grant ADB device access only to the users who need it. Add `adbusers` in the host's `users.nix`:

```nix
nixconf.users.alice.extraGroups = [ "adbusers" ];
```

For example, the laptop grants this group to Luis in `hosts/laptop/users.nix`; the server does not.

After adding the group, rebuild and start a new login session so the supplementary group takes effect.

## Usage

- Use a graphical file manager backed by GVfs for MTP transfers.
- Run `adb devices` to verify USB debugging access.
- Run `scrcpy` with an Android device connected over USB, or after configuring ADB over TCP/IP.
