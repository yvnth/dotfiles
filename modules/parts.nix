{ inputs, ... }:
{
  imports = [ inputs.wrappers.flakeModules.wrappers ];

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

      formatter = pkgs.writeShellApplication {
        name = "nixfmt-all";
        runtimeInputs = [
          pkgs.findutils
          pkgs.nixfmt
        ];
        text = ''
          if [ $# -eq 0 ]; then set -- .; fi
          find "$@" -name '*.nix' -type f -not -path '*/.direnv/*' -exec nixfmt {} +
        '';
      };
    };
}
