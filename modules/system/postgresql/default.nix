{ ... }:
{
  flake.nixosModules.postgresql =
    { ... }:
    {
      services.postgresql.enable = true;
      services.postgresql.ensureDatabases = [ "forgejo" ];
      services.postgresql.ensureUsers = [
        {
          name = "forgejo";
          ensureDBOwnership = true;
        }
      ];
    };
}
