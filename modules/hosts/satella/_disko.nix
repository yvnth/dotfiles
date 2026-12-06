{
  disko.devices.disk.main.type = "disk";
  disko.devices.disk.main.device = "/dev/nvme0n1";

  disko.devices.disk.main.content.type = "gpt";

  disko.devices.disk.main.content.partitions.ESP.size = "1G";
  disko.devices.disk.main.content.partitions.ESP.type = "EF00";
  disko.devices.disk.main.content.partitions.ESP.content.type = "filesystem";
  disko.devices.disk.main.content.partitions.ESP.content.format = "vfat";
  disko.devices.disk.main.content.partitions.ESP.content.mountpoint = "/boot";
  disko.devices.disk.main.content.partitions.ESP.content.mountOptions = [ "umask=0077" ];

  disko.devices.disk.main.content.partitions.luks.size = "100%";
  disko.devices.disk.main.content.partitions.luks.content.type = "luks";
  disko.devices.disk.main.content.partitions.luks.content.name = "cryptroot";
  disko.devices.disk.main.content.partitions.luks.content.settings.allowDiscards = true;

  disko.devices.disk.main.content.partitions.luks.content.content.type = "btrfs";
  disko.devices.disk.main.content.partitions.luks.content.content.extraArgs = [ "-f" ];

  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/root".mountpoint = "/";
  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/root".mountOptions = [
    "compress=zstd"
    "noatime"
  ];

  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/home".mountpoint =
    "/home";
  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/home".mountOptions = [
    "compress=zstd"
    "noatime"
  ];

  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/nix".mountpoint =
    "/nix";
  disko.devices.disk.main.content.partitions.luks.content.content.subvolumes."/nix".mountOptions = [
    "compress=zstd"
    "noatime"
  ];
}
