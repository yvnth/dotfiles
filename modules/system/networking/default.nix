{ ... }:
{
  flake.nixosModules.networking =
    { ... }:
    {
      config = {
        networking = {
          firewall = {
            enable = true;
            allowedTCPPorts = [
              22
              53317
            ];
            allowedUDPPorts = [
              53317
              5353
            ];
          };
        };

        services = {
          avahi.enable = true;
          resolved.enable = true;

          openssh = {
            enable = true;
            settings = {
              PermitRootLogin = "no";
            };
          };
        };

        programs.ssh.extraConfig = ''
          Host echidna
            HostName 100.68.204.96
            User yvnth
        '';
      };
    };
}
