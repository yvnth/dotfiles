# adding a new user

## 1. add user to host

in `modules/hosts/<hostname>/default.nix`:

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

## 2. enable hjem for the user

in [hjem](../modules/system/hjem/default.nix), so their dotfiles get linked into `$HOME`:

```nix
hjem.users.<username>.enable = true;
```

## 3. create secrets directory

```bash
mkdir -p secrets/<hostname>/<username>
```

## 4. add secrets

```bash
sops secrets/<hostname>/<username>/<name>.yaml
```

reference them in [sops.nix](../modules/system/sops/default.nix):

```nix
sops.secrets.<name> = {
  sopsFile = ../../../secrets/<hostname>/<username>/<name>.yaml;
  key = "<key>";
  path = "/home/<username>/path/to/secret";
  owner = "<username>";
  mode = "0400";
};
```

## 5. build and switch

```bash
sudo nixos-rebuild switch --flake ~/dotfiles#<hostname>
```
