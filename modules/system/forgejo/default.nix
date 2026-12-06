{ ... }:
{
  flake.nixosModules.forgejo =
    { config, ... }:
    let
      forgejoConf = "${config.services.forgejo.customDir}/conf";
    in
    {
      sops.secrets.forgejo_secret_key.sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
      sops.secrets.forgejo_secret_key.key = "secret_key";
      sops.secrets.forgejo_secret_key.path = "${forgejoConf}/secret_key";
      sops.secrets.forgejo_secret_key.owner = "forgejo";
      sops.secrets.forgejo_secret_key.group = "forgejo";
      sops.secrets.forgejo_secret_key.mode = "0400";
      sops.secrets.forgejo_secret_key.restartUnits = [ "forgejo.service" ];

      sops.secrets.forgejo_internal_token.sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
      sops.secrets.forgejo_internal_token.key = "internal_token";
      sops.secrets.forgejo_internal_token.path = "${forgejoConf}/internal_token";
      sops.secrets.forgejo_internal_token.owner = "forgejo";
      sops.secrets.forgejo_internal_token.group = "forgejo";
      sops.secrets.forgejo_internal_token.mode = "0400";
      sops.secrets.forgejo_internal_token.restartUnits = [ "forgejo.service" ];

      sops.secrets.forgejo_oauth2_jwt_secret.sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
      sops.secrets.forgejo_oauth2_jwt_secret.key = "oauth2_jwt_secret";
      sops.secrets.forgejo_oauth2_jwt_secret.path = "${forgejoConf}/oauth2_jwt_secret";
      sops.secrets.forgejo_oauth2_jwt_secret.owner = "forgejo";
      sops.secrets.forgejo_oauth2_jwt_secret.group = "forgejo";
      sops.secrets.forgejo_oauth2_jwt_secret.mode = "0400";
      sops.secrets.forgejo_oauth2_jwt_secret.restartUnits = [ "forgejo.service" ];

      services.forgejo.enable = true;

      services.forgejo.database.type = "postgres";
      services.forgejo.database.host = "/run/postgresql";
      services.forgejo.database.name = "forgejo";
      services.forgejo.database.user = "forgejo";

      services.forgejo.settings.server.HTTP_ADDR = "127.0.0.1";
      services.forgejo.settings.server.HTTP_PORT = 3000;
      services.forgejo.settings.server.DOMAIN = "git.yvnth.dev";
      services.forgejo.settings.server.ROOT_URL = "https://git.yvnth.dev/";

      services.forgejo.settings.service.DISABLE_REGISTRATION = true;

      services.forgejo.settings.repository.DEFAULT_BRANCH = "master";

      services.forgejo.settings."repository.signing".SIGNING_KEY = "none";
    };
}
