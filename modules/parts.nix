{ inputs, ... }:
{
  imports = [
    inputs.treefmt-nix.flakeModule
    inputs.wrappers.flakeModules.wrappers
  ];

  systems = [
    "x86_64-linux"
    "aarch64-linux"
    "aarch64-darwin"
  ];

  perSystem =
    { lib, pkgs, ... }:
    {
      wrappers.packages = lib.optionalAttrs pkgs.stdenv.hostPlatform.isDarwin {
        rofi = true;
        swaylock = true;
        swaync = true;
        waybar = true;
        zathura = true;
      };

      treefmt = {
        projectRootFile = "flake.nix";
        programs.nixfmt.enable = true;
      };
    };
}
