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
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
            mode = "fixed";
          };
          custom = {
            axisPlacement = "auto";
            drawStyle = "line";
            fillOpacity = 15;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            scaleDistribution = {
              type = "linear";
            };
            showPoints = "never";
            spanNulls = false;
          };
          min = 0;
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 24;
        x = 0;
        y = 0;
      };
      id = 1;
      options = {
        legend = {
          displayMode = "list";
          placement = "bottom";
          showLegend = false;
        };
        tooltip = {
          mode = "single";
          sort = "desc";
        };
      };
      targets = [
        {
          datasource = {
            type = "loki";
            uid = "P8E80F9AEF21F6940";
          };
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
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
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
        w = 8;
        x = 0;
        y = 8;
      };
      id = 2;
      options = {
        colorMode = "value";
        graphMode = "area";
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
          expr = "sum(count_over_time({job=\"systemd-journal\", service_name=~\"$service\"} |~ \"(?i)error|failed|failure|critical|fatal\" [1h]))";
          queryType = "instant";
          refId = "A";
        }
      ];
      title = "ERRORS (LAST HOUR)";
      type = "stat";
    }
    {
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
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
        w = 8;
        x = 8;
        y = 8;
      };
      id = 3;
      options = {
        colorMode = "value";
        graphMode = "area";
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
          expr = "sum(count_over_time({job=\"systemd-journal\", service_name=~\"$service\"} |~ \"(?i)warn|warning\" [1h]))";
          queryType = "instant";
          refId = "A";
        }
      ];
      title = "WARNINGS (LAST HOUR)";
      type = "stat";
    }
    {
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
      fieldConfig = {
        defaults = {
          color = {
            mode = "palette-classic";
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 8;
        x = 16;
        y = 8;
      };
      id = 4;
      options = {
        displayMode = "gradient";
        orientation = "horizontal";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        showUnfilled = true;
      };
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
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
      gridPos = {
        h = 10;
        w = 24;
        x = 0;
        y = 13;
      };
      id = 5;
      options = {
        dedupStrategy = "none";
        enableLogDetails = true;
        prettifyLogMessage = false;
        showCommonLabels = false;
        showLabels = true;
        showTime = true;
        sortOrder = "Descending";
        wrapLogMessage = true;
      };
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
      datasource = {
        type = "loki";
        uid = "P8E80F9AEF21F6940";
      };
      gridPos = {
        h = 12;
        w = 24;
        x = 0;
        y = 23;
      };
      id = 6;
      options = {
        dedupStrategy = "none";
        enableLogDetails = true;
        prettifyLogMessage = false;
        showCommonLabels = false;
        showLabels = true;
        showTime = true;
        sortOrder = "Descending";
        wrapLogMessage = true;
      };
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
  templating = {
    list = [
      {
        allValue = ".*";
        current = {
          selected = true;
          text = "All";
          value = "$__all";
        };
        datasource = {
          type = "loki";
          uid = "P8E80F9AEF21F6940";
        };
        definition = "label_values({job=\"systemd-journal\"}, service_name)";
        includeAll = true;
        label = "Service";
        multi = false;
        name = "service";
        query = {
          label = "service_name";
          stream = "{job=\"systemd-journal\"}";
          type = 1;
        };
        refresh = 2;
        sort = 1;
        type = "query";
      }
    ];
  };
  time = {
    from = "now-1h";
    to = "now";
  };
  timezone = "browser";
  title = "Homelab Logs";
  uid = "homelab-logs";
  version = 4;
}
