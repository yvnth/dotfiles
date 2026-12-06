{
  annotations = {
    list = [
      {
        builtIn = 1;
        datasource = {
          type = "grafana";
          uid = "-- Grafana --";
        };
        enable = true;
        hide = true;
        iconColor = "#f4b8e4";
        name = "Annotations & Alerts";
        type = "dashboard";
      }
    ];
  };
  graphTooltip = 1;
  id = null;
  links = [ ];
  panels = [
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#a6d189";
            mode = "fixed";
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 6;
        x = 0;
        y = 0;
      };
      id = 1;
      options = {
        colorMode = "value";
        graphMode = "area";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        textMode = "value";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          thresholds = {
            mode = "absolute";
            steps = [
              {
                color = "#a6d189";
                value = 0;
              }
              {
                color = "#e78284";
                value = 1;
              }
            ];
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 6;
        x = 6;
        y = 0;
      };
      id = 2;
      options = {
        colorMode = "background";
        graphMode = "none";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        textMode = "value";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#e5c890";
            mode = "fixed";
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 6;
        x = 12;
        y = 0;
      };
      id = 3;
      options = {
        colorMode = "value";
        graphMode = "area";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        textMode = "value";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#8caaee";
            mode = "fixed";
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 6;
        x = 18;
        y = 0;
      };
      id = 4;
      options = {
        colorMode = "value";
        graphMode = "area";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        textMode = "value";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#e78284";
            mode = "fixed";
          };
          custom = {
            align = "auto";
            cellOptions = {
              type = "color-text";
            };
          };
        };
        overrides = [ ];
      };
      gridPos = {
        h = 10;
        w = 24;
        x = 0;
        y = 5;
      };
      id = 5;
      options = {
        cellHeight = "md";
        showHeader = true;
      };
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "short";
        };
        overrides = [
          {
            matcher = {
              id = "byName";
              options = "Active";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#a6d189";
                  mode = "fixed";
                };
              }
            ];
          }
          {
            matcher = {
              id = "byName";
              options = "Failed";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#e78284";
                  mode = "fixed";
                };
              }
            ];
          }
          {
            matcher = {
              id = "byName";
              options = "Inactive";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#e5c890";
                  mode = "fixed";
                };
              }
            ];
          }
        ];
      };
      gridPos = {
        h = 9;
        w = 12;
        x = 0;
        y = 15;
      };
      id = 6;
      options = {
        legend = {
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
        };
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#a6d189";
            mode = "fixed";
          };
          custom = {
            align = "auto";
            cellOptions = {
              type = "color-text";
            };
          };
        };
        overrides = [ ];
      };
      gridPos = {
        h = 9;
        w = 12;
        x = 12;
        y = 15;
      };
      id = 7;
      options = {
        cellHeight = "sm";
        showHeader = true;
      };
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
  time = {
    from = "now-1h";
    to = "now";
  };
  timezone = "browser";
  title = "Systemd Services";
  uid = "systemd-services";
  version = 2;
}
