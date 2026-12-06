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
          expr = "sum(node_systemd_unit_state{state=\"active\"} == 1) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "ACTIVE UNITS";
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
          expr = "sum(node_systemd_unit_state{state=\"failed\"} == 1) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "FAILED UNITS";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#e5c890";
      fieldConfig.defaults.color.mode = "fixed";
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
          expr = "sum(node_systemd_unit_state{state=\"inactive\"} == 1) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "INACTIVE UNITS";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.unit = "short";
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
          expr = "count(count by (name) (node_systemd_unit_state == 1)) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "LOADED UNITS";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#e78284";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.align = "auto";
      fieldConfig.defaults.custom.cellOptions.type = "color-text";
      fieldConfig.overrides = [ ];
      gridPos.h = 10;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
      options.cellHeight = "md";
      options.showHeader = true;
      targets = [
        {
          expr = "node_systemd_unit_state{state=\"failed\"} == 1";
          format = "table";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "FAILED SYSTEMD UNITS";
      type = "table";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [
        {
          matcher.id = "byName";
          matcher.options = "Active";
          properties = [
            {
              id = "color";
              value.fixedColor = "#a6d189";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byName";
          matcher.options = "Failed";
          properties = [
            {
              id = "color";
              value.fixedColor = "#e78284";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byName";
          matcher.options = "Inactive";
          properties = [
            {
              id = "color";
              value.fixedColor = "#e5c890";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 15;
      id = 6;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      targets = [
        {
          expr = "sum(node_systemd_unit_state{state=\"active\"} == 1)";
          legendFormat = "Active";
          refId = "A";
        }
        {
          expr = "sum(node_systemd_unit_state{state=\"failed\"} == 1) or vector(0)";
          legendFormat = "Failed";
          refId = "B";
        }
        {
          expr = "sum(node_systemd_unit_state{state=\"inactive\"} == 1)";
          legendFormat = "Inactive";
          refId = "C";
        }
      ];
      title = "UNIT STATES OVER TIME";
      type = "timeseries";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#a6d189";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.align = "auto";
      fieldConfig.defaults.custom.cellOptions.type = "color-text";
      fieldConfig.overrides = [ ];
      gridPos.h = 9;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 15;
      id = 7;
      options.cellHeight = "sm";
      options.showHeader = true;
      targets = [
        {
          expr = "node_systemd_unit_state{state=\"active\", name=~\".*\\\\.service\"} == 1";
          format = "table";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "ACTIVE SERVICE UNITS";
      type = "table";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "system"
    "services"
    "linux"
  ];
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "Systemd Services";
  uid = "systemd-services";
  version = 2;
}
