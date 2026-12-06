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
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.axisPlacement = "auto";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.scaleDistribution.type = "linear";
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.custom.spanNulls = false;
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 0;
      id = 1;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.legend.showLegend = false;
      options.tooltip.mode = "single";
      options.tooltip.sort = "desc";
      targets = [
        {
          datasource.type = "loki";
          datasource.uid = "P8E80F9AEF21F6940";
          direction = "backward";
          editorMode = "code";
          expr = "sum(count_over_time({job=\"systemd-journal\"}[1m]))";
          legendFormat = "Logs/min";
          queryType = "range";
          refId = "A";
        }
      ];
      title = "LOGS PER MINUTE";
      type = "timeseries";
    }
    {
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      fieldConfig.defaults.color.fixedColor = "#e78284";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 8;
      gridPos.x = 0;
      gridPos.y = 8;
      id = 2;
      options.colorMode = "value";
      options.graphMode = "area";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "sum(count_over_time({job=\"systemd-journal\", service_name=~\"$service\"} |~ \"(?i)error|failed|failure|critical|fatal\" [1h]))";
          queryType = "instant";
          refId = "A";
        }
      ];
      title = "ERRORS (LAST HOUR)";
      type = "stat";
    }
    {
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      fieldConfig.defaults.color.fixedColor = "#e5c890";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 8;
      gridPos.x = 8;
      gridPos.y = 8;
      id = 3;
      options.colorMode = "value";
      options.graphMode = "area";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.textMode = "value";
      targets = [
        {
          expr = "sum(count_over_time({job=\"systemd-journal\", service_name=~\"$service\"} |~ \"(?i)warn|warning\" [1h]))";
          queryType = "instant";
          refId = "A";
        }
      ];
      title = "WARNINGS (LAST HOUR)";
      type = "stat";
    }
    {
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      fieldConfig.defaults.color.mode = "palette-classic";
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 5;
      gridPos.w = 8;
      gridPos.x = 16;
      gridPos.y = 8;
      id = 4;
      options.displayMode = "gradient";
      options.orientation = "horizontal";
      options.reduceOptions.calcs = [
        "lastNotNull"
      ];
      options.reduceOptions.values = false;
      options.showUnfilled = true;
      targets = [
        {
          expr = "sum by (service_name) (count_over_time({job=\"systemd-journal\", service_name=~\"$service\"}[1h]))";
          legendFormat = "{{service_name}}";
          queryType = "instant";
          refId = "A";
        }
      ];
      title = "LOGS BY SERVICE";
      type = "bargauge";
    }
    {
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      gridPos.h = 10;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 13;
      id = 5;
      options.dedupStrategy = "none";
      options.enableLogDetails = true;
      options.prettifyLogMessage = false;
      options.showCommonLabels = false;
      options.showLabels = true;
      options.showTime = true;
      options.sortOrder = "Descending";
      options.wrapLogMessage = true;
      targets = [
        {
          expr = "{job=\"systemd-journal\", service_name=~\"$service\"} |~ \"(?i)error|failed|failure|critical|fatal\"";
          queryType = "range";
          refId = "A";
        }
      ];
      title = "ERROR AND CRITICAL LOGS";
      type = "logs";
    }
    {
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      gridPos.h = 12;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 23;
      id = 6;
      options.dedupStrategy = "none";
      options.enableLogDetails = true;
      options.prettifyLogMessage = false;
      options.showCommonLabels = false;
      options.showLabels = true;
      options.showTime = true;
      options.sortOrder = "Descending";
      options.wrapLogMessage = true;
      targets = [
        {
          expr = "{job=\"systemd-journal\", service_name=~\"$service\"}";
          queryType = "range";
          refId = "A";
        }
      ];
      title = "ALL SYSTEM JOURNAL LOGS";
      type = "logs";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "monitoring"
    "logs"
    "loki"
  ];
  templating.list = [
    {
      allValue = ".*";
      current.selected = true;
      current.text = "All";
      current.value = "$__all";
      datasource.type = "loki";
      datasource.uid = "P8E80F9AEF21F6940";
      definition = "label_values({job=\"systemd-journal\"}, service_name)";
      includeAll = true;
      label = "Service";
      multi = false;
      name = "service";
      query.label = "service_name";
      query.stream = "{job=\"systemd-journal\"}";
      query.type = 1;
      refresh = 2;
      sort = 1;
      type = "query";
    }
  ];
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "Homelab Logs";
  uid = "homelab-logs";
  version = 4;
}
