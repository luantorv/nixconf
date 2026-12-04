# Secrets Management

Secrets are managed with [sops-nix](https://github.com/Mic92/sops-nix) and encrypted to [age](https://age-encryption.org) recipients derived from SSH ed25519 keys.

## Repository layout

- `.sops.yaml` is at the repository root and lists the authorized age recipients.
- `secrets/secrets.yaml` contains encrypted values and may be committed.
- `modules/home/sops.nix` declares Luis's Home Manager secret destinations.
- `users/luis/home.nix` imports that declaration, so it is not automatically applied to every managed user.

The private SSH key and derived age identity must never be committed. The encrypted file is only safe while every authorized private identity remains protected.

## Bootstrap a new machine

There is a bootstrap dependency: the new machine needs an authorized age identity before sops-nix can decrypt its secrets.

### 1. Generate an SSH identity on the new machine

Do not overwrite an existing key without backing it up.

```bash
install -d -m 700 ~/.ssh
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519
```

### 2. Derive and store the age identity

The configured Home Manager module reads this file through `sops.age.keyFile`:

```bash
install -d -m 700 ~/.config/sops/age
nix run nixpkgs#ssh-to-age -- -private-key -i ~/.ssh/id_ed25519 > ~/.config/sops/age/keys.txt
chmod 600 ~/.config/sops/age/keys.txt
```

### 3. Obtain the public age recipient

```bash
nix run nixpkgs#ssh-to-age -- -i ~/.ssh/id_ed25519.pub
```

Copy the resulting `age1...` recipient.

### 4. Authorize the recipient

On a machine that can already decrypt `secrets/secrets.yaml`, add the recipient to the root `.sops.yaml`:

```yaml
keys:
  - &laptop age1existing...
  - &newmachine age1new...

creation_rules:
  - path_regex: secrets/.*\.yaml$
    key_groups:
      - age:
          - *laptop
          - *newmachine
```

Re-encrypt the file keys and commit both changed files:

```bash
nix run nixpkgs#sops -- updatekeys secrets/secrets.yaml
git add .sops.yaml secrets/secrets.yaml
git commit -m "authorize new machine secrets"
```

The new machine must receive that commit before its first activation.

### 5. Build and activate

```bash
nix flake check --no-build
sudo nixos-rebuild build --flake .#laptop
sudo nixos-rebuild switch --flake .#laptop
```

Replace `laptop` with the intended host.

## Add or edit a secret

Open the encrypted file through SOPS:

```bash
nix run nixpkgs#sops -- secrets/secrets.yaml
```

Add the encrypted data using the existing YAML structure, then declare its Home Manager destination in `modules/home/sops.nix`:

```nix
sops.secrets."some_service/api_key" = {
  path = "${config.home.homeDirectory}/.config/some-service/api_key";
  mode = "0600";
};
```

Evaluate and build before activation. A declaration only needs to change when the secret key, path, permissions, or owning user changes.

## Secrets for another user

Do not import Luis's `modules/home/sops.nix` for another account. Create a user-specific SOPS module and, when isolation is required, a separate encrypted YAML file and matching `.sops.yaml` creation rule. Import that module from the corresponding `users/<name>/home.nix` only.

## Files that must remain private

| File | Purpose |
|---|---|
| `~/.ssh/id_ed25519` | SSH private key |
| `~/.config/sops/age/keys.txt` | Derived private age identity |

These paths live outside the repository. Check staged changes with `git diff --cached` before every secrets-related commit.
