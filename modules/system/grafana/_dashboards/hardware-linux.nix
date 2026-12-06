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
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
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
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 0;
      gridPos.y = 0;
      id = 1;
      options.colorMode = "value";
      options.graphMode = "area";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "100 * (1 - avg(rate(node_cpu_seconds_total{mode=\"idle\"}[5m])))";
          instant = true;
          refId = "A";
        }
      ];
      title = "CPU USAGE";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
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
          value = 80;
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
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)";
          instant = true;
          refId = "A";
        }
      ];
      title = "MEMORY USAGE";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 2;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 0;
      id = 3;
      options.colorMode = "value";
      options.graphMode = "area";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "node_load1";
          instant = true;
          refId = "A";
        }
      ];
      title = "LOAD AVERAGE (1 MIN)";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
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
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "100 * (1 - node_memory_SwapFree_bytes / clamp_min(node_memory_SwapTotal_bytes, 1))";
          instant = true;
          refId = "A";
        }
      ];
      title = "SWAP USAGE";
      type = "stat";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "100 * (1 - rate(node_cpu_seconds_total{mode=\"idle\"}[5m]))";
          legendFormat = "CPU {{cpu}}";
          refId = "A";
        }
      ];
      title = "CPU USAGE PER CORE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 5;
      id = 6;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "node_load1";
          legendFormat = "1 minute";
          refId = "A";
        }
        {
          expr = "node_load5";
          legendFormat = "5 minutes";
          refId = "B";
        }
        {
          expr = "node_load15";
          legendFormat = "15 minutes";
          refId = "C";
        }
      ];
      title = "LOAD AVERAGE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [
        {
          matcher.id = "byName";
          matcher.options = "Memory used";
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
          matcher.options = "Memory available";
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
      gridPos.y = 13;
      id = 7;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)";
          legendFormat = "Memory used";
          refId = "A";
        }
        {
          expr = "100 * node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes";
          legendFormat = "Memory available";
          refId = "B";
        }
      ];
      title = "MEMORY USAGE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 13;
      id = 8;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "node_memory_SwapTotal_bytes - node_memory_SwapFree_bytes";
          legendFormat = "Swap used";
          refId = "A";
        }
        {
          expr = "node_memory_SwapFree_bytes";
          legendFormat = "Swap free";
          refId = "B";
        }
      ];
      title = "SWAP USAGE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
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
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 21;
      id = 9;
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
          expr = "100 * (1 - node_filesystem_avail_bytes{fstype!~\"tmpfs|devtmpfs|squashfs|overlay\",mountpoint!=\"\",mountpoint!~\"/boot.*|/run.*\"} / node_filesystem_size_bytes{fstype!~\"tmpfs|devtmpfs|squashfs|overlay\",mountpoint!=\"\",mountpoint!~\"/boot.*|/run.*\"})";
          instant = true;
          legendFormat = "{{mountpoint}}";
          refId = "A";
        }
      ];
      title = "FILESYSTEM USAGE";
      type = "bargauge";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "Bps";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = ".*read";
          properties = [
            {
              id = "color";
              value.fixedColor = "#8caaee";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byRegexp";
          matcher.options = ".*write";
          properties = [
            {
              id = "color";
              value.fixedColor = "#f4b8e4";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 21;
      id = 10;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "rate(node_disk_read_bytes_total{device!~\"loop.*|ram.*\"}[5m])";
          legendFormat = "{{device}} read";
          refId = "A";
        }
        {
          expr = "rate(node_disk_written_bytes_total{device!~\"loop.*|ram.*\"}[5m])";
          legendFormat = "{{device}} write";
          refId = "B";
        }
      ];
      title = "DISK I/O THROUGHPUT";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "pps";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 29;
      id = 11;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "rate(node_network_receive_errs_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} receive errors";
          refId = "A";
        }
        {
          expr = "rate(node_network_transmit_errs_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} transmit errors";
          refId = "B";
        }
        {
          expr = "rate(node_network_receive_drop_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} receive drops";
          refId = "C";
        }
        {
          expr = "rate(node_network_transmit_drop_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} transmit drops";
          refId = "D";
        }
      ];
      title = "NETWORK ERRORS AND DROPS";
      type = "timeseries";
    }
    {
      description = "Disk busy time as a percentage. The axis uses a soft 10% maximum to make low activity easier to inspect while still allowing higher values.";
      fieldConfig.defaults.custom.axisSoftMax = 10;
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 29;
      id = 12;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "100 * rate(node_disk_io_time_seconds_total{device!~\"loop.*|ram.*\"}[5m])";
          legendFormat = "{{device}}";
          refId = "A";
        }
      ];
      title = "DISK UTILIZATION";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "hardware"
    "linux"
    "system"
  ];
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "Hardware & Linux";
  uid = "hardware-linux";
  version = 2;
}
