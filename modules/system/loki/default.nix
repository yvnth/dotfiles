{ ... }:
{
  flake.nixosModules.loki =
    { ... }:

    {
      services.loki = {
        enable = true;

        configuration = {
          auth_enabled = false;

          server = {
            http_listen_address = "127.0.0.1";
            http_listen_port = 3100;
          };

          common = {
            path_prefix = "/var/lib/loki";

            storage.filesystem = {
              chunks_directory = "/var/lib/loki/chunks";
              rules_directory = "/var/lib/loki/rules";
            };

            replication_factor = 1;
            ring.kvstore.store = "inmemory";
          };

          schema_config.configs = [
            {
              from = "2024-04-01";
              store = "tsdb";
              object_store = "filesystem";
              schema = "v13";

              index = {
                prefix = "index_";
                period = "24h";
              };
            }
          ];

          compactor = {
            working_directory = "/var/lib/loki/compactor";
            compaction_interval = "10m";
            retention_enabled = true;
            delete_request_store = "filesystem";
          };

          limits_config.retention_period = "336h";

          analytics.reporting_enabled = false;
        };
      };
    };
}
