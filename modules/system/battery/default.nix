{ ... }:
{
  flake.nixosModules.battery =
    { ... }:
    {
      config.services.thermald.enable = true;

      config.services.tlp.enable = true;

      config.services.tlp.settings.CPU_BOOST_ON_AC = 1;
      config.services.tlp.settings.CPU_BOOST_ON_BAT = 0;

      config.services.tlp.settings.CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      config.services.tlp.settings.CPU_ENERGY_PERF_POLICY_ON_BAT = "power";

      config.services.tlp.settings.CPU_SCALING_GOVERNOR_ON_AC = "performance";
      config.services.tlp.settings.CPU_SCALING_GOVERNOR_ON_BAT = "powersave";

      config.services.tlp.settings.DISK_DEVICES = "nvme0n1";

      config.services.tlp.settings.PCIE_ASPM_ON_AC = "default";
      config.services.tlp.settings.PCIE_ASPM_ON_BAT = "powersupersave";

      config.services.tlp.settings.RUNTIME_PM_ON_AC = "auto";
      config.services.tlp.settings.RUNTIME_PM_ON_BAT = "auto";

      config.services.tlp.settings.USB_AUTOSUSPEND = 1;

      config.services.tlp.settings.WIFI_PWR_ON_AC = "off";
      config.services.tlp.settings.WIFI_PWR_ON_BAT = "on";

      config.services.power-profiles-daemon.enable = false;
      config.services.upower.enable = true;
    };
}
