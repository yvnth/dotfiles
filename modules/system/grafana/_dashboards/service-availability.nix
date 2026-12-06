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
          expr = "sum(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"})";
          instant = true;
          refId = "A";
        }
      ];
      title = "SERVICES UP";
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
          expr = "sum(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"} == 0) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "SERVICES DOWN";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#8caaee";
            mode = "fixed";
          };
          decimals = 3;
          unit = "s";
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
          expr = "avg(probe_duration_seconds{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"})";
          instant = true;
          refId = "A";
        }
      ];
      title = "AVERAGE RESPONSE TIME";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#e78284";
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
          expr = "sum(count_over_time(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}[24h])) - sum(sum_over_time(probe_success{instance=~\"https://(git|vault|docs|grafana|home|pics|files)\\\\.yvnth\\\\.dev\"}[24h]))";
          instant = true;
          refId = "A";
        }
      ];
      title = "FAILED PROBES (24H)";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 2;
          max = 100;
          min = 0;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "percent";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 0;
        y = 5;
      };
      id = 5;
      options = {
        displayMode = "gradient";
        namePlacement = "left";
        orientation = "horizontal";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        showUnfilled = true;
        valueMode = "value";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
            mode = "fixed";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 15;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "s";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 12;
        y = 5;
      };
      id = 6;
      options = {
        legend = {
          sortBy = "Name";
          sortDesc = false;
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
          sort = "desc";
        };
      };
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 15;
            lineInterpolation = "stepAfter";
            lineWidth = 2;
            showPoints = "never";
          };
          max = 1;
          min = 0;
          thresholds = {
            mode = "absolute";
            steps = [
              {
                color = "#e78284";
                value = 0;
              }
              {
                color = "#a6d189";
                value = 1;
              }
            ];
          };
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 24;
        x = 0;
        y = 13;
      };
      id = 7;
      options = {
        legend = {
          sortBy = "Name";
          sortDesc = false;
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
          sort = "desc";
        };
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#8caaee";
            mode = "fixed";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 10;
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 0;
        y = 21;
      };
      id = 8;
      options = {
        legend = {
          sortBy = "Name";
          sortDesc = false;
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
        };
      };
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 10;
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "s";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 12;
        y = 21;
      };
      id = 9;
      options = {
        legend = {
          sortBy = "Name";
          sortDesc = false;
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
        };
      };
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
  time = {
    from = "now-24h";
    to = "now";
  };
  timezone = "browser";
  title = "Service Availability";
  uid = "service-availability";
  version = 3;
}
