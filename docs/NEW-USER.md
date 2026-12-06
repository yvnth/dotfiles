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

## 2. create secrets directory

```bash
mkdir -p secrets/<hostname>/<username>
```

## 3. add secrets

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

## 4. build and switch

```bash
sudo nixos-rebuild switch --flake ~/dotfiles#<hostname>
```
