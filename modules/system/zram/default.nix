{ ... }:
{
  flake.nixosModules.zram =
    { ... }:
    {
      config = {
        zramSwap = {
          enable = true;
          algorithm = "zstd";
          memoryPercent = 50;
          priority = 100;
        };
      };
    };
}
