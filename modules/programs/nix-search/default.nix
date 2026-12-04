{ self, ... }:
{
  flake.nixosModules.nix-search =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.nix-search ];
    };

  flake.wrappers.nix-search =
    {
      wlib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.modules.default ];

      config.package = pkgs.writeShellApplication {
        name = "ns";
        runtimeInputs = [
          pkgs.fzf
          pkgs.nix-search-tv
        ];
        text = "exec bash ${pkgs.nix-search-tv.src}/nixpkgs.sh \"$@\"";
      };
    };
}
