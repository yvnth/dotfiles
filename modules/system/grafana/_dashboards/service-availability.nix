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
      fieldConfig.defaults.color.fixedColor = "#a6d189";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "short";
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
          expr = "sum(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"})";
          instant = true;
          refId = "A";
        }
      ];
      title = "SERVICES UP";
      type = "stat";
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
          color = "#e78284";
          value = 1;
        }
      ];
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 6;
      gridPos.x = 6;
      gridPos.y = 0;
      id = 2;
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
          expr = "sum(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"} == 0) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "SERVICES DOWN";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 3;
      fieldConfig.defaults.unit = "s";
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
          expr = "avg(probe_duration_seconds{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"})";
          instant = true;
          refId = "A";
        }
      ];
      title = "AVERAGE RESPONSE TIME";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#e78284";
      fieldConfig.defaults.color.mode = "fixed";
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
          expr = "sum(count_over_time(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}[24h])) - sum(sum_over_time(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}[24h]))";
          instant = true;
          refId = "A";
        }
      ];
      title = "FAILED PROBES (24H)";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 2;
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
          value = 95;
        }
        {
          color = "#a6d189";
          value = 99;
        }
      ];
      fieldConfig.defaults.unit = "percent";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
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
          expr = "100 * avg_over_time(probe_success{instance=\"https://docs.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://docs.yvnth.dev";
          refId = "A";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://files.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://files.yvnth.dev";
          refId = "B";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://git.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://git.yvnth.dev";
          refId = "C";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://grafana.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://grafana.yvnth.dev";
          refId = "D";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://home.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://home.yvnth.dev";
          refId = "E";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://pics.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://pics.yvnth.dev";
          refId = "F";
        }
        {
          expr = "100 * avg_over_time(probe_success{instance=\"https://vault.yvnth.dev\"}[24h])";
          instant = true;
          legendFormat = "https://vault.yvnth.dev";
          refId = "G";
        }
      ];
      title = "SERVICE AVAILABILITY (24H)";
      type = "bargauge";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "s";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 5;
      id = 6;
      options.legend.sortBy = "Name";
      options.legend.sortDesc = false;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "label_replace(probe_duration_seconds{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}, \"instance\", \"$1\", \"instance\", \"https://([^/]+)\")";
          legendFormat = "{{instance}}";
          refId = "A";
        }
      ];
      title = "HTTP RESPONSE TIME";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.lineInterpolation = "stepAfter";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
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
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 13;
      id = 7;
      options.legend.sortBy = "Name";
      options.legend.sortDesc = false;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
      targets = [
        {
          expr = "label_replace(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}, \"instance\", \"$1\", \"instance\", \"https://([^/]+)\")";
          legendFormat = "{{instance}}";
          refId = "A";
        }
      ];
      title = "SERVICE HEALTH HISTORY";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 21;
      id = 8;
      options.legend.sortBy = "Name";
      options.legend.sortDesc = false;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "label_replace(probe_http_status_code{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}, \"instance\", \"$1\", \"instance\", \"https://([^/]+)\")";
          legendFormat = "{{instance}}";
          refId = "A";
        }
      ];
      title = "HTTP STATUS CODE";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "s";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 21;
      id = 9;
      options.legend.sortBy = "Name";
      options.legend.sortDesc = false;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "label_replace(probe_http_duration_seconds{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}, \"instance\", \"$1\", \"instance\", \"https://([^/]+)\")";
          legendFormat = "{{instance}} - {{phase}}";
          refId = "A";
        }
      ];
      title = "HTTP RESPONSE PHASES";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "monitoring"
    "availability"
  ];
  time.from = "now-24h";
  time.to = "now";
  timezone = "browser";
  title = "Service Availability";
  uid = "service-availability";
  version = 3;
}
