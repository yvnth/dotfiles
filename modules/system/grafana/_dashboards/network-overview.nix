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
      fieldConfig.defaults.color.fixedColor = "#8caaee";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.unit = "Bps";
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
          expr = "rate(node_network_receive_bytes_total{device=\"eno1\"}[5m])";
          instant = true;
          refId = "A";
        }
      ];
      title = "DOWNLOAD SPEED";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#f4b8e4";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.decimals = 1;
      fieldConfig.defaults.unit = "Bps";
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
          expr = "rate(node_network_transmit_bytes_total{device=\"eno1\"}[5m])";
          instant = true;
          refId = "A";
        }
      ];
      title = "UPLOAD SPEED";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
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
          expr = "sum(node_netstat_Tcp_CurrEstab) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "TCP CONNECTIONS";
      type = "stat";
    }
    {
      fieldConfig.defaults.color.mode = "thresholds";
      fieldConfig.defaults.decimals = 3;
      fieldConfig.defaults.thresholds.mode = "absolute";
      fieldConfig.defaults.thresholds.steps = [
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
      fieldConfig.defaults.unit = "pps";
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
          expr = "sum(rate(node_network_receive_errs_total{device=\"eno1\"}[5m]) + rate(node_network_transmit_errs_total{device=\"eno1\"}[5m])) or vector(0)";
          instant = true;
          refId = "A";
        }
      ];
      title = "NETWORK ERRORS";
      type = "stat";
    }
    {
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 15;
      fieldConfig.defaults.custom.gradientMode = "opacity";
      fieldConfig.defaults.custom.lineInterpolation = "smooth";
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "Bps";
      fieldConfig.overrides = [
        {
          matcher.id = "byName";
          matcher.options = "Download";
          properties = [
            {
              id = "color";
              value.fixedColor = "#8caaee";
              value.mode = "fixed";
            }
          ];
        }
        {
          matcher.id = "byName";
          matcher.options = "Upload";
          properties = [
            {
              id = "color";
              value.fixedColor = "#f4b8e4";
              value.mode = "fixed";
            }
          ];
        }
      ];
      gridPos.h = 9;
      gridPos.w = 24;
      gridPos.x = 0;
      gridPos.y = 5;
      id = 5;
      options.legend.calcs = [
        "lastNotNull"
        "max"
      ];
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
      options.tooltip.sort = "desc";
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
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "pps";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 14;
      id = 6;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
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
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "pps";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 14;
      id = 7;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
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
      fieldConfig.defaults.color.fixedColor = "#ca9ee6";
      fieldConfig.defaults.color.mode = "fixed";
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 12;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "short";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 0;
      gridPos.y = 22;
      id = 8;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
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
      fieldConfig.defaults.custom.drawStyle = "line";
      fieldConfig.defaults.custom.fillOpacity = 10;
      fieldConfig.defaults.custom.lineWidth = 2;
      fieldConfig.defaults.custom.showPoints = "never";
      fieldConfig.defaults.min = 0;
      fieldConfig.defaults.unit = "bytes";
      fieldConfig.overrides = [ ];
      gridPos.h = 8;
      gridPos.w = 12;
      gridPos.x = 12;
      gridPos.y = 22;
      id = 9;
      options.legend.displayMode = "list";
      options.legend.placement = "bottom";
      options.tooltip.mode = "multi";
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
  time.from = "now-1h";
  time.to = "now";
  timezone = "browser";
  title = "Network Overview";
  uid = "network-overview";
  version = 2;
}
