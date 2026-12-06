{ ... }:
{
  flake.nixosModules.postgresql =
    { ... }:

    {
      services.postgresql = {
        enable = true;

        ensureDatabases = [ "forgejo" ];

        ensureUsers = [
          {
            name = "forgejo";
            ensureDBOwnership = true;
          }
        ];
      };
    };
}
