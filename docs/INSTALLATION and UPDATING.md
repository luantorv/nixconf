# Installation and Updating

## Prerequisites

The target must be NixOS with flakes available. If flakes are not enabled in the environment running the command, append:

```text
--extra-experimental-features "nix-command flakes"
```

The repository currently exposes two NixOS configurations:

- `laptop`: Plasma desktop and graphical Home Manager profile.
- `server`: Minimal system and Home Manager profile.

## Configure users before installation

User identities are reusable, while profile selection and permissions are host-specific.

Create `users/alice/default.nix`:

```nix
{ ... }:

{
  nixconf.users.alice = {
    description = "Alice";
    homeDirectory = "/home/alice";
    homeStateVersion = "26.05";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
```

Then select Alice on the laptop in `hosts/laptop/users.nix`:

```nix
{ ... }:

{
  imports = [
    ../../users/alice
  ];

  nixconf.users.alice = {
    extraGroups = [
      "adbusers"
      "docker"
    ];
    homeModules = [ ../../profiles/home/plasma.nix ];
  };
}
```

Remove the existing Luis import and settings if the machine should not have that account. Do not change `homeStateVersion` after the user's first successful Home Manager activation without first reading the Home Manager release notes.

See [MODULES.md](./MODULES.md) for multi-user and per-host variations. Configure [SOPS](./SECRETS.md) separately for users who need personal secrets.

## Fresh NixOS installation

This assumes the target filesystems are mounted under `/mnt` and hardware configuration has been generated with:

```bash
nixos-generate-config --root /mnt
```

Clone the repository beside the generated configuration so the non-empty `/mnt/etc/nixos` directory is not overwritten:

```bash
git clone https://github.com/luantorv/nixconf.git /mnt/etc/nixconf
cp /mnt/etc/nixos/hardware-configuration.nix /mnt/etc/nixconf/hosts/laptop/hardware-configuration.nix
cd /mnt/etc/nixconf
```

Configure the intended users as described above. Newly created files must be added to the Git index because flakes ignore untracked files:

```bash
git add users/alice hosts/laptop/users.nix
```

Then evaluate the flake:

```bash
nix flake check --no-build
```

Install the selected host:

```bash
nixos-install --flake /mnt/etc/nixconf#laptop
reboot
```

After reboot, the repository will be available at `/etc/nixconf` on the installed system.

## Applying to an existing NixOS system

Clone the repository and copy the current hardware configuration:

```bash
git clone https://github.com/luantorv/nixconf.git ~/nixconf
cd ~/nixconf
cp /etc/nixos/hardware-configuration.nix hosts/laptop/hardware-configuration.nix
```

Configure users and add any new files to the Git index:

```bash
git add users/alice hosts/laptop/users.nix
```

Then evaluate and build without activating:

```bash
nix flake check --no-build
sudo nixos-rebuild build --flake .#laptop
```

Inspect any warnings and activate only after the build succeeds:

```bash
sudo nixos-rebuild switch --flake .#laptop
```

Replace `laptop` with `server` when operating on the server configuration.

## Standalone Home Manager

Standalone Home Manager is not currently exposed by this flake. The repository uses Home Manager as a NixOS module and does not define `homeConfigurations`, so `home-manager switch --flake .#<user>` will not work without adding a standalone output and adapting the required module arguments.

## Updating the repository

Pull configuration changes, evaluate, build, and then activate:

```bash
git pull --ff-only
nix flake check --no-build
sudo nixos-rebuild build --flake .#laptop
sudo nixos-rebuild switch --flake .#laptop
```

To update pinned inputs, update `flake.lock` deliberately and review the result before rebuilding:

```bash
nix flake update
git diff -- flake.lock
nix flake check --no-build
sudo nixos-rebuild build --flake .#laptop
```

Commit `flake.lock` together with the input update after every affected host builds successfully.
