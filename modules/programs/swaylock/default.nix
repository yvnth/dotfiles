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

      settings.font = "JetBrainsMono Nerd Font";
      settings.font-size = 48;
      settings.image = "~/walls/bsod.png";
      settings.indicator-radius = 150;
      settings.indicator-thickness = 15;
      settings.inside-clear-color = "30344688";
      settings.inside-color = "30344688";
      settings.key-hl-color = "a6d189";
      settings.line-color = "00000000";
      settings.ring-clear-color = "f4b8e4";
      settings.ring-color = "f4b8e4";
      settings.separator-color = "00000000";
      settings.text-clear-color = "c6d0f5";
      settings.text-color = "c6d0f5";
    };
}
