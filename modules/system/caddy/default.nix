{ ... }:
{
  flake.nixosModules.caddy =
    { ... }:
    {
      services.caddy.enable = true;

      services.caddy.virtualHosts."grafana.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:3001
      '';

      services.caddy.virtualHosts."git.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:3000
      '';

      services.caddy.virtualHosts."vault.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:8222
      '';

      services.caddy.virtualHosts."docs.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:28981
      '';

      services.caddy.virtualHosts."home.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:8082
      '';

      services.caddy.virtualHosts."pics.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:2283
      '';

      services.caddy.virtualHosts."files.yvnth.dev".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:3923
      '';
    };
}
