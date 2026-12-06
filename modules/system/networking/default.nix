{ ... }:
{
  flake.nixosModules.networking =
    { ... }:
    {
      config.networking.firewall.enable = true;
      config.networking.firewall.allowedTCPPorts = [
        22
        53317
      ];
      config.networking.firewall.allowedUDPPorts = [
        53317
        5353
      ];

      config.services.avahi.enable = true;
      config.services.resolved.enable = true;

      config.services.openssh.enable = true;
      config.services.openssh.settings.PermitRootLogin = "no";

      config.programs.ssh.extraConfig = ''
        Host echidna
          HostName 100.68.204.96
          User yvnth
      '';
    };
}
