{ ... }:
{
  flake.nixosModules.hjem =
    { ... }:
    {
      hjem.clobberByDefault = true;
      hjem.users.yvnth.enable = true;
    };
}
