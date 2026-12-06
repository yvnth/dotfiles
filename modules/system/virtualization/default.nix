{ ... }:
{
  flake.nixosModules.virtualization =
    { ... }:
    {
      config.virtualisation.docker.enable = true;
      config.virtualisation.libvirtd.enable = true;

      config.programs.virt-manager.enable = true;
    };
}
