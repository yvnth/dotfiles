{ ... }:
{
  flake.nixosModules.scripts =
    { config, ... }:
    let
      home = config.users.users.yvnth.home;
    in
    {
      systemd.tmpfiles.rules = [
        "d ${home}/.local/bin 0755 yvnth users -"
        "L+ ${home}/.local/bin/scripts - - - - ${home}/dotfiles/modules/programs/scripts/"
      ];
    };
}
