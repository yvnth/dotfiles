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
          mappings = [
            {
              options = {
                "0" = {
                  color = "#a6d189";
                  text = "ONLINE";
                };
                "1" = {
                  color = "#e78284";
                  text = "DEGRADED";
                };
                "2" = {
                  color = "#e78284";
                  text = "FAULTED";
                };
                "3" = {
                  color = "#e78284";
                  text = "OFFLINE";
                };
                "4" = {
                  color = "#e78284";
                  text = "UNAVAIL";
                };
                "5" = {
                  color = "#e78284";
                  text = "REMOVED";
                };
                "6" = {
                  color = "#e78284";
                  text = "SUSPENDED";
                };
              };
              type = "value";
            }
          ];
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
          expr = "zfs_pool_health{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL HEALTH";
      type = "stat";
    }
    {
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
        h = 5;
        w = 6;
        x = 6;
        y = 0;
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
      };
      targets = [
        {
          expr = "100 * zfs_pool_allocated_bytes{pool=\"zroot\"} / zfs_pool_size_bytes{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL CAPACITY";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 1;
          max = 506800000000;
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
                value = 53687091200;
              }
              {
                color = "#a6d189";
                value = 107374182400;
              }
            ];
          };
          unit = "bytes";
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
          expr = "zfs_pool_free_bytes{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL FREE SPACE";
      type = "gauge";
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
        x = 18;
        y = 0;
      };
      id = 4;
      options = {
        colorMode = "value";
        graphMode = "area";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
      };
      targets = [
        {
          expr = "100 * zfs_pool_fragmentation_ratio{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL FRAGMENTATION";
      type = "stat";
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
          unit = "bytes";
        };
        overrides = [
          {
            matcher = {
              id = "byName";
              options = "Allocated";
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
          {
            matcher = {
              id = "byName";
              options = "Free";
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
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
        };
      };
      targets = [
        {
          expr = "zfs_pool_allocated_bytes{pool=\"zroot\"}";
          legendFormat = "Allocated";
          refId = "A";
        }
        {
          expr = "zfs_pool_free_bytes{pool=\"zroot\"}";
          legendFormat = "Free";
          refId = "B";
        }
      ];
      title = "POOL ALLOCATED VS FREE";
      type = "timeseries";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          unit = "bytes";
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
          expr = "zfs_dataset_used_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          format = "time_series";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET USED SPACE";
      type = "bargauge";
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
          decimals = 2;
          unit = "bytes";
        };
        overrides = [ ];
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
          displayMode = "list";
          placement = "bottom";
        };
        tooltip = {
          mode = "multi";
        };
      };
      targets = [
        {
          expr = "zfs_dataset_available_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET AVAILABLE SPACE";
      type = "timeseries";
    }
    {
      fieldConfig = {
        defaults = {
          mappings = [
            {
              options = {
                "0" = {
                  color = "#a6d189";
                  text = "READ-WRITE";
                };
                "1" = {
                  color = "#e78284";
                  text = "READ-ONLY";
                };
              };
              type = "value";
            }
          ];
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 6;
        x = 12;
        y = 13;
      };
      id = 8;
      options = {
        colorMode = "background";
        graphMode = "none";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
      };
      targets = [
        {
          expr = "zfs_pool_readonly{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "POOL READ-ONLY STATUS";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          mappings = [
            {
              options = {
                "0" = {
                  color = "#e78284";
                  text = "FAILED";
                };
                "1" = {
                  color = "#a6d189";
                  text = "SUCCESS";
                };
              };
              type = "value";
            }
          ];
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 6;
        x = 18;
        y = 13;
      };
      id = 9;
      options = {
        colorMode = "value";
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
          expr = "zfs_scrape_collector_success";
          instant = true;
          legendFormat = "{{collector}}";
          refId = "A";
        }
      ];
      title = "EXPORTER COLLECTOR HEALTH";
      type = "stat";
    }
    {
      description = "A ratio of 1.0x means no space is currently being saved by deduplication.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          decimals = 2;
          unit = "suffix:x";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 6;
        x = 0;
        y = 21;
      };
      id = 10;
      options = {
        colorMode = "value";
        graphMode = "area";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          values = false;
        };
      };
      targets = [
        {
          expr = "zfs_pool_deduplication_ratio{pool=\"zroot\"}";
          refId = "A";
        }
      ];
      title = "DEDUPLICATION RATIO";
      type = "stat";
    }
    {
      description = "Bytes written to each dataset since its most recent snapshot. This is not disk throughput.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          unit = "bytes";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 9;
        x = 6;
        y = 21;
      };
      id = 11;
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
          expr = "zfs_dataset_written_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          instant = true;
          legendFormat = "{{name}}";
          refId = "A";
        }
      ];
      title = "DATASET WRITTEN BYTES";
      type = "bargauge";
    }
    {
      description = "Time taken by each ZFS exporter collector to gather metrics.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
            mode = "fixed";
          };
          decimals = 4;
          unit = "s";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 8;
        w = 9;
        x = 15;
        y = 21;
      };
      id = 12;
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
          expr = "zfs_scrape_collector_duration_seconds";
          instant = true;
          legendFormat = "{{collector}}";
          refId = "A";
        }
      ];
      title = "EXPORTER COLLECTION DURATION";
      type = "bargauge";
    }
    {
      description = "Logical used space compared with referenced space for each encrypted dataset.";
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 10;
            lineWidth = 2;
            showPoints = "never";
          };
          decimals = 2;
          unit = "bytes";
        };
        overrides = [
          {
            matcher = {
              id = "byRegexp";
              options = ".*logical";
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
          {
            matcher = {
              id = "byRegexp";
              options = ".*referenced";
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
        ];
      };
      gridPos = {
        h = 8;
        w = 24;
        x = 0;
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
        };
        tooltip = {
          mode = "multi";
        };
      };
      targets = [
        {
          expr = "zfs_dataset_logical_used_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}} logical";
          refId = "A";
        }
        {
          expr = "zfs_dataset_referenced_bytes{pool=\"zroot\",name=~\"zroot/enc/(home|nix|root)\"}";
          legendFormat = "{{name}} referenced";
          refId = "B";
        }
      ];
      title = "LOGICAL VS REFERENCED DATASET USAGE";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 39;
  style = "dark";
  tags = [
    "storage"
  ];
  time = {
    from = "now-1h";
    to = "now";
  };
  timezone = "browser";
  title = "ZFS Overview";
  uid = "zfs-overview";
  version = 5;
}
