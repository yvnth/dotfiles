{ ... }:
{
  flake.nixosModules.stylix =
    {
      pkgs,
      ...
    }:
    {
      config.stylix.enable = true;
      config.stylix.base16Scheme.base00 = "303446";
      config.stylix.base16Scheme.base01 = "292c3c";
      config.stylix.base16Scheme.base02 = "414559";
      config.stylix.base16Scheme.base03 = "51576d";
      config.stylix.base16Scheme.base04 = "626880";
      config.stylix.base16Scheme.base05 = "c6d0f5";
      config.stylix.base16Scheme.base06 = "f2d5cf";
      config.stylix.base16Scheme.base07 = "babbf1";
      config.stylix.base16Scheme.base08 = "e78284";
      config.stylix.base16Scheme.base09 = "ef9f76";
      config.stylix.base16Scheme.base0A = "e5c890";
      config.stylix.base16Scheme.base0B = "a6d189";
      config.stylix.base16Scheme.base0C = "81c8be";
      config.stylix.base16Scheme.base0D = "8caaee";
      config.stylix.base16Scheme.base0E = "ca9ee6";
      config.stylix.base16Scheme.base0F = "eebebe";
      config.stylix.polarity = "dark";
      config.stylix.fonts.monospace.package = pkgs.nerd-fonts.jetbrains-mono;
      config.stylix.fonts.monospace.name = "JetBrainsMono Nerd Font";
      config.stylix.fonts.sansSerif.package = pkgs.nerd-fonts.jetbrains-mono;
      config.stylix.fonts.sansSerif.name = "JetBrainsMono Nerd Font";
      config.stylix.fonts.serif.package = pkgs.nerd-fonts.jetbrains-mono;
      config.stylix.fonts.serif.name = "JetBrainsMono Nerd Font";
      config.stylix.fonts.sizes.applications = 15;
      config.stylix.fonts.sizes.terminal = 15;
      config.stylix.fonts.sizes.desktop = 15;
      config.stylix.fonts.sizes.popups = 15;

      config.environment.systemPackages = [
        (pkgs.catppuccin-gtk.override {
          variant = "frappe";
          accents = [ "pink" ];
        })
        (pkgs.catppuccin-papirus-folders.override {
          flavor = "frappe";
          accent = "pink";
        })
      ];

      config.programs.dconf.profiles.user.databases = [
        {
          lockAll = false;
          settings."org/gnome/desktop/interface" = {
            icon-theme = "Papirus-Dark";
            gtk-theme = "catppuccin-frappe-pink-standard";
          };
        }
      ];
    };
}
