{ ... }:
{
  flake.nixosModules.scripts =
    { config, ... }:
    let
      home = config.users.users.yvnth.home;
    in
    {
      hjem.users.yvnth.files.".local/bin/scripts".source =
        "${home}/dotfiles/modules/programs/scripts/scripts";
    };
}
