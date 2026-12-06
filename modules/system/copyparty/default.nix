{ inputs, ... }:
{
  flake.nixosModules.copyparty =
    { config, ... }:
    {
      imports = [ "${inputs.copyparty}/contrib/nixos/modules/copyparty.nix" ];

      sops.secrets.copyparty_password = {
        sopsFile = ../../../secrets/echidna/yvnth/copyparty.yaml;
        key = "password";
        owner = config.services.copyparty.user;
        group = config.services.copyparty.group;
        mode = "0400";
        restartUnits = [ "copyparty.service" ];
      };

      services.copyparty = {
        enable = true;

        settings = {
          i = "127.0.0.1";
          p = 3923;
          no-reload = true;
          hist = "/var/cache/copyparty";
          rproxy = 1;
          usernames = true;
          e2dsa = true;
          no-robots = true;
        };

        accounts.yvnth.passwordFile = config.sops.secrets.copyparty_password.path;

        volumes."/" = {
          path = "/srv/copyparty";
          access.rwmda = "yvnth";
        };
      };

      systemd.services.copyparty = {
        after = [ "sops-install-secrets.service" ];
        wants = [ "sops-install-secrets.service" ];
      };
    };
}
