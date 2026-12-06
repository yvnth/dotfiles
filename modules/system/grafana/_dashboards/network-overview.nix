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
            fixedColor = "#8caaee";
            mode = "fixed";
          };
          decimals = 1;
          unit = "Bps";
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
          expr = "rate(node_network_receive_bytes_total{device=\"eno1\"}[5m])";
          instant = true;
          refId = "A";
        }
      ];
      title = "DOWNLOAD SPEED";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          decimals = 1;
          unit = "Bps";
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
          expr = "rate(node_network_transmit_bytes_total{device=\"eno1\"}[5m])";
          instant = true;
          refId = "A";
        }
      ];
      title = "UPLOAD SPEED";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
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
          expr = "sum(node_netstat_Tcp_CurrEstab) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "TCP CONNECTIONS";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 3;
          thresholds = {
            mode = "absolute";
            steps = [
              {
                color = "#a6d189";
                value = 0;
              }
              {
                color = "#e5c890";
                value = 0.1;
              }
              {
                color = "#e78284";
                value = 1;
              }
            ];
          };
          unit = "pps";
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
          expr = "sum(rate(node_network_receive_errs_total{device=\"eno1\"}[5m]) + rate(node_network_transmit_errs_total{device=\"eno1\"}[5m])) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "NETWORK ERRORS";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 15;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "Bps";
        };
        overrides = [
          {
            matcher = {
              id = "byName";
              options = "Download";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#8caaee";
                  mode = "fixed";
                };
              }
            ];
          }
          {
            matcher = {
              id = "byName";
              options = "Upload";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#f4b8e4";
                  mode = "fixed";
                };
              }
            ];
          }
        ];
      };
      gridPos = {
        h = 9;
        w = 24;
        x = 0;
        y = 5;
      };
      id = 5;
      options = {
        legend = {
          calcs = [
            "lastNotNull"
            "max"
          ];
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
          expr = "rate(node_network_receive_bytes_total{device=\"eno1\"}[5m])";
          legendFormat = "Download";
          refId = "A";
        }
        {
          expr = "rate(node_network_transmit_bytes_total{device=\"eno1\"}[5m])";
          legendFormat = "Upload";
          refId = "B";
        }
      ];
      title = "NETWORK THROUGHPUT";
      type = "timeseries";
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
          unit = "pps";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 0;
        y = 14;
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
          expr = "rate(node_network_receive_packets_total{device=\"eno1\"}[5m])";
          legendFormat = "Packets received";
          refId = "A";
        }
        {
          expr = "rate(node_network_transmit_packets_total{device=\"eno1\"}[5m])";
          legendFormat = "Packets transmitted";
          refId = "B";
        }
      ];
      title = "PACKET RATE";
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
          unit = "pps";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 12;
        y = 14;
      };
      id = 7;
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
          expr = "rate(node_network_receive_errs_total{device=\"eno1\"}[5m])";
          legendFormat = "Receive errors";
          refId = "A";
        }
        {
          expr = "rate(node_network_transmit_errs_total{device=\"eno1\"}[5m])";
          legendFormat = "Transmit errors";
          refId = "B";
        }
        {
          expr = "rate(node_network_receive_drop_total{device=\"eno1\"}[5m])";
          legendFormat = "Receive drops";
          refId = "C";
        }
        {
          expr = "rate(node_network_transmit_drop_total{device=\"eno1\"}[5m])";
          legendFormat = "Transmit drops";
          refId = "D";
        }
      ];
      title = "NETWORK ERRORS AND DROPS";
      type = "timeseries";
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
            fillOpacity = 12;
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
        y = 22;
      };
      id = 8;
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
          expr = "node_netstat_Tcp_CurrEstab";
          legendFormat = "Established connections";
          refId = "A";
        }
      ];
      title = "TCP CONNECTIONS OVER TIME";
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
          unit = "bytes";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 12;
        x = 12;
        y = 22;
      };
      id = 9;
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
          expr = "node_network_receive_bytes_total{device=\"eno1\"}";
          legendFormat = "Total received";
          refId = "A";
        }
        {
          expr = "node_network_transmit_bytes_total{device=\"eno1\"}";
          legendFormat = "Total transmitted";
          refId = "B";
        }
      ];
      title = "TOTAL NETWORK TRAFFIC";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "network"
    "monitoring"
  ];
  time = {
    from = "now-1h";
    to = "now";
  };
  timezone = "browser";
  title = "Network Overview";
  uid = "network-overview";
  version = 2;
}
