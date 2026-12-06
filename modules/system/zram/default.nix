{ ... }:
{
  flake.nixosModules.zram =
    { ... }:
    {
      config.zramSwap.enable = true;
      config.zramSwap.algorithm = "zstd";
      config.zramSwap.memoryPercent = 50;
      config.zramSwap.priority = 100;
    };
}
