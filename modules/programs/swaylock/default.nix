{ self, ... }:
{
  flake.nixosModules.swaylock =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.swaylock ];
    };

  flake.wrappers.swaylock =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.swaylock ];

      settings = {
        font = "JetBrainsMono Nerd Font";
        font-size = 48;
        image = "~/walls/bsod.png";
        indicator-radius = 150;
        indicator-thickness = 15;
        inside-clear-color = "30344688";
        inside-color = "30344688";
        key-hl-color = "a6d189";
        line-color = "00000000";
        ring-clear-color = "f4b8e4";
        ring-color = "f4b8e4";
        separator-color = "00000000";
        text-clear-color = "c6d0f5";
        text-color = "c6d0f5";
      };
    };
}
