{ ... }:
{
  flake.nixosModules.nvidia-intel =
    {
      config,
      pkgs,
      ...
    }:
    {
      config.boot.kernelParams = [
        "nvidia-drm.modeset=1"
        "nvidia-drm.fbdev=1"
      ];

      config.environment.sessionVariables.NIXOS_OZONE_WL = "1";
      config.environment.sessionVariables.ELECTRON_OZONE_PLATFORM_HINT = "auto";
      config.environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";

      config.hardware.graphics.enable = true;
      config.hardware.graphics.enable32Bit = true;
      config.hardware.graphics.extraPackages = with pkgs; [
        intel-media-driver
        intel-compute-runtime
      ];

      config.hardware.nvidia.open = true;
      config.hardware.nvidia.modesetting.enable = true;
      config.hardware.nvidia.nvidiaSettings = true;
      config.hardware.nvidia.nvidiaPersistenced = false;
      config.hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.latest;
      config.hardware.nvidia.powerManagement.enable = true;
      config.hardware.nvidia.powerManagement.finegrained = true;
      config.hardware.nvidia.prime.intelBusId = "PCI:0:2:0";
      config.hardware.nvidia.prime.nvidiaBusId = "PCI:1:0:0";
      config.hardware.nvidia.prime.offload.enable = true;
      config.hardware.nvidia.prime.offload.enableOffloadCmd = true;

      config.services.xserver.videoDrivers = [ "nvidia" ];
    };
}
