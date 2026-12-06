{ ... }:
{
  flake.nixosModules.vaultwarden =
    { ... }:
    {
      services.vaultwarden.enable = true;
      services.vaultwarden.config.DOMAIN = "https://vault.yvnth.dev";
      services.vaultwarden.config.SIGNUPS_ALLOWED = false;
      services.vaultwarden.config.ROCKET_ADDRESS = "127.0.0.1";
      services.vaultwarden.config.ROCKET_PORT = 8222;
    };
}
