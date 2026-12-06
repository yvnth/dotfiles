{ ... }:
{
  flake.nixosModules.immich =
    { ... }:
    {
      services.immich.enable = true;
      services.immich.host = "127.0.0.1";
      services.immich.port = 2283;
    };
}
