{ self, ... }:
{
  flake.nixosModules.waybar =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.waybar ];
    };

  flake.wrappers.waybar =
    { wlib, pkgs, ... }:
    {
      imports = [ wlib.wrapperModules.waybar ];

      settings = {
        backlight = {
          device = "intel_backlight";
          format = "󰃠 {percent}%";
        };
        battery = {
          format = "{icon} {capacity}%";
          format-charging = "󰂄 {capacity}%";
          format-full = "󰁹 {capacity}%";
          format-icons = [
            "󰁺"
            "󰁻"
            "󰁼"
            "󰁽"
            "󰁾"
            "󰁿"
            "󰂀"
            "󰂁"
            "󰂂"
            "󰁹"
          ];
          format-plugged = "󰂄 {capacity}%";
          interval = 3;
          states = {
            critical = 10;
            good = 95;
            warning = 30;
          };
          tooltip-format = "{capacity}%";
        };
        "clock#date" = {
          format = "{:%d/%m/%Y}";
          interval = 60;
          tooltip = false;
        };
        "clock#time" = {
          format = "{:%H:%M:%S}";
          interval = 1;
          tooltip = false;
        };
        cpu = {
          format = "󰾆 {usage:2}%";
          interval = 2;
        };
        "custom/notifications" = {
          format = "󰂚";
          on-click = "swaync-client -t";
        };
        exclusive = true;
        "hyprland/workspaces" = {
          all-outputs = true;
          format = "{icon}";
          format-icons = {
            "1" = "一";
            "10" = "十";
            "2" = "二";
            "3" = "三";
            "4" = "四";
            "5" = "五";
            "6" = "六";
            "7" = "七";
            "8" = "八";
            "9" = "九";
          };
          on-click = "activate";
          show-special = false;
        };
        layer = "top";
        memory = {
          format = " {percentage:2}%";
          interval = 2;
        };
        modules-center = [
          "hyprland/workspaces"
        ];
        modules-left = [
          "clock#time"
          "clock#date"
          "cpu"
          "memory"
        ];
        modules-right = [
          "battery"
          "pulseaudio"
          "backlight"
          "network"
          "custom/notifications"
          "tray"
        ];
        network = {
          format-disconnected = "";
          format-ethernet = " {ipaddr}";
          format-wifi = " {essid}";
          interval = 5;
        };
        position = "top";
        pulseaudio = {
          format = "{icon} {volume}%";
          format-icons = {
            default = [
              ""
              ""
              ""
            ];
          };
          format-muted = "";
          on-click = "pavucontrol";
        };
        tray = {
          spacing = 4;
        };
      };

      "style.css".path = pkgs.writeText "waybar-style.css" ''
        @define-color pink #f4b8e4;
        @define-color text #c6d0f5;
        @define-color bg #303446;

        * {
          font-family: "JetBrainsMono Nerd Font Propo";
          font-size: 18px;
          font-weight: 600;
          border: none;
          min-height: 0;
        }

        window#waybar {
          background: @bg;
          color: @text;
          margin: 0;
          padding: 0;
          border-radius: 0;
        }

        .modules-left,
        .modules-center,
        .modules-right {
          background: @bg;
          padding: 0;
          margin: 0;
        }

        #workspaces,
        #layout {
          background: @bg;
          margin: 0;
          padding: 0;
        }

        #workspaces button {
          background: @bg;
          color: alpha(@pink, 0.6);
          padding: 2px 8px;
          margin: 0;
          border-radius: 0;
          transition: all 0.2s ease;
        }

        #workspaces button.hidden {
          color: alpha(@pink, 0.35);
        }

        #workspaces button.visible {
          color: @pink;
        }

        #workspaces button.active {
          background: @pink;
          color: @bg;
        }

        #workspaces button.urgent,
        #workspaces button.overview {
          background: @pink;
          color: @bg;
        }

        #workspaces button:hover {
          background: alpha(@pink, 0.18);
          color: @pink;
        }

        #layout {
          color: @pink;
          padding: 2px 8px;
        }

        #window {
          color: @pink;
          background: @bg;
          padding: 2px 8px;
        }

        window#waybar.empty #window {
          background: none;
          margin: 0;
          padding: 0;
        }

        #language,
        #keymode {
          color: @pink;
          background: @bg;
          padding: 2px 8px;
        }

        #network,
        #memory,
        #cpu,
        #battery,
        #pulseaudio,
        #backlight,
        #clock,
        #tray,
        #disk,
        #custom-launcher,
        #custom-power,
        #custom-notifications {
          background: @bg;
          color: @pink;
          padding: 2px 6px;
          margin: 0;
          border-radius: 0;
          transition: color 0.2s;
        }

        #network.disconnected {
          color: alpha(@pink, 0.4);
        }

        #pulseaudio.muted {
          color: alpha(@pink, 0.5);
        }

        #battery.warning:not(.charging) {
          color: @pink;
        }

        #battery.critical:not(.charging) {
          color: @pink;
          animation: blink 0.5s steps(12) infinite;
        }

        #tray {
          padding-right: 4px;
        }

        #tray>.passive {
          -gtk-icon-effect: dim;
        }

        #tray>.needs-attention {
          -gtk-icon-effect: highlight;
        }

        @keyframes blink {
          to {
            color: alpha(@pink, 0.4);
          }
        }
      '';
    };
}
