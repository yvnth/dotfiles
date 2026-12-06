{ ... }:
{
  flake.nixosModules.grafana =
    {
      config,
      pkgs,
      lib,
      ...
    }:
    let
      dashboardSources = {
        "hardware-linux" = import ./_dashboards/hardware-linux.nix;
        "homelab-logs" = import ./_dashboards/homelab-logs.nix;
        "network-overview" = import ./_dashboards/network-overview.nix;
        "postgresql" = import ./_dashboards/postgresql.nix;
        "service-availability" = import ./_dashboards/service-availability.nix;
        "system-overview" = import ./_dashboards/system-overview.nix;
        "systemd-services" = import ./_dashboards/systemd-services.nix;
        "zfs" = import ./_dashboards/zfs.nix;
      };

      renderedDashboards = lib.mapAttrs' (
        name: value:
        lib.nameValuePair "${name}.json" (pkgs.writeText "${name}.json" (builtins.toJSON value))
      ) dashboardSources;

      dashboards = pkgs.linkFarm "grafana-dashboards" renderedDashboards;
    in
    {
      sops.secrets.grafana_secret_key = {
        sopsFile = ../../../secrets/echidna/yvnth/grafana.yaml;
        key = "grafana_secret_key";
        owner = "grafana";
        group = "grafana";
        mode = "0400";
      };

      sops.secrets.grafana_admin_password = {
        sopsFile = ../../../secrets/echidna/yvnth/grafana.yaml;
        key = "grafana_admin_password";
        owner = "grafana";
        group = "grafana";
        mode = "0400";
      };

      services.grafana = {
        enable = true;

        settings = {
          server = {
            http_addr = "127.0.0.1";
            http_port = 3001;
          };

          security = {
            secret_key = "$__file{${config.sops.secrets.grafana_secret_key.path}}";
            admin_user = "yvnth";
            admin_password = "$__file{${config.sops.secrets.grafana_admin_password.path}}";
          };

          users = {
            default_theme = "dark";
            default_timezone = "Asia/Tokyo";
            default_language = "en-US";
          };

          dashboards.default_home_dashboard_path = "${dashboards}/system-overview.json";
        };

        provision = {
          enable = true;

          datasources.settings.datasources = [
            {
              name = "Prometheus";
              type = "prometheus";
              access = "proxy";
              url = "http://127.0.0.1:9090";
              isDefault = true;
            }
            {
              name = "Loki";
              type = "loki";
              access = "proxy";
              url = "http://127.0.0.1:3100";
              isDefault = false;
            }
          ];

          dashboards.settings = {
            apiVersion = 1;

            providers = [
              {
                name = "Homelab";
                orgId = 1;
                folder = "Homelab";
                type = "file";
                disableDeletion = true;
                editable = false;
                options.path = dashboards;
              }
            ];
          };
        };
      };
    };
}
