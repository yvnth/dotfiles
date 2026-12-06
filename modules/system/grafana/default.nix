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
      dashboardSources."hardware-linux" = import ./_dashboards/hardware-linux.nix;
      dashboardSources."homelab-logs" = import ./_dashboards/homelab-logs.nix;
      dashboardSources."network-overview" = import ./_dashboards/network-overview.nix;
      dashboardSources."postgresql" = import ./_dashboards/postgresql.nix;
      dashboardSources."service-availability" = import ./_dashboards/service-availability.nix;
      dashboardSources."system-overview" = import ./_dashboards/system-overview.nix;
      dashboardSources."systemd-services" = import ./_dashboards/systemd-services.nix;
      dashboardSources."zfs" = import ./_dashboards/zfs.nix;

      renderedDashboards = lib.mapAttrs' (
        name: value:
        lib.nameValuePair "${name}.json" (pkgs.writeText "${name}.json" (builtins.toJSON value))
      ) dashboardSources;

      dashboards = pkgs.linkFarm "grafana-dashboards" renderedDashboards;
    in
    {
      sops.secrets.grafana_secret_key.sopsFile = ../../../secrets/echidna/yvnth/grafana.yaml;
      sops.secrets.grafana_secret_key.key = "grafana_secret_key";
      sops.secrets.grafana_secret_key.owner = "grafana";
      sops.secrets.grafana_secret_key.group = "grafana";
      sops.secrets.grafana_secret_key.mode = "0400";

      sops.secrets.grafana_admin_password.sopsFile = ../../../secrets/echidna/yvnth/grafana.yaml;
      sops.secrets.grafana_admin_password.key = "grafana_admin_password";
      sops.secrets.grafana_admin_password.owner = "grafana";
      sops.secrets.grafana_admin_password.group = "grafana";
      sops.secrets.grafana_admin_password.mode = "0400";

      services.grafana.enable = true;

      services.grafana.settings.server.http_addr = "127.0.0.1";
      services.grafana.settings.server.http_port = 3001;

      services.grafana.settings.security.secret_key =
        "$__file{${config.sops.secrets.grafana_secret_key.path}}";
      services.grafana.settings.security.admin_user = "yvnth";
      services.grafana.settings.security.admin_password =
        "$__file{${config.sops.secrets.grafana_admin_password.path}}";

      services.grafana.settings.users.default_theme = "dark";
      services.grafana.settings.users.default_timezone = "Asia/Tokyo";
      services.grafana.settings.users.default_language = "en-US";

      services.grafana.settings.dashboards.default_home_dashboard_path =
        "${dashboards}/system-overview.json";

      services.grafana.provision.enable = true;

      services.grafana.provision.datasources.settings.datasources = [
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

      services.grafana.provision.dashboards.settings.apiVersion = 1;

      services.grafana.provision.dashboards.settings.providers = [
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
}
