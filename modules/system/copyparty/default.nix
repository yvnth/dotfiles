{ inputs, ... }:
{
  flake.nixosModules.copyparty =
    { config, ... }:
    {
      imports = [ "${inputs.copyparty}/contrib/nixos/modules/copyparty.nix" ];

      sops.secrets.copyparty_password.sopsFile = ../../../secrets/echidna/yvnth/copyparty.yaml;
      sops.secrets.copyparty_password.key = "password";
      sops.secrets.copyparty_password.owner = config.services.copyparty.user;
      sops.secrets.copyparty_password.group = config.services.copyparty.group;
      sops.secrets.copyparty_password.mode = "0400";
      sops.secrets.copyparty_password.restartUnits = [ "copyparty.service" ];

      services.copyparty.enable = true;

      services.copyparty.settings.i = "127.0.0.1";
      services.copyparty.settings.p = 3923;
      services.copyparty.settings.no-reload = true;
      services.copyparty.settings.hist = "/var/cache/copyparty";
      services.copyparty.settings.rproxy = 1;
      services.copyparty.settings.usernames = true;
      services.copyparty.settings.e2dsa = true;
      services.copyparty.settings.no-robots = true;

      services.copyparty.accounts.yvnth.passwordFile = config.sops.secrets.copyparty_password.path;

      services.copyparty.volumes."/".path = "/srv/copyparty";
      services.copyparty.volumes."/".access.rwmda = "yvnth";

      systemd.services.copyparty.after = [ "sops-install-secrets.service" ];
      systemd.services.copyparty.wants = [ "sops-install-secrets.service" ];
    };
}
