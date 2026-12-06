{ ... }:
{
  flake.nixosModules.forgejo =
    { config, ... }:
    let
      forgejoConf = "${config.services.forgejo.customDir}/conf";
    in
    {
      sops.secrets.forgejo_secret_key = {
        sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
        key = "secret_key";
        path = "${forgejoConf}/secret_key";
        owner = "forgejo";
        group = "forgejo";
        mode = "0400";
        restartUnits = [ "forgejo.service" ];
      };

      sops.secrets.forgejo_internal_token = {
        sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
        key = "internal_token";
        path = "${forgejoConf}/internal_token";
        owner = "forgejo";
        group = "forgejo";
        mode = "0400";
        restartUnits = [ "forgejo.service" ];
      };

      sops.secrets.forgejo_oauth2_jwt_secret = {
        sopsFile = ../../../secrets/echidna/yvnth/forgejo.yaml;
        key = "oauth2_jwt_secret";
        path = "${forgejoConf}/oauth2_jwt_secret";
        owner = "forgejo";
        group = "forgejo";
        mode = "0400";
        restartUnits = [ "forgejo.service" ];
      };

      services.forgejo = {
        enable = true;

        database = {
          type = "postgres";
          host = "/run/postgresql";
          name = "forgejo";
          user = "forgejo";
        };

        settings = {
          server = {
            HTTP_ADDR = "127.0.0.1";
            HTTP_PORT = 3000;
            DOMAIN = "git.yvnth.dev";
            ROOT_URL = "https://git.yvnth.dev/";
          };

          service.DISABLE_REGISTRATION = true;

          repository.DEFAULT_BRANCH = "master";

          "repository.signing".SIGNING_KEY = "none";
        };
      };
    };
}
