{ ... }:
{
  flake.nixosModules.homepage =
    { ... }:
    {
      services.homepage-dashboard.enable = true;
      services.homepage-dashboard.listenPort = 8082;
      services.homepage-dashboard.openFirewall = false;
      services.homepage-dashboard.allowedHosts = "home.yvnth.dev,localhost:8082,127.0.0.1:8082";

      services.homepage-dashboard.customCSS = import ./_dashboard.nix;

      services.homepage-dashboard.settings.title = "Echidna";
      services.homepage-dashboard.settings.description = "Personal Homelab";
      services.homepage-dashboard.settings.language = "en";
      services.homepage-dashboard.settings.theme = "dark";
      services.homepage-dashboard.settings.color = "slate";
      services.homepage-dashboard.settings.headerStyle = "clean";
      services.homepage-dashboard.settings.hideVersion = true;
      services.homepage-dashboard.settings.statusStyle = "dot";

      services.homepage-dashboard.services = [
        {
          Services = [
            {
              Forgejo.href = "https://git.yvnth.dev";
              Forgejo.description = "Git repositories";
              Forgejo.icon = "forgejo";
              Forgejo.ping = "https://git.yvnth.dev";
            }
            {
              Copyparty.href = "https://files.yvnth.dev";
              Copyparty.description = "File server";
              Copyparty.icon = "files";
              Copyparty.ping = "https://files.yvnth.dev";
            }
            {
              Grafana.href = "https://grafana.yvnth.dev";
              Grafana.description = "Monitoring and dashboards";
              Grafana.icon = "grafana";
              Grafana.ping = "https://grafana.yvnth.dev";
            }
            {
              Immich.href = "https://pics.yvnth.dev";
              Immich.description = "Photo & video backup";
              Immich.icon = "https://raw.githubusercontent.com/immich-app/immich/main/design/immich-logo.svg";
              Immich.ping = "https://pics.yvnth.dev";
            }
            {
              "Paperless-ngx".href = "https://docs.yvnth.dev";
              "Paperless-ngx".description = "Document management";
              "Paperless-ngx".icon = "paperless-ngx";
              "Paperless-ngx".ping = "https://docs.yvnth.dev";
            }
            {
              Vaultwarden.href = "https://vault.yvnth.dev";
              Vaultwarden.description = "Password manager";
              Vaultwarden.icon = "vaultwarden";
              Vaultwarden.ping = "https://vault.yvnth.dev";
            }
          ];
        }
      ];

      services.homepage-dashboard.widgets = [
        {
          resources.cpu = true;
          resources.memory = true;
          resources.disk = "/";
        }
        {
          datetime.text_size = "xl";
          datetime.format.timeStyle = "short";
          datetime.format.dateStyle = "long";
        }
      ];
    };
}
