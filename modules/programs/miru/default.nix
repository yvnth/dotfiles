{ ... }:
{
  flake.nixosModules.miru =
    { config, pkgs, ... }:
    let
      home = config.users.users.yvnth.home;

      settings = (pkgs.formats.toml { }).generate "miru-config.toml" {
        zoom = {
          factor = 2.0;
          increment = 0.25;
          max_factor = 10.0;
          smooth = true;
        };

        spotlight = {
          radius = 250;
          dim = 0.65;
          softness = 50;
          animation_speed = 14.0;
          radius_step = 20.0;
        };

        general.show_cursor = true;
      };
    in
    {
      environment.systemPackages = [ pkgs.miru ];

      systemd.tmpfiles.rules = [
        "d ${home}/.config/miru 0755 yvnth users -"
        "L+ ${home}/.config/miru/config.toml - - - - ${settings}"
      ];
    };
}
