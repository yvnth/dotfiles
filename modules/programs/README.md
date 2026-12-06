# adding a program

a program here is one folder with its config. every `.nix` file under
[modules/](../) is a flake-parts module loaded automatically by import-tree, so each program
lives in its own folder and defines two things: the wrapped package and a `nixosModule` that installs it.

## 1. create `modules/programs/<name>/default.nix`

for a program with a [nix-wrapper-modules](https://github.com/nix-community/nix-wrapper-modules) wrapper:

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

every `flake.wrappers.<name>` also becomes `packages.<system>.<name>`, so it can be run with `nix run`.

for a program that needs its config files in `$HOME`, add a [hjem](https://github.com/feel-co/hjem) entry to the `nixosModule`:

```nix
hjem.users.yvnth.xdg.config.files."<name>".source = "${home}/dotfiles/modules/programs/<name>/config";
```

## 2. add it to [default.nix](../hosts/satella/default.nix)

```nix
imports = with self.nixosModules; [ <name> ];
```

importing is what turns it on.
