# Adding a new system-level module

Every `.nix` file under [modules/](../) is a flake-parts module, loaded automatically by
[import-tree](https://github.com/denful/import-tree) (dendritic pattern).

## 1. Create `modules/system/<name>/default.nix`

```nix
{ ... }:
{
  flake.nixosModules.<name> =
    { pkgs, ... }:
    {
      # your config here
    };
}
```

## 2. Add it to [default.nix](../hosts/satella/default.nix)

```nix
imports = with self.nixosModules; [ <name> ];
```
