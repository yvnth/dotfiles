{ ... }:
{
  flake.nixosModules.services =
    { ... }:
    {
      config = {
        services = {
          acpid.enable = true;
          blueman.enable = true;

          btrfs.autoScrub = {
            enable = true;
            interval = "monthly";
          };

          earlyoom.enable = true;

          fwupd.enable = true;
          gvfs.enable = true;
          printing.enable = true;
          tailscale.enable = true;
        };

        security = {
          polkit.enable = true;
        };
      };
    };
}
