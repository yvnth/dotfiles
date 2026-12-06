{ ... }:
{
  flake.nixosModules.miru =
    { pkgs, ... }:
    {
      environment.systemPackages = [ pkgs.miru ];

      hjem.users.yvnth.xdg.config.files."miru/config.toml".source = ./config.toml;
    };
}
