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
          options."0".color = "#a6d189";
          options."0".text = "ONLINE";
          options."1".color = "#e78284";
          options."1".text = "DEGRADED";
          options."2".color = "#e78284";
          options."2".text = "FAULTED";
          options."3".color = "#e78284";
          options."3".text = "OFFLINE";
          options."4".color = "#e78284";
          options."4".text = "UNAVAIL";
          options."5".color = "#e78284";
          options."5".text = "REMOVED";
          options."6".color = "#e78284";
          options."6".text = "SUSPENDED";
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
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 0;
      gridPos.y = 0;
      id = 1;
      options.colorMode = "background";
      options.graphMode = "none";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "zfs_pool_health{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL HEALTH";
      type = "stat";
    }
    {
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
          value = 75;
        }
        {
          color = "#e78284";
          value = 90;
        }
      ];
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 6;
      gridPos.y = 0;
      id = 2;
      options.colorMode = "value";
      options.graphMode = "area";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      targets = [
        {
          expr = "100 * zfs_pool_allocated_bytes{pool=\"zroot\"} / zfs_pool_size_bytes{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL CAPACITY";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.max = 506800000000;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#e78284";
          value = 0;
        }
        {
          color = "#e5c890";
          value = 53687091200;
        }
        {
          color = "#a6d189";
          value = 107374182400;
        }
      ];
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 0;
      id = 3;
      options.orientation = "auto";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showThresholdLabels = false;
      options.showThresholdMarkers = true;
      targets = [
        {
          expr = "zfs_pool_free_bytes{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL FREE SPACE";
      type = "gauge";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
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
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 18;
      gridPos.y = 0;
      id = 4;
      options.colorMode = "value";
      options.graphMode = "area";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      targets = [
        {
          expr = "100 * zfs_pool_fragmentation_ratio{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL FRAGMENTATION";
      type = "stat";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [
        {
          matcher.id = "byName";
          matcher.options = "Allocated";
          properties = [
            {
              id = "color";
              value.fixedColor = "#f4b8e4";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byName";
          matcher.options = "Free";
          properties = [
            {
              id = "color";
              value.fixedColor = "#8caaee";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "zfs_pool_allocated_bytes{pool=\"zroot\"}";
          legendFormat = "Allocated";
          refId = "A";
        }
        {
          expr = "zfs_pool_free_bytes{pool=\"zroot\"}";
          legendFormat = "Free";
          refId = "B";
        }
      ];
      title = "POOL ALLOCATED VS FREE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 5;
      id = 6;
      options.displayMode = "gradient";
      options.namePlacement = "left";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showUnfilled = true;
      options.valueMode = "value";
      targets = [
        {
          expr = "zfs_dataset_used_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          format = "time_series";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET USED SPACE";
      type = "bargauge";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.decimals = 2;
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 13;
      id = 7;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "zfs_dataset_available_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET AVAILABLE SPACE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.mappings = [
        {
          options."0".color = "#a6d189";
          options."0".text = "READ-WRITE";
          options."1".color = "#e78284";
          options."1".text = "READ-ONLY";
          type = "value";
        }
      ];
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 13;
      id = 8;
      options.colorMode = "background";
      options.graphMode = "none";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      targets = [
        {
          expr = "zfs_pool_readonly{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL READ-ONLY STATUS";
      type = "stat";
    }
    {
      fieldConfig.defaults.mappings = [
        {
          options."0".color = "#e78284";
          options."0".text = "FAILED";
          options."1".color = "#a6d189";
          options."1".text = "SUCCESS";
          type = "value";
        }
      ];
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 6;
      gridPos.x = 18;
      gridPos.y = 13;
      id = 9;
      options.colorMode = "value";
      options.graphMode = "none";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value_and_name";
      targets = [
        {
          expr = "zfs_scrape_collector_success";
          instant = true;
          legendFormat = "{{collector}}";
          refId = "A";
        }
      ];
      title = "EXPORTER COLLECTOR HEALTH";
      type = "stat";
    }
    {
      description = "A ratio of 1.0x means no space is currently being saved by deduplication.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 2;
      fieldConfig.defaults.unit = "suffix:x";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 6;
      gridPos.x = 0;
      gridPos.y = 21;
      id = 10;
      options.colorMode = "value";
      options.graphMode = "area";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      targets = [
        {
          expr = "zfs_pool_deduplication_ratio{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "DEDUPLICATION RATIO";
      type = "stat";
    }
    {
      description = "Bytes written to each dataset since its most recent snapshot. This is not disk throughput.";
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 9;
      gridPos.x = 6;
      gridPos.y = 21;
      id = 11;
      options.displayMode = "gradient";
      options.namePlacement = "left";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showUnfilled = true;
      options.valueMode = "value";
      targets = [
        {
          expr = "zfs_dataset_written_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET WRITTEN BYTES";
      type = "bargauge";
    }
    {
      description = "Time taken by each ZFS exporter collector to gather metrics.";
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 4;
      fieldConfig.defaults.unit = "s";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 9;
      gridPos.x = 15;
      gridPos.y = 21;
      id = 12;
      options.displayMode = "gradient";
      options.namePlacement = "left";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showUnfilled = true;
      options.valueMode = "value";
      targets = [
        {
          expr = "zfs_scrape_collector_duration_seconds";
          instant = true;
          legendFormat = "{{collector}}";
          refId = "A";
        }
      ];
      title = "EXPORTER COLLECTION DURATION";
      type = "bargauge";
    }
    {
      description = "Logical used space compared with referenced space for each encrypted dataset.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.decimals = 2;
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = ".*logical";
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
          matcher.options = ".*referenced";
          properties = [
            {
              id = "color";
              value.fixedColor = "#8caaee";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 8;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 29;
      id = 13;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "zfs_dataset_logical_used_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}} logical";
          refId = "A";
        }
        {
          expr = "zfs_dataset_referenced_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}} referenced";
          refId = "B";
        }
      ];
      title = "LOGICAL VS REFERENCED DATASET USAGE";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "storage"
  ];
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "ZFS Overview";
  uid = "zfs-overview";
  version = 5;
}
