{ ... }:
{
  flake.nixosModules.caddy =
    { ... }:

    {
      services.caddy = {
        enable = true;

        virtualHosts = {
          "grafana.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:3001
          '';

          "git.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:3000
          '';

          "vault.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:8222
          '';

          "docs.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:28981
          '';

          "home.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:8082
          '';

          "pics.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:2283
          '';

          "files.yvnth.dev".extraConfig = ''
            tls internal
            reverse_proxy 127.0.0.1:3923
          '';
        };
      };
    };
}
