{ inputs, ... }:
{
  flake.nixosModules.equibop =
    { config, ... }:
    let
      home = config.users.users.yvnth.home;
      theme = "https://catppuccin.github.io/discord/dist/catppuccin-frappe-pink.theme.css";
    in
    {
      imports = [ inputs.nixcord.nixosModules.nixcord ];

      systemd.tmpfiles.rules = [
        "d ${home}/.config/equibop 0755 yvnth users -"
        "d ${home}/.config/equibop/settings 0755 yvnth users -"
      ];

      programs.nixcord = {
        enable = true;
        user = "yvnth";
        discord.enable = false;

        equibop = {
          enable = true;
          settings = {
            discordBranch = "stable";
            arRPC = true;
            audio.audioGainControl = false;
            splashColor = "rgb(198, 208, 245)";
            splashBackground = "rgb(48, 52, 70)";
          };
        };

        config = {
          themeLinks = [ theme ];
          enabledThemeLinks = [ theme ];

          plugins = {
            alwaysAnimate.enable = true;
            alwaysTrust.enable = true;
            callTimer.enable = true;
            clearUrls.enable = true;
            crashHandler.enable = true;
            decor.enable = true;
            fakeNitro.enable = true;
            fakeProfileThemes.enable = true;
            gameActivityToggle.enable = true;
            imageZoom.enable = true;
            memberCount.enable = true;
            messageLogger.enable = true;
            openInApp.enable = true;
            permissionsViewer.enable = true;
            readAllNotificationsButton.enable = true;
            serverInfo.enable = true;
            showHiddenChannels.enable = true;
            showHiddenThings.enable = true;
            volumeBooster.enable = true;
            webKeybinds.enable = true;
            webScreenShareFixes.enable = true;
            whoReacted.enable = true;
          };
        };
      };
    };
}
