{ ... }:
{
  flake.nixosModules.paperless =
    { config, ... }:

    {
      sops.secrets.paperless_admin_password = {
        sopsFile = ../../../secrets/echidna/yvnth/paperless.yaml;
        key = "paperless_admin_password";
        owner = "paperless";
        group = "paperless";
        mode = "0400";
      };

      services.paperless = {
        enable = true;
        address = "127.0.0.1";
        port = 28981;

        passwordFile = config.sops.secrets.paperless_admin_password.path;

        settings = {
          PAPERLESS_ADMIN_USER = "yvnth";
          PAPERLESS_URL = "https://docs.yvnth.dev";
        };

        exporter = {
          enable = true;
          onCalendar = "*-*-* 05:30:00";
        };
      };
    };
}
