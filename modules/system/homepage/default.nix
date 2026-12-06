{ ... }:
{
  flake.nixosModules.homepage =
    { ... }:

    {
      services.homepage-dashboard = {
        enable = true;
        listenPort = 8082;
        openFirewall = false;
        allowedHosts = "home.yvnth.dev,localhost:8082,127.0.0.1:8082";

        customCSS = import ./_dashboard.nix;

        settings = {
          title = "Echidna";
          description = "Personal Homelab";
          language = "en";
          theme = "dark";
          color = "slate";
          headerStyle = "clean";
          hideVersion = true;
          statusStyle = "dot";
        };

        services = [
          {
            Services = [
              {
                Forgejo = {
                  href = "https://git.yvnth.dev";
                  description = "Git repositories";
                  icon = "forgejo";
                  ping = "https://git.yvnth.dev";
                };
              }
              {
                Copyparty = {
                  href = "https://files.yvnth.dev";
                  description = "File server";
                  icon = "files";
                  ping = "https://files.yvnth.dev";
                };
              }
              {
                Grafana = {
                  href = "https://grafana.yvnth.dev";
                  description = "Monitoring and dashboards";
                  icon = "grafana";
                  ping = "https://grafana.yvnth.dev";
                };
              }
              {
                Immich = {
                  href = "https://pics.yvnth.dev";
                  description = "Photo & video backup";
                  icon = "https://raw.githubusercontent.com/immich-app/immich/main/design/immich-logo.svg";
                  ping = "https://pics.yvnth.dev";
                };
              }
              {
                "Paperless-ngx" = {
                  href = "https://docs.yvnth.dev";
                  description = "Document management";
                  icon = "paperless-ngx";
                  ping = "https://docs.yvnth.dev";
                };
              }
              {
                Vaultwarden = {
                  href = "https://vault.yvnth.dev";
                  description = "Password manager";
                  icon = "vaultwarden";
                  ping = "https://vault.yvnth.dev";
                };
              }
            ];
          }
        ];

        widgets = [
          {
            resources = {
              cpu = true;
              memory = true;
              disk = "/";
            };
          }
          {
            datetime = {
              text_size = "xl";
              format = {
                timeStyle = "short";
                dateStyle = "long";
              };
            };
          }
        ];
      };
    };
}
