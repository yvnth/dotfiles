{ self, ... }:
{
  flake.nixosModules.swaync =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.swaync ];
    };

  flake.wrappers.swaync =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.swaynotificationcenter ];

      settings = {
        control-center-height = -1;
        control-center-layer = "overlay";
        control-center-margin-bottom = 8;
        control-center-margin-left = 8;
        control-center-margin-right = 8;
        control-center-margin-top = 8;
        control-center-positionX = "right";
        control-center-positionY = "top";
        control-center-width = 500;
        cssPriority = "user";
        fit-to-screen = false;
        hide-on-action = true;
        hide-on-clear = true;
        image-visibility = "always";
        keyboard-shortcuts = true;
        layer = "overlay";
        layer-shell = true;
        layer-shell-cover-screen = false;
        notification-body-image-height = 100;
        notification-body-image-width = 200;
        notification-inline-replies = true;
        notification-window-width = 500;
        positionX = "right";
        positionY = "top";
        script-fail-notify = true;
        timeout = 10;
        timeout-critical = 0;
        timeout-low = 5;
        transition-time = 0;
        widget-config = {
          dnd = {
            text = "Do Not Disturb";
          };
          notifications = {
            vexpand = false;
          };
          title = {
            button-text = "Clear All";
            clear-all-button = true;
            text = "Notifications";
          };
        };
        widgets = [
          "title"
          "dnd"
          "notifications"
        ];
      };

      stylesheet = ''
        @define-color pink #f4b8e4;
        @define-color flamingo #eebebe;
        @define-color red #e78284;
        @define-color rosewater #f2d5cf;
        @define-color text #c6d0f5;
        @define-color subtext #a5adce;
        @define-color bg #303446;
        @define-color surface0 #414559;
        @define-color surface1 #51576d;
        @define-color crust #232634;

        :root {
          --border-radius: 0px;
          --cc-bg: @bg;
          --widget-background: @surface0;
          --noti-bg: @surface0;
          --noti-bg-hover: @surface1;
          --noti-bg-focus: @surface1;
          --noti-close-bg: @pink;
          --noti-close-bg-hover: @flamingo;
          --text-color: @text;
          --text-secondary: @subtext;
          --border: 2px solid @pink;
          --padding: 8px;
        }

        * {
          font-family: "JetBrainsMono Nerd Font Propo";
          font-size: 16px;
          font-weight: 600;
          color: @text;
          border-radius: 0;
          box-shadow: none;
        }

        .control-center {
          background: @bg;
          border-radius: 0;
          border-left: 2px solid @pink;
        }

        .control-center-list {
          background: @bg;
        }

        .control-center-list-placeholder {
          padding: 10px;
          color: @subtext;
        }

        .notification-group {
          background: @surface0;
          border-radius: 0;
          padding: 4px;
          margin: 4px 0;
        }

        .notification {
          background: @surface0;
          border-radius: 0;
          padding: 2px;
          min-height: 0;
        }

        .notification.low {
          background: @surface0;
          border: 2px solid @pink;
        }

        .notification.normal {
          background: @surface0;
          border: 2px solid @pink;
        }

        .notification.critical {
          background: @crust;
          border: 2px solid @red;
        }

        .notification.critical .summary,
        .notification.critical .body {
          color: @red;
        }

        .notification.low .summary,
        .notification.low .body {
          color: @pink;
        }

        .notification.normal .summary,
        .notification.normal .body {
          color: @text;
        }

        .notification-content {
          background: transparent;
          padding: 8px 10px;
          border-radius: 0;
        }

        .notification-default-action,
        .notification-action {
          background: transparent;
          border-radius: 0;
          padding: 6px;
        }

        .notification-default-action:hover,
        .notification-action:hover {
          background: @surface1;
        }

        .notification-default-action image {
          margin-right: 10px;
        }

        .notification-default-action .summary {
          font-size: 16px;
          font-weight: 700;
        }

        .notification-default-action .body {
          font-size: 14px;
          color: @subtext;
        }

        .close-button {
          background: @pink;
          color: @bg;
          border-radius: 0;
          padding: 2px 6px;
        }

        .close-button:hover {
          background: @flamingo;
          color: @bg;
        }

        .widgets>.widget {
          background: @surface0;
          border-radius: 0;
          padding: 8px;
          border: 2px solid @pink;
        }

        .widget-title {
          color: @pink;
          background: @surface0;
          border-radius: 0;
          padding: 8px;
          border: 2px solid @pink;
        }

        .widget-title>button {
          background: @pink;
          color: @bg;
          border-radius: 0;
          padding: 4px 10px;
          font-weight: 700;
        }

        .widget-title>button * {
          color: @bg;
        }

        .widget-title>button:hover {
          background: @flamingo;
        }

        .widget-title>button:hover * {
          color: @bg;
        }

        .widget-dnd {
          background: @surface0;
          border-radius: 0;
          border: 2px solid @pink;
          padding: 8px;
        }

        .widget-dnd>switch {
          background: @surface1;
          border-radius: 0;
        }

        .widget-dnd>switch:checked {
          background: @pink;
        }

        .widget-buttons-grid>flowbox>flowboxchild>button {
          background: @surface0;
          border-radius: 0;
          border: 2px solid @pink;
        }

        .widget-buttons-grid>flowbox>flowboxchild>button:hover {
          background: @surface1;
        }

        trough {
          background: @surface1;
          border-radius: 0;
          min-height: 6px;
        }

        highlight {
          background: @pink;
          border-radius: 0;
        }

        scale slider {
          background: @rosewater;
          border-radius: 0;
          min-width: 10px;
          min-height: 10px;
        }
      '';
    };
}
