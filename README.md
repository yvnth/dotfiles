# nixos dotfiles ❄️

personal [nixos](https://nixos.org/) configuration, managed with [flakes](https://wiki.nixos.org/wiki/Flakes) and [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules).

see [bootstrap](docs/BOOTSTRAP.md) for fresh install instructions.

## repo layout

```
docs/             # reference documentation
modules/hosts/    # per-machine configuration
modules/system/   # nixosModules
modules/programs/ # wrapped programs
pkgs/             # custom packages
secrets/          # sops-nix encrypted secrets
```

## documentation

- [adding a system module](modules/system/README.md)
- [adding a program](modules/programs/README.md)
- [adding a new host](docs/NEW-HOST.md)
- [adding a new user](docs/NEW-USER.md)
- [adding a custom package](pkgs/README.md)
- [hosts](modules/hosts/README.md)
- [managing secrets](secrets/README.md)

## stack

- **my text editor of choice:** [neovim](https://neovim.io) • [my neovim configuration](https://github.com/yvnth/nvim)
- **window manager:** [hyprland](https://hypr.land/)
- **secure boot:** [lanzaboote](https://github.com/nix-community/lanzaboote)
- **secrets:** [sops-nix](https://github.com/Mic92/sops-nix)
