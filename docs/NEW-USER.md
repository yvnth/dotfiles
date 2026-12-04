# Adding a New User

## 1. Add User to Host

In `modules/hosts/<hostname>/default.nix`:

```nix
users.users.<username> = {
  isNormalUser = true;
  description = "<username>";
  shell = pkgs.zsh;
  extraGroups = [
    "wheel"
    "networkmanager"
  ];
};
```

## 2. Create Secrets Directory

```bash
mkdir -p secrets/<hostname>/<username>
```

## 3. Add Secrets

```bash
sops secrets/<hostname>/<username>/<name>.yaml
```

Reference them in [sops.nix](../modules/system/sops/default.nix):

```nix
sops.secrets.<name> = {
  sopsFile = ../../../secrets/<hostname>/<username>/<name>.yaml;
  key = "<key>";
  path = "/home/<username>/path/to/secret";
  owner = "<username>";
  mode = "0400";
};
```

## 4. Build and Switch

```bash
sudo nixos-rebuild switch --flake ~/dotfiles#<hostname>
```
