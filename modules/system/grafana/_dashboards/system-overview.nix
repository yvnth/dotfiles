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
          expr = "100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode=\"idle\"}[5m])))";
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
      fieldConfig.defaults.decimals = 0;
      fieldConfig.defaults.unit = "s";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 12;
      gridPos.y = 0;
      id = 3;
      options.colorMode = "value";
      options.graphMode = "none";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "node_time_seconds - node_boot_time_seconds";
          instant = true;
          legendFormat = "Uptime";
          refId = "A";
        }
      ];
      title = "SYSTEM UPTIME";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#a6d189";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 18;
      gridPos.y = 0;
      id = 4;
      options.colorMode = "value";
      options.graphMode = "none";
      options.justifyMode = "center";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "sum(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"})";
          instant = true;
          refId = "A";
        }
      ];
      title = "SERVICES ONLINE";
      type = "stat";
    }
    {
      description = "Overall CPU utilization averaged across processor cores.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 18;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = "CPU Usage";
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
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
      options.legend.calcs = [ ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.legend.showLegend = false;
      options.tooltip.mode = "single";
      options.tooltip.sort = "none";
      targets = [
        {
          expr = "100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode=\"idle\"}[5m])))";
          legendFormat = "CPU Usage";
          refId = "A";
        }
      ];
      title = "CPU USAGE";
      type = "timeseries";
    }
    {
      description = "Percentage of physical memory currently unavailable to applications.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 18;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.max = 100;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = "Memory Used";
          properties = [
            {
              id = "color";
              value.fixedColor = "#ca9ee6";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 5;
      id = 6;
      options.legend.calcs = [ ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.legend.showLegend = false;
      options.tooltip.mode = "single";
      options.tooltip.sort = "none";
      targets = [
        {
          expr = "100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)";
          legendFormat = "Memory Used";
          refId = "A";
        }
      ];
      title = "MEMORY USAGE";
      type = "timeseries";
    }
    {
      description = "Incoming and outgoing network traffic by interface, excluding loopback.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "Bps";
      fieldConfig.overrides = [
        {
          matcher.id = "byRegexp";
          matcher.options = ".*receive";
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
          matcher.options = ".*transmit";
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
      gridPos.x = 0;
      gridPos.y = 13;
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
          expr = "rate(node_network_receive_bytes_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} receive";
          refId = "A";
        }
        {
          expr = "rate(node_network_transmit_bytes_total{device!=\"lo\"}[5m])";
          legendFormat = "{{device}} transmit";
          refId = "B";
        }
      ];
      title = "NETWORK TRAFFIC";
      type = "timeseries";
    }
    {
      description = "Disk read and write throughput, excluding loop and RAM devices.";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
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
      gridPos.y = 13;
      id = 8;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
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
      title = "DISK I/O";
      type = "timeseries";
    }
    {
      description = "Percentage of the zroot pool currently allocated.";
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
      gridPos.h = 8;
      gridPos.w = 8;
      gridPos.x = 0;
      gridPos.y = 21;
      id = 9;
      options.orientation = "auto";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showThresholdLabels = false;
      options.showThresholdMarkers = true;
      targets = [
        {
          expr = "100 * zfs_pool_allocated_bytes{pool=\"zroot\"} / zfs_pool_size_bytes{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "ZFS POOL USAGE";
      type = "gauge";
    }
    {
      description = "Current availability of services checked by the Blackbox exporter.";
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.mappings = [
        {
          options."0".color = "#e78284";
          options."0".text = "DOWN";
          options."1".color = "#a6d189";
          options."1".text = "UP";
          type = "value";
        }
      ];
      fieldConfig.defaults.max = 1;
      fieldConfig.defaults.min = 0;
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
      gridPos.h = 8;
      gridPos.w = 16;
      gridPos.x = 8;
      gridPos.y = 21;
      id = 10;
      options.colorMode = "background";
      options.graphMode = "none";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value_and_name";
      targets = [
        {
          expr = "probe_success{instance=\"https://docs.yvnth.dev\"}";
          instant = true;
          legendFormat = "docs.yvnth.dev";
          refId = "A";
        }
        {
          expr = "probe_success{instance=\"https://files.yvnth.dev\"}";
          instant = true;
          legendFormat = "files.yvnth.dev";
          refId = "B";
        }
        {
          expr = "probe_success{instance=\"https://git.yvnth.dev\"}";
          instant = true;
          legendFormat = "git.yvnth.dev";
          refId = "C";
        }
        {
          expr = "probe_success{instance=\"https://grafana.yvnth.dev\"}";
          instant = true;
          legendFormat = "grafana.yvnth.dev";
          refId = "D";
        }
        {
          expr = "probe_success{instance=\"https://home.yvnth.dev\"}";
          instant = true;
          legendFormat = "home.yvnth.dev";
          refId = "E";
        }
        {
          expr = "probe_success{instance=\"https://pics.yvnth.dev\"}";
          instant = true;
          legendFormat = "pics.yvnth.dev";
          refId = "F";
        }
        {
          expr = "probe_success{instance=\"https://vault.yvnth.dev\"}";
          instant = true;
          legendFormat = "vault.yvnth.dev";
          refId = "G";
        }
      ];
      title = "SERVICE HEALTH";
      type = "stat";
    }
    {
      description = "Current CPU package temperature.";
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = null;
        }
        {
          color = "#e5c890";
          value = 70;
        }
        {
          color = "#e78284";
          value = 85;
        }
      ];
      fieldConfig.defaults.unit = "celsius";
      fieldConfig.overrides = [ ];
      gridPos.h = 6;
      gridPos.w = 8;
      gridPos.x = 0;
      gridPos.y = 29;
      id = 11;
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
          expr = "node_hwmon_temp_celsius{chip=\"platform_coretemp_0\",sensor=\"temp1\"}";
          instant = true;
          legendFormat = "CPU Package";
          refId = "A";
        }
      ];
      title = "CPU PACKAGE TEMPERATURE";
      type = "stat";
    }
    {
      description = "Temperature of each CPU core.";
      fieldConfig.defaults.color.mode = "palette-classic";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = null;
        }
        {
          color = "#e5c890";
          value = 70;
        }
        {
          color = "#e78284";
          value = 85;
        }
      ];
      fieldConfig.defaults.unit = "celsius";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 8;
      gridPos.x = 8;
      gridPos.y = 29;
      id = 12;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.legend.showLegend = true;
      options.tooltip.mode = "multi";
      options.tooltip.sort = "none";
      targets = [
        {
          expr = "node_hwmon_temp_celsius{chip=\"platform_coretemp_0\",sensor=~\"temp[2-7]\"} * on(chip,sensor) group_left(label) node_hwmon_sensor_label{chip=\"platform_coretemp_0\"}";
          legendFormat = "{{label}}";
          refId = "A";
        }
      ];
      title = "CPU CORE TEMPERATURES";
      type = "timeseries";
    }
    {
      description = "NVMe SSD composite temperature.";
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
        {
          color = "#a6d189";
          value = null;
        }
        {
          color = "#e5c890";
          value = 60;
        }
        {
          color = "#e78284";
          value = 75;
        }
      ];
      fieldConfig.defaults.unit = "celsius";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 8;
      gridPos.x = 16;
      gridPos.y = 29;
      id = 13;
      options.legend.calcs = [
        "lastNotNull"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.legend.showLegend = false;
      options.tooltip.mode = "single";
      options.tooltip.sort = "none";
      targets = [
        {
          expr = "node_hwmon_temp_celsius{chip=\"nvme_nvme0\",sensor=\"temp1\"}";
          legendFormat = "NVMe Composite";
          refId = "A";
        }
      ];
      title = "NVMe TEMPERATURE";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "system"
    "monitoring"
  ];
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "System Overview";
  uid = "system-overview";
  version = 9;
}
