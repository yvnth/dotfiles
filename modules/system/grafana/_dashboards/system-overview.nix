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
            mode = "thresholds";
          };
          decimals = 1;
          max = 100;
          min = 0;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "percent";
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
          expr = "100 * (1 - avg by (instance) (rate(node_cpu_seconds_total{mode=\"idle\"}[5m])))";
          instant = true;
          refId = "A";
        }
      ];
      title = "CPU USAGE";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 1;
          max = 100;
          min = 0;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "percent";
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
          expr = "100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)";
          instant = true;
          refId = "A";
        }
      ];
      title = "MEMORY USAGE";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
            mode = "fixed";
          };
          decimals = 0;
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#a6d189";
            mode = "fixed";
          };
          decimals = 0;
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 18;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          max = 100;
          min = 0;
          unit = "percent";
        };
        overrides = [
          {
            matcher = {
              id = "byRegexp";
              options = "CPU Usage";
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
        h = 8;
        w = 12;
        x = 0;
        y = 5;
      };
      id = 5;
      options = {
        legend = {
          calcs = [ ];
          displayMode = "list";
          placement = "bottom";
          showLegend = false;
        };
        tooltip = {
          mode = "single";
          sort = "none";
        };
      };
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 18;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          max = 100;
          min = 0;
          unit = "percent";
        };
        overrides = [
          {
            matcher = {
              id = "byRegexp";
              options = "Memory Used";
            };
            properties = [
              {
                id = "color";
                value = {
                  fixedColor = "#ca9ee6";
                  mode = "fixed";
                };
              }
            ];
          }
        ];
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
          calcs = [ ];
          displayMode = "list";
          placement = "bottom";
          showLegend = false;
        };
        tooltip = {
          mode = "single";
          sort = "none";
        };
      };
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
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
              id = "byRegexp";
              options = ".*receive";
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
              id = "byRegexp";
              options = ".*transmit";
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
        h = 8;
        w = 12;
        x = 0;
        y = 13;
      };
      id = 7;
      options = {
        legend = {
          calcs = [
            "lastNotNull"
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
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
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
              id = "byRegexp";
              options = ".*read";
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
              id = "byRegexp";
              options = ".*write";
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
        h = 8;
        w = 12;
        x = 12;
        y = 13;
      };
      id = 8;
      options = {
        legend = {
          calcs = [
            "lastNotNull"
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          max = 100;
          min = 0;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "percent";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 8;
        x = 0;
        y = 21;
      };
      id = 9;
      options = {
        orientation = "auto";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        showThresholdLabels = false;
        showThresholdMarkers = true;
      };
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          mappings = [
            {
              options = {
                "0" = {
                  color = "#e78284";
                  text = "DOWN";
                };
                "1" = {
                  color = "#a6d189";
                  text = "UP";
                };
              };
              type = "value";
            }
          ];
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
        w = 16;
        x = 8;
        y = 21;
      };
      id = 10;
      options = {
        colorMode = "background";
        graphMode = "none";
        orientation = "horizontal";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
        textMode = "value_and_name";
      };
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 1;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "celsius";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 6;
        w = 8;
        x = 0;
        y = 29;
      };
      id = 11;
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
      fieldConfig = {
        defaults = {
          color = {
            mode = "palette-classic";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          decimals = 1;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "celsius";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 8;
        x = 8;
        y = 29;
      };
      id = 12;
      options = {
        legend = {
          calcs = [
            "lastNotNull"
          ];
          displayMode = "list";
          placement = "bottom";
          showLegend = true;
        };
        tooltip = {
          mode = "multi";
          sort = "none";
        };
      };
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
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#8caaee";
            mode = "fixed";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          decimals = 1;
          thresholds = {
            mode = "absolute";
            steps = [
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
          };
          unit = "celsius";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 8;
        x = 16;
        y = 29;
      };
      id = 13;
      options = {
        legend = {
          calcs = [
            "lastNotNull"
          ];
          displayMode = "list";
          placement = "bottom";
          showLegend = false;
        };
        tooltip = {
          mode = "single";
          sort = "none";
        };
      };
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
  time = {
    from = "now-1h";
    to = "now";
  };
  timezone = "browser";
  title = "System Overview";
  uid = "system-overview";
  version = 9;
}
