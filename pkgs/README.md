# my custom packages

custom packages: dropped from nixpkgs, not yet in nixpkgs, or my own patched/forked versions.

each sub-directory = one package, pulled in via `callPackage`.

## adding a package

- new directory under `pkgs/<name>/`
- `default.nix` with the derivation

*note: if this grows to a significant amount, i'll spin these off into my own nur (nix user repository) instead.*
