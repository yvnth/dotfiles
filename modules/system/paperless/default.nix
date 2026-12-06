{ ... }:
{
  flake.nixosModules.paperless =
    { config, ... }:
    {
      sops.secrets.paperless_admin_password.sopsFile = ../../../secrets/echidna/yvnth/paperless.yaml;
      sops.secrets.paperless_admin_password.key = "paperless_admin_password";
      sops.secrets.paperless_admin_password.owner = "paperless";
      sops.secrets.paperless_admin_password.group = "paperless";
      sops.secrets.paperless_admin_password.mode = "0400";

      services.paperless.enable = true;
      services.paperless.address = "127.0.0.1";
      services.paperless.port = 28981;
      services.paperless.passwordFile = config.sops.secrets.paperless_admin_password.path;
      services.paperless.settings.PAPERLESS_ADMIN_USER = "yvnth";
      services.paperless.settings.PAPERLESS_URL = "https://docs.yvnth.dev";
      services.paperless.exporter.enable = true;
      services.paperless.exporter.onCalendar = "*-*-* 05:30:00";
    };
}
