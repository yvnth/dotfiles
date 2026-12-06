{ ... }:
{
  flake.nixosModules.hypr =
    { config, pkgs, ... }:
    let
      home = config.users.users.yvnth.home;
    in
    {
      programs.hyprland = {
        enable = true;
        xwayland.enable = true;
      };

      xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
        extraPortals = [
          pkgs.xdg-desktop-portal-gtk
          pkgs.xdg-desktop-portal-hyprland
        ];
        config = {
          common.default = [ "gtk" ];
          hyprland.default = [
            "hyprland"
            "gtk"
          ];
        };
      };

      systemd.tmpfiles.rules = [
        "L+ ${home}/.config/hypr - - - - ${home}/dotfiles/modules/programs/hypr/config"
      ];
    };
}
