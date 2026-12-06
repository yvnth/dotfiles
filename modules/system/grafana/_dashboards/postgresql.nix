{
  annotations.list = [
    {
      builtIn = 1;
      datasource.type = "grafana";
      datasource.uid = "-- Grafana --";
      enable = true;
      hide = true;
      iconColor = "#f4b8e4";
      name = "Annotations & Alerts";
      type = "dashboard";
    }
  ];
  graphTooltip = 1;
  id = null;
  links = [ ];
  panels = [
    {
      fieldConfig.defaults.mappings = [
        {
          options."0".color = "#e78284";
          options."0".text = "OFFLINE";
          options."1".color = "#a6d189";
          options."1".text = "ONLINE";
          type = "value";
        }
      ];
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#e78284";
          value = 0;
        }
        {
          color = "#a6d189";
          value = 1;
        }
      ];
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 0;
      gridPos.y = 0;
      id = 1;
      options.colorMode = "background";
      options.graphMode = "none";
      options.justifyMode = "center";
      options.orientation = "auto";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "pg_up";
          refId = "A";
        }
      ];
      title = "DATABASE STATUS";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 6;
      gridPos.y = 0;
      id = 2;
      options.colorMode = "value";
      options.graphMode = "area";
      options.justifyMode = "center";
      options.orientation = "auto";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "sum(pg_stat_database_numbackends{datname!~\"template[01]\"})";
          refId = "A";
        }
      ];
      title = "ACTIVE CONNECTIONS";
      type = "stat";
    }
    {
      description = "Percentage of configured PostgreSQL connections currently in use.";
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = 0;
        }
        {
          color = "#e5c890";
          value = 70;
        }
        {
          color = "#e78284";
          value = 90;
        }
      ];
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 0;
      id = 3;
      options.orientation = "auto";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.showThresholdLabels = false;
      options.showThresholdMarkers = true;
      options.sizing = "auto";
      targets = [
        {
          expr = "100 * sum(pg_stat_database_numbackends{datname!~\"template[01]\"}) / scalar(max(pg_settings_max_connections))";
          refId = "A";
        }
      ];
      title = "CONNECTION CAPACITY";
      type = "gauge";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 18;
      gridPos.y = 0;
      id = 4;
      options.colorMode = "value";
      options.graphMode = "area";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "pg_wal_size_bytes";
          refId = "A";
        }
      ];
      title = "WAL SIZE";
      type = "stat";
    }
    {
      description = "Database sizes excluding template0 and template1.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.hideFrom.legend = true;
      fieldConfig.defaults.custom.hideFrom.tooltip = false;
      fieldConfig.defaults.custom.hideFrom.viz = false;
      fieldConfig.defaults.decimals = 2;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 7;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 4;
      id = 5;
      options.displayMode = "gradient";
      options.minVizHeight = 12;
      options.minVizWidth = 8;
      options.namePlacement = "left";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.showUnfilled = true;
      options.sizing = "auto";
      options.valueMode = "value";
      targets = [
        {
          expr = "pg_database_size_bytes{datname!~\"template[01]\"}";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DATABASE STORAGE";
      type = "bargauge";
    }
    {
      description = "Active and idle connections per database.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.custom.spanNulls = false;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = ".*active";
          properties = [
            {
              id = "color";
              value.fixedColor = "#f4b8e4";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byRegexp";
          matcher.options = ".*idle";
          properties = [
            {
              id = "color";
              value.fixedColor = "#8caaee";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 11;
      id = 6;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "sum by (datname) (pg_stat_activity_count{datname!~\"template[01]\",state=\"active\"})";
          legendFormat = "{{datname}} active";
          refId = "A";
        }
        {
          expr = "sum by (datname) (pg_stat_activity_count{datname!~\"template[01]\",state=\"idle\"})";
          legendFormat = "{{datname}} idle";
          refId = "B";
        }
      ];
      title = "CONNECTION ACTIVITY";
      type = "timeseries";
    }
    {
      description = "Committed and rolled-back transactions combined.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "ops";
      fieldConfig.overrides = [ ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 11;
      id = 7;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "sum by (datname) (rate(pg_stat_database_xact_commit{datname!~\"template[01]\"}[5m]) + rate(pg_stat_database_xact_rollback{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "TRANSACTIONS PER SECOND";
      type = "timeseries";
    }
    {
      description = "Percentage of block reads served from PostgreSQL shared buffers.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#e78284";
          value = 0;
        }
        {
          color = "#e5c890";
          value = 80;
        }
        {
          color = "#a6d189";
          value = 95;
        }
      ];
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 20;
      id = 8;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "100 * sum by (datname) (rate(pg_stat_database_blks_hit{datname!~\"template[01]\"}[5m])) / clamp_min(sum by (datname) (rate(pg_stat_database_blks_hit{datname!~\"template[01]\"}[5m]) + rate(pg_stat_database_blks_read{datname!~\"template[01]\"}[5m])), 0.001)";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "BUFFER CACHE HIT RATIO";
      type = "timeseries";
    }
    {
      description = "Deadlocks per second. Ideally remains at zero.";
      fieldConfig.defaults.color.fixedColor = "#e78284";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "ops";
      fieldConfig.overrides = [ ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 20;
      id = 9;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "sum by (datname) (rate(pg_stat_database_deadlocks{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DEADLOCK RATE";
      type = "timeseries";
    }
    {
      description = "Total current locks grouped by database.";
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 29;
      id = 10;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "sum by (datname) (pg_locks_count{datname!~\"template[01]\"})";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DATABASE LOCKS";
      type = "timeseries";
    }
    {
      description = "Whether the PostgreSQL exporter is collecting metrics successfully.";
      fieldConfig.defaults.mappings = [
        {
          options."0".color = "#a6d189";
          options."0".text = "HEALTHY";
          options."1".color = "#e78284";
          options."1".text = "SCRAPE ERROR";
          type = "value";
        }
      ];
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = 0;
        }
        {
          color = "#e78284";
          value = 1;
        }
      ];
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 29;
      id = 11;
      options.colorMode = "background";
      options.graphMode = "none";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "pg_exporter_last_scrape_error";
          refId = "A";
        }
      ];
      title = "EXPORTER HEALTH";
      type = "stat";
    }
    {
      description = "Age of the oldest transaction reported by the PostgreSQL exporter.";
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = 0;
        }
        {
          color = "#e5c890";
          value = 60;
        }
        {
          color = "#e78284";
          value = 300;
        }
      ];
      fieldConfig.defaults.unit = "s";
      fieldConfig.overrides = [ ];
      gridPos.h = 4;
      gridPos.w = 6;
      gridPos.x = 18;
      gridPos.y = 29;
      id = 13;
      options.colorMode = "value";
      options.graphMode = "area";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.fields = "";
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "max(pg_stat_activity_max_tx_duration)";
          refId = "A";
        }
      ];
      title = "LONG-RUNNING TRANSACTION";
      type = "stat";
    }
    {
      description = "Rate of temporary data written by each database. Sustained high values may indicate queries spilling to disk.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 18;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.custom.spanNulls = false;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "Bps";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 33;
      id = 14;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "sum by (datname) (rate(pg_stat_database_temp_bytes{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "TEMPORARY DATA WRITTEN";
      type = "timeseries";
    }
    {
      description = "Transaction commits and rollbacks per second by database.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "ops";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = ".*commits";
          properties = [
            {
              id = "color";
              value.fixedColor = "#a6d189";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byRegexp";
          matcher.options = ".*rollbacks";
          properties = [
            {
              id = "color";
              value.fixedColor = "#e78284";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 9;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 38;
      id = 12;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "sum by (datname) (rate(pg_stat_database_xact_commit{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}} commits";
          refId = "A";
        }
        {
          expr = "sum by (datname) (rate(pg_stat_database_xact_rollback{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}} rollbacks";
          refId = "B";
        }
      ];
      title = "COMMITS & ROLLBACKS";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 41;
  style = "dark";
  tags = [
    "database"
  ];
  time.from = "now-6h";
  time.to = "now";
  timezone = "browser";
  title = "PostgreSQL Overview";
  uid = "postgresql-overview";
  version = 8;
}
