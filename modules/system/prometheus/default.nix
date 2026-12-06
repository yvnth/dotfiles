{ ... }:
{
  flake.nixosModules.prometheus =
    { ... }:
    {
      services.prometheus.enable = true;
      services.prometheus.listenAddress = "127.0.0.1";
      services.prometheus.port = 9090;
      services.prometheus.retentionTime = "30d";
      services.prometheus.globalConfig.scrape_interval = "15s";

      services.prometheus.rules = [
        ''
          groups:
            - name: homelab-alerts
              rules:
                - alert: ZFSPoolUsageHigh
                  expr: |
                    100 * zfs_pool_allocated_bytes{pool="zroot"}
                    / zfs_pool_size_bytes{pool="zroot"} > 80
                  for: 5m
                  labels:
                    severity: warning
                  annotations:
                    summary: "ZFS pool usage is above 80%"
                    description: "The zroot pool is more than 80% full."

                - alert: HighCPUUsage
                  expr: |
                    100 * (1 - avg by (instance) (
                      rate(node_cpu_seconds_total{mode="idle"}[5m])
                    )) > 90
                  for: 5m
                  labels:
                    severity: warning
                  annotations:
                    summary: "CPU usage is above 90%"
                    description: "CPU usage has remained above 90% for 5 minutes."

                - alert: HighMemoryUsage
                  expr: |
                    100 * (1 - node_memory_MemAvailable_bytes
                    / node_memory_MemTotal_bytes) > 90
                  for: 5m
                  labels:
                    severity: warning
                  annotations:
                    summary: "Memory usage is above 90%"
                    description: "Memory usage has remained above 90% for 5 minutes."

                - alert: ServiceDown
                  expr: probe_success == 0
                  for: 2m
                  labels:
                    severity: critical
                  annotations:
                    summary: "A homelab service is DOWN"
                    description: "{{ $labels.instance }} has failed its health probe for 2 minutes."
        ''
      ];

      services.prometheus.scrapeConfigs = [
        {
          job_name = "prometheus";
          static_configs = [ { targets = [ "127.0.0.1:9090" ]; } ];
        }
        {
          job_name = "node";
          static_configs = [ { targets = [ "127.0.0.1:9100" ]; } ];
        }
        {
          job_name = "blackbox";
          metrics_path = "/probe";
          params.module = [ "http_2xx" ];
          static_configs = [
            {
              targets = [
                "https://git.yvnth.dev"
                "https://vault.yvnth.dev"
                "https://docs.yvnth.dev"
                "https://grafana.yvnth.dev"
                "https://home.yvnth.dev"
                "https://pics.yvnth.dev"
                "https://files.yvnth.dev"
              ];
            }
          ];
          relabel_configs = [
            {
              source_labels = [ "__address__" ];
              target_label = "__param_target";
            }
            {
              source_labels = [ "__param_target" ];
              target_label = "instance";
            }
            {
              target_label = "__address__";
              replacement = "127.0.0.1:9115";
            }
          ];
        }
        {
          job_name = "postgres";
          static_configs = [ { targets = [ "127.0.0.1:9187" ]; } ];
        }
        {
          job_name = "zfs";
          static_configs = [ { targets = [ "127.0.0.1:9134" ]; } ];
        }
      ];

      services.prometheus.exporters.node.enable = true;
      services.prometheus.exporters.node.listenAddress = "127.0.0.1";
      services.prometheus.exporters.node.enabledCollectors = [ "systemd" ];

      services.prometheus.exporters.blackbox.enable = true;
      services.prometheus.exporters.blackbox.listenAddress = "127.0.0.1";
      services.prometheus.exporters.blackbox.configFile = (
        builtins.toFile "blackbox.yml" ''
          modules:
            http_2xx:
              prober: http
              timeout: 5s
              http:
                method: GET
        ''
      );

      services.prometheus.exporters.postgres.enable = true;
      services.prometheus.exporters.postgres.listenAddress = "127.0.0.1";
      services.prometheus.exporters.postgres.runAsLocalSuperUser = true;

      services.prometheus.exporters.zfs.enable = true;
      services.prometheus.exporters.zfs.listenAddress = "127.0.0.1";
      services.prometheus.exporters.zfs.pools = [ "zroot" ];
    };
}
