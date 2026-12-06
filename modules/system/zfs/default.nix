{ ... }:
{
  flake.nixosModules.zfs =
    { config, ... }:
    let
      zfs = "${config.boot.zfs.package}/bin/zfs";
    in
    {
      boot = {
        supportedFilesystems = [ "zfs" ];

        zfs = {
          requestEncryptionCredentials = true;
          forceImportRoot = false;
        };
      };

      services.zfs = {
        autoScrub.enable = true;
        trim.enable = true;

        autoSnapshot = {
          enable = true;
          flags = "-k -p --utc";
          frequent = 0;
          hourly = 24;
          daily = 7;
          weekly = 4;
          monthly = 6;
        };
      };

      systemd.services.zfs-snapshot-dataset-properties = {
        description = "Configure ZFS automatic snapshot properties";
        wantedBy = [ "multi-user.target" ];
        after = [ "zfs-import.target" ];
        before = [
          "zfs-snapshot-hourly.service"
          "zfs-snapshot-daily.service"
          "zfs-snapshot-weekly.service"
          "zfs-snapshot-monthly.service"
        ];
        serviceConfig = {
          Type = "oneshot";
          RemainAfterExit = true;
        };
        script = ''
          ${zfs} set com.sun:auto-snapshot=true zroot/enc/home
          ${zfs} set com.sun:auto-snapshot:frequent=false zroot/enc/home
          ${zfs} set com.sun:auto-snapshot=true zroot/enc/root
          ${zfs} set com.sun:auto-snapshot:frequent=false zroot/enc/root
        '';
      };
    };
}
