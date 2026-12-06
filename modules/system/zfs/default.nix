{ ... }:
{
  flake.nixosModules.zfs =
    { config, ... }:
    let
      zfs = "${config.boot.zfs.package}/bin/zfs";
    in
    {
      boot.supportedFilesystems = [ "zfs" ];
      boot.zfs.requestEncryptionCredentials = true;
      boot.zfs.forceImportRoot = false;

      services.zfs.autoScrub.enable = true;
      services.zfs.trim.enable = true;
      services.zfs.autoSnapshot.enable = true;
      services.zfs.autoSnapshot.flags = "-k -p --utc";
      services.zfs.autoSnapshot.frequent = 0;
      services.zfs.autoSnapshot.hourly = 24;
      services.zfs.autoSnapshot.daily = 7;
      services.zfs.autoSnapshot.weekly = 4;
      services.zfs.autoSnapshot.monthly = 6;

      systemd.services.zfs-snapshot-dataset-properties.description = "Configure ZFS automatic snapshot properties";
      systemd.services.zfs-snapshot-dataset-properties.wantedBy = [ "multi-user.target" ];
      systemd.services.zfs-snapshot-dataset-properties.after = [ "zfs-import.target" ];
      systemd.services.zfs-snapshot-dataset-properties.before = [
        "zfs-snapshot-hourly.service"
        "zfs-snapshot-daily.service"
        "zfs-snapshot-weekly.service"
        "zfs-snapshot-monthly.service"
      ];
      systemd.services.zfs-snapshot-dataset-properties.serviceConfig.Type = "oneshot";
      systemd.services.zfs-snapshot-dataset-properties.serviceConfig.RemainAfterExit = true;
      systemd.services.zfs-snapshot-dataset-properties.script = ''
        ${zfs} set com.sun:auto-snapshot=true zroot/enc/home
        ${zfs} set com.sun:auto-snapshot:frequent=false zroot/enc/home
        ${zfs} set com.sun:auto-snapshot=true zroot/enc/root
        ${zfs} set com.sun:auto-snapshot:frequent=false zroot/enc/root
      '';
    };
}
