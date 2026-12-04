# Adding a program

A program here is one folder with its config. Every `.nix` file under
[modules/](../) is a flake-parts module loaded automatically by import-tree, so each program
lives in its own folder and defines two things: the wrapped package and a `nixosModule` that installs it.

## 1. Create `modules/programs/<name>/default.nix`

For a program with a [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules) wrapper:

```nix
{ self, ... }:
{
  flake.nixosModules.<name> =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.<name> ];
    };

  flake.wrappers.<name> =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.<name> ];
      settings = { /* ... */ };
    };
}
```

Every `flake.wrappers.<name>` also becomes `packages.<system>.<name>`, so it can be run with `nix run`.

For a program that needs its config files in `$HOME`, add a `systemd.tmpfiles.rules` entry to the `nixosModule`:

```nix
systemd.tmpfiles.rules = [
  "L+ ${home}/.config/<name> - - - - ${home}/dotfiles/modules/programs/<name>/config"
];
```

## 2. Add it to [default.nix](../hosts/satella/default.nix)

```nix
imports = with self.nixosModules; [ <name> ];
```

Importing is what turns it on.
