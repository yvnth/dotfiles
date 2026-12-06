{ ... }:
{
  flake.nixosModules.alloy =
    { ... }:

    {
      services.alloy = {
        enable = true;

        extraFlags = [
          "--server.http.listen-addr=127.0.0.1:12345"
          "--disable-reporting"
        ];
      };

      environment.etc."alloy/config.alloy".text = ''
        loki.write "local" {
          endpoint {
            url = "http://127.0.0.1:3100/loki/api/v1/push"
          }
        }

        loki.source.journal "local" {
          forward_to = [loki.write.local.receiver]

          labels = {
            job = "systemd-journal",
            host = "echidna",
          }
        }
      '';
    };
}
