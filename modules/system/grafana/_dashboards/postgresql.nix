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
                  color = "#e78284";
                  text = "OFFLINE";
                };
                "1" = {
                  color = "#a6d189";
                  text = "ONLINE";
                };
              };
              type = "value";
            }
          ];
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
        h = 4;
        w = 6;
        x = 0;
        y = 0;
      };
      id = 1;
      options = {
        colorMode = "background";
        graphMode = "none";
        justifyMode = "center";
        orientation = "auto";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          fields = "";
          values = false;
        };
        textMode = "value";
      };
      targets = [
        {
          expr = "pg_up";
          refId = "A";
        }
      ];
      title = "DATABASE STATUS";
      type = "stat";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          unit = "short";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 4;
        w = 6;
        x = 6;
        y = 0;
      };
      id = 2;
      options = {
        colorMode = "value";
        graphMode = "area";
        justifyMode = "center";
        orientation = "auto";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          fields = "";
          values = false;
        };
        textMode = "value";
      };
      targets = [
        {
          expr = "sum(pg_stat_database_numbackends{datname!~\"template[01]\"})";
          refId = "A";
        }
      ];
      title = "ACTIVE CONNECTIONS";
      type = "stat";
    }
    {
      description = "Percentage of configured PostgreSQL connections currently in use.";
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
        h = 4;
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
          fields = "";
          values = false;
        };
        showThresholdLabels = false;
        showThresholdMarkers = true;
        sizing = "auto";
      };
      targets = [
        {
          expr = "100 * sum(pg_stat_database_numbackends{datname!~\"template[01]\"}) / scalar(max(pg_settings_max_connections))";
          refId = "A";
        }
      ];
      title = "CONNECTION CAPACITY";
      type = "gauge";
    }
    {
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
            mode = "fixed";
          };
          unit = "bytes";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 4;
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
          fields = "";
          values = false;
        };
        textMode = "value";
      };
      targets = [
        {
          expr = "pg_wal_size_bytes";
          refId = "A";
        }
      ];
      title = "WAL SIZE";
      type = "stat";
    }
    {
      description = "Database sizes excluding template0 and template1.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          custom = {
            hideFrom = {
              legend = true;
              tooltip = false;
              viz = false;
            };
          };
          decimals = 2;
          min = 0;
          unit = "bytes";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 7;
        w = 24;
        x = 0;
        y = 4;
      };
      id = 5;
      options = {
        displayMode = "gradient";
        minVizHeight = 12;
        minVizWidth = 8;
        namePlacement = "left";
        orientation = "horizontal";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          fields = "";
          values = false;
        };
        showUnfilled = true;
        sizing = "auto";
        valueMode = "value";
      };
      targets = [
        {
          expr = "pg_database_size_bytes{datname!~\"template[01]\"}";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DATABASE STORAGE";
      type = "bargauge";
    }
    {
      description = "Active and idle connections per database.";
      fieldConfig = {
        defaults = {
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
            spanNulls = false;
          };
          min = 0;
          unit = "short";
        };
        overrides = [
          {
            matcher = {
              id = "byRegexp";
              options = ".*active";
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
              options = ".*idle";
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
        h = 9;
        w = 12;
        x = 0;
        y = 11;
      };
      id = 6;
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
          expr = "sum by (datname) (pg_stat_activity_count{datname!~\"template[01]\",state=\"active\"})";
          legendFormat = "{{datname}} active";
          refId = "A";
        }
        {
          expr = "sum by (datname) (pg_stat_activity_count{datname!~\"template[01]\",state=\"idle\"})";
          legendFormat = "{{datname}} idle";
          refId = "B";
        }
      ];
      title = "CONNECTION ACTIVITY";
      type = "timeseries";
    }
    {
      description = "Committed and rolled-back transactions combined.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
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
          unit = "ops";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 9;
        w = 12;
        x = 12;
        y = 11;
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
          expr = "sum by (datname) (rate(pg_stat_database_xact_commit{datname!~\"template[01]\"}[5m]) + rate(pg_stat_database_xact_rollback{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "TRANSACTIONS PER SECOND";
      type = "timeseries";
    }
    {
      description = "Percentage of block reads served from PostgreSQL shared buffers.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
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
                value = 80;
              }
              {
                color = "#a6d189";
                value = 95;
              }
            ];
          };
          unit = "percent";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 9;
        w = 12;
        x = 0;
        y = 20;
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
        };
      };
      targets = [
        {
          expr = "100 * sum by (datname) (rate(pg_stat_database_blks_hit{datname!~\"template[01]\"}[5m])) / clamp_min(sum by (datname) (rate(pg_stat_database_blks_hit{datname!~\"template[01]\"}[5m]) + rate(pg_stat_database_blks_read{datname!~\"template[01]\"}[5m])), 0.001)";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "BUFFER CACHE HIT RATIO";
      type = "timeseries";
    }
    {
      description = "Deadlocks per second. Ideally remains at zero.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#e78284";
            mode = "fixed";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 12;
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
          };
          min = 0;
          unit = "ops";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 9;
        w = 12;
        x = 12;
        y = 20;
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
          expr = "sum by (datname) (rate(pg_stat_database_deadlocks{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DEADLOCK RATE";
      type = "timeseries";
    }
    {
      description = "Total current locks grouped by database.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#ca9ee6";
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
        h = 9;
        w = 12;
        x = 0;
        y = 29;
      };
      id = 10;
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
          expr = "sum by (datname) (pg_locks_count{datname!~\"template[01]\"})";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "DATABASE LOCKS";
      type = "timeseries";
    }
    {
      description = "Whether the PostgreSQL exporter is collecting metrics successfully.";
      fieldConfig = {
        defaults = {
          mappings = [
            {
              options = {
                "0" = {
                  color = "#a6d189";
                  text = "HEALTHY";
                };
                "1" = {
                  color = "#e78284";
                  text = "SCRAPE ERROR";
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
        h = 4;
        w = 6;
        x = 12;
        y = 29;
      };
      id = 11;
      options = {
        colorMode = "background";
        graphMode = "none";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          fields = "";
          values = false;
        };
        textMode = "value";
      };
      targets = [
        {
          expr = "pg_exporter_last_scrape_error";
          refId = "A";
        }
      ];
      title = "EXPORTER HEALTH";
      type = "stat";
    }
    {
      description = "Age of the oldest transaction reported by the PostgreSQL exporter.";
      fieldConfig = {
        defaults = {
          color = {
            mode = "thresholds";
          };
          decimals = 1;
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
                value = 60;
              }
              {
                color = "#e78284";
                value = 300;
              }
            ];
          };
          unit = "s";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 4;
        w = 6;
        x = 18;
        y = 29;
      };
      id = 13;
      options = {
        colorMode = "value";
        graphMode = "area";
        justifyMode = "center";
        reduceOptions = {
          calcs = [
            "lastNotNull"
          ];
          fields = "";
          values = false;
        };
        textMode = "value";
      };
      targets = [
        {
          expr = "max(pg_stat_activity_max_tx_duration)";
          refId = "A";
        }
      ];
      title = "LONG-RUNNING TRANSACTION";
      type = "stat";
    }
    {
      description = "Rate of temporary data written by each database. Sustained high values may indicate queries spilling to disk.";
      fieldConfig = {
        defaults = {
          color = {
            fixedColor = "#f4b8e4";
            mode = "fixed";
          };
          custom = {
            drawStyle = "line";
            fillOpacity = 18;
            gradientMode = "opacity";
            lineInterpolation = "smooth";
            lineWidth = 2;
            showPoints = "never";
            spanNulls = false;
          };
          min = 0;
          unit = "Bps";
        };
        overrides = [ ];
      };
      gridPos = {
        h = 5;
        w = 12;
        x = 12;
        y = 33;
      };
      id = 14;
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
          expr = "sum by (datname) (rate(pg_stat_database_temp_bytes{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}}";
          refId = "A";
        }
      ];
      title = "TEMPORARY DATA WRITTEN";
      type = "timeseries";
    }
    {
      description = "Transaction commits and rollbacks per second by database.";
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
          unit = "ops";
        };
        overrides = [
          {
            matcher = {
              id = "byRegexp";
              options = ".*commits";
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
              id = "byRegexp";
              options = ".*rollbacks";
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
        ];
      };
      gridPos = {
        h = 9;
        w = 24;
        x = 0;
        y = 38;
      };
      id = 12;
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
          expr = "sum by (datname) (rate(pg_stat_database_xact_commit{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}} commits";
          refId = "A";
        }
        {
          expr = "sum by (datname) (rate(pg_stat_database_xact_rollback{datname!~\"template[01]\"}[5m]))";
          legendFormat = "{{datname}} rollbacks";
          refId = "B";
        }
      ];
      title = "COMMITS & ROLLBACKS";
      type = "timeseries";
    }
  ];
  refresh = "30s";
  schemaVersion = 41;
  style = "dark";
  tags = [
    "database"
  ];
  time = {
    from = "now-6h";
    to = "now";
  };
  timezone = "browser";
  title = "PostgreSQL Overview";
  uid = "postgresql-overview";
  version = 8;
}
