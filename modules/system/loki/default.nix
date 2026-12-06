{ ... }:
{
  flake.nixosModules.loki =
    { ... }:
    {
      services.loki.enable = true;

      services.loki.configuration.auth_enabled = false;

      services.loki.configuration.server.http_listen_address = "127.0.0.1";
      services.loki.configuration.server.http_listen_port = 3100;

      services.loki.configuration.common.path_prefix = "/var/lib/loki";

      services.loki.configuration.common.storage.filesystem.chunks_directory = "/var/lib/loki/chunks";
      services.loki.configuration.common.storage.filesystem.rules_directory = "/var/lib/loki/rules";

      services.loki.configuration.common.replication_factor = 1;
      services.loki.configuration.common.ring.kvstore.store = "inmemory";

      services.loki.configuration.schema_config.configs = [
        {
          from = "2024-04-01";
          store = "tsdb";
          object_store = "filesystem";
          schema = "v13";

          index.prefix = "index_";
          index.period = "24h";
        }
      ];

      services.loki.configuration.compactor.working_directory = "/var/lib/loki/compactor";
      services.loki.configuration.compactor.compaction_interval = "10m";
      services.loki.configuration.compactor.retention_enabled = true;
      services.loki.configuration.compactor.delete_request_store = "filesystem";

      services.loki.configuration.limits_config.retention_period = "336h";

      services.loki.configuration.analytics.reporting_enabled = false;
    };
}
