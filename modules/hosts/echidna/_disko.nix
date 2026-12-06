{
  disko.devices.disk.root.type = "disk";
  disko.devices.disk.root.device = "/dev/nvme0n1";

  disko.devices.disk.root.content.type = "gpt";

  disko.devices.disk.root.content.partitions.ESP.size = "1G";
  disko.devices.disk.root.content.partitions.ESP.type = "EF00";
  disko.devices.disk.root.content.partitions.ESP.content.type = "filesystem";
  disko.devices.disk.root.content.partitions.ESP.content.format = "vfat";
  disko.devices.disk.root.content.partitions.ESP.content.mountpoint = "/boot";
  disko.devices.disk.root.content.partitions.ESP.content.mountOptions = [ "umask=0077" ];

  disko.devices.disk.root.content.partitions.zfs.size = "100%";
  disko.devices.disk.root.content.partitions.zfs.content.type = "zfs";
  disko.devices.disk.root.content.partitions.zfs.content.pool = "zroot";

  disko.devices.zpool.zroot.type = "zpool";
  disko.devices.zpool.zroot.options.ashift = "12";

  disko.devices.zpool.zroot.rootFsOptions.mountpoint = "none";
  disko.devices.zpool.zroot.rootFsOptions.compression = "zstd";
  disko.devices.zpool.zroot.rootFsOptions.acltype = "posixacl";
  disko.devices.zpool.zroot.rootFsOptions.xattr = "sa";
  disko.devices.zpool.zroot.rootFsOptions.atime = "off";

  disko.devices.zpool.zroot.datasets."enc".type = "zfs_fs";
  disko.devices.zpool.zroot.datasets."enc".options.mountpoint = "none";
  disko.devices.zpool.zroot.datasets."enc".options.encryption = "aes-256-gcm";
  disko.devices.zpool.zroot.datasets."enc".options.keyformat = "passphrase";
  disko.devices.zpool.zroot.datasets."enc".options.keylocation = "prompt";

  disko.devices.zpool.zroot.datasets."enc/root".type = "zfs_fs";
  disko.devices.zpool.zroot.datasets."enc/root".mountpoint = "/";
  disko.devices.zpool.zroot.datasets."enc/root".options.mountpoint = "legacy";

  disko.devices.zpool.zroot.datasets."enc/nix".type = "zfs_fs";
  disko.devices.zpool.zroot.datasets."enc/nix".mountpoint = "/nix";
  disko.devices.zpool.zroot.datasets."enc/nix".options.mountpoint = "legacy";

  disko.devices.zpool.zroot.datasets."enc/home".type = "zfs_fs";
  disko.devices.zpool.zroot.datasets."enc/home".mountpoint = "/home";
  disko.devices.zpool.zroot.datasets."enc/home".options.mountpoint = "legacy";
}
