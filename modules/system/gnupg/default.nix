{ ... }:
{
  flake.nixosModules.gnupg =
    { ... }:
    {
      config = {
        programs.gnupg.agent = {
          enable = true;
          settings = {
            default-cache-ttl = 34560000;
            max-cache-ttl = 34560000;
          };
        };
      };
    };
}
