{ ... }:
{
  flake.nixosModules.gaming =
    {
      pkgs,
      ...
    }:
    {
      config.programs.steam.enable = true;

      config.programs.steam.remotePlay.openFirewall = true;
      config.programs.steam.dedicatedServer.openFirewall = true;
      config.programs.steam.localNetworkGameTransfers.openFirewall = true;

      config.programs.steam.extraCompatPackages = with pkgs; [
        proton-ge-bin
      ];

      config.programs.gamemode.enable = true;
      config.programs.gamemode.enableRenice = true;

      config.programs.gamescope.enable = true;

      config.environment.systemPackages = with pkgs; [
        epic-games-launcher
        heroic
        mangohud
      ];
    };
}
