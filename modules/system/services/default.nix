{ ... }:
{
  flake.nixosModules.services =
    { ... }:
    {
      config.services.acpid.enable = true;
      config.services.blueman.enable = true;
      config.services.btrfs.autoScrub.enable = true;
      config.services.btrfs.autoScrub.interval = "monthly";
      config.services.earlyoom.enable = true;
      config.services.fwupd.enable = true;
      config.services.gvfs.enable = true;
      config.services.printing.enable = true;

      config.security.polkit.enable = true;
    };
}
