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

      settings.backlight.device = "intel_backlight";
      settings.backlight.format = "󰃠 {percent}%";
      settings.battery.format = "{icon} {capacity}%";
      settings.battery.format-charging = "󰂄 {capacity}%";
      settings.battery.format-full = "󰁹 {capacity}%";
      settings.battery.format-icons = [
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
      settings.battery.format-plugged = "󰂄 {capacity}%";
      settings.battery.interval = 3;
      settings.battery.states.critical = 10;
      settings.battery.states.good = 95;
      settings.battery.states.warning = 30;
      settings.battery.tooltip-format = "{capacity}%";
      settings."clock#date".format = "{:%d/%m/%Y}";
      settings."clock#date".interval = 60;
      settings."clock#date".tooltip = false;
      settings."clock#time".format = "{:%H:%M:%S}";
      settings."clock#time".interval = 1;
      settings."clock#time".tooltip = false;
      settings.cpu.format = "󰾆 {usage:2}%";
      settings.cpu.interval = 2;
      settings."custom/notifications".format = "󰂚";
      settings."custom/notifications".on-click = "swaync-client -t";
      settings.exclusive = true;
      settings."hyprland/workspaces".all-outputs = true;
      settings."hyprland/workspaces".format = "{icon}";
      settings."hyprland/workspaces".format-icons."1" = "一";
      settings."hyprland/workspaces".format-icons."10" = "十";
      settings."hyprland/workspaces".format-icons."2" = "二";
      settings."hyprland/workspaces".format-icons."3" = "三";
      settings."hyprland/workspaces".format-icons."4" = "四";
      settings."hyprland/workspaces".format-icons."5" = "五";
      settings."hyprland/workspaces".format-icons."6" = "六";
      settings."hyprland/workspaces".format-icons."7" = "七";
      settings."hyprland/workspaces".format-icons."8" = "八";
      settings."hyprland/workspaces".format-icons."9" = "九";
      settings."hyprland/workspaces".on-click = "activate";
      settings."hyprland/workspaces".show-special = false;
      settings.layer = "top";
      settings.memory.format = " {percentage:2}%";
      settings.memory.interval = 2;
      settings.modules-center = [
        "hyprland/workspaces"
      ];
      settings.modules-left = [
        "clock#time"
        "clock#date"
        "cpu"
        "memory"
      ];
      settings.modules-right = [
        "battery"
        "pulseaudio"
        "backlight"
        "network"
        "custom/notifications"
        "tray"
      ];
      settings.network.format-disconnected = "";
      settings.network.format-ethernet = " {ipaddr}";
      settings.network.format-wifi = " {essid}";
      settings.network.interval = 5;
      settings.position = "top";
      settings.pulseaudio.format = "{icon} {volume}%";
      settings.pulseaudio.format-icons.default = [
        ""
        ""
        ""
      ];
      settings.pulseaudio.format-muted = "";
      settings.pulseaudio.on-click = "pavucontrol";
      settings.tray.spacing = 4;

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
