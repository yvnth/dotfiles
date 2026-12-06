# nixos dotfiles ❄️

personal [nixos](https://nixos.org/) configuration, managed with [flakes](https://wiki.nixos.org/wiki/Flakes), [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules) and [hjem](https://github.com/feel-co/hjem).

see [bootstrap](docs/bootstrap.md) for fresh install instructions.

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
- [adding a new host](docs/new-host.md)
- [adding a new user](docs/new-user.md)
- [hosts](modules/hosts/README.md)
- [managing secrets](secrets/README.md)

## stack

- **my text editor of choice:** [neovim](https://neovim.io) • [my neovim configuration](https://github.com/yvnth/nvim)
- **window manager:** [hyprland](https://hypr.land/)
- **my NUR:** [NUR](https://github.com/yvnth/nur-packages)
- **secure boot:** [lanzaboote](https://github.com/nix-community/lanzaboote)
- **secrets:** [sops-nix](https://github.com/Mic92/sops-nix)
