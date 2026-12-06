{ ... }:
{
  flake.nixosModules.hypr =
    { config, pkgs, ... }:
    let
      home = config.users.users.yvnth.home;
    in
    {
      programs.hyprland.enable = true;
      programs.hyprland.xwayland.enable = true;

      xdg.portal.enable = true;
      xdg.portal.xdgOpenUsePortal = true;
      xdg.portal.extraPortals = [
        pkgs.xdg-desktop-portal-gtk
        pkgs.xdg-desktop-portal-hyprland
      ];
      xdg.portal.config.common.default = [ "gtk" ];
      xdg.portal.config.hyprland.default = [
        "hyprland"
        "gtk"
      ];

      hjem.users.yvnth.xdg.config.files."hypr".source = "${home}/dotfiles/modules/programs/hypr/config";
    };
}
