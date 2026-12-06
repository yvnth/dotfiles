{ inputs, ... }:
{
  flake.nixosModules.equibop =
    { ... }:
    let
      theme = "https://catppuccin.github.io/discord/dist/catppuccin-frappe-pink.theme.css";
    in
    {
      imports = [ inputs.nixcord.nixosModules.nixcord ];

      hjem.users.yvnth.xdg.config.files."equibop".type = "directory";
      hjem.users.yvnth.xdg.config.files."equibop/settings".type = "directory";

      programs.nixcord.enable = true;
      programs.nixcord.user = "yvnth";

      programs.nixcord.equibop.enable = true;
      programs.nixcord.equibop.settings.discordBranch = "stable";
      programs.nixcord.equibop.settings.arRPC = true;
      programs.nixcord.equibop.settings.audio.audioGainControl = false;
      programs.nixcord.equibop.settings.splashColor = "rgb(198, 208, 245)";
      programs.nixcord.equibop.settings.splashBackground = "rgb(48, 52, 70)";

      programs.nixcord.config.themeLinks = [ theme ];
      programs.nixcord.config.enabledThemeLinks = [ theme ];

      programs.nixcord.config.plugins.alwaysAnimate.enable = true;
      programs.nixcord.config.plugins.alwaysTrust.enable = true;
      programs.nixcord.config.plugins.callTimer.enable = true;
      programs.nixcord.config.plugins.clearUrls.enable = true;
      programs.nixcord.config.plugins.crashHandler.enable = true;
      programs.nixcord.config.plugins.decor.enable = true;
      programs.nixcord.config.plugins.fakeNitro.enable = true;
      programs.nixcord.config.plugins.fakeProfileThemes.enable = true;
      programs.nixcord.config.plugins.gameActivityToggle.enable = true;
      programs.nixcord.config.plugins.imageZoom.enable = true;
      programs.nixcord.config.plugins.memberCount.enable = true;
      programs.nixcord.config.plugins.messageLogger.enable = true;
      programs.nixcord.config.plugins.openInApp.enable = true;
      programs.nixcord.config.plugins.permissionsViewer.enable = true;
      programs.nixcord.config.plugins.readAllNotificationsButton.enable = true;
      programs.nixcord.config.plugins.serverInfo.enable = true;
      programs.nixcord.config.plugins.showHiddenChannels.enable = true;
      programs.nixcord.config.plugins.showHiddenThings.enable = true;
      programs.nixcord.config.plugins.volumeBooster.enable = true;
      programs.nixcord.config.plugins.webKeybinds.enable = true;
      programs.nixcord.config.plugins.webScreenShareFixes.enable = true;
      programs.nixcord.config.plugins.whoReacted.enable = true;
    };
}
