{ ... }:
{
  flake.nixosModules.lanzaboote =
    {
      lib,
      pkgs,
      ...
    }:
    {
      config.boot.loader.systemd-boot.enable = lib.mkForce false;
      config.boot.loader.efi.canTouchEfiVariables = true;

      config.boot.lanzaboote.enable = true;
      config.boot.lanzaboote.pkiBundle = "/var/lib/sbctl";
      config.boot.lanzaboote.autoGenerateKeys.enable = true;
      config.boot.lanzaboote.autoEnrollKeys.enable = true;

      config.environment.systemPackages = [ pkgs.sbctl ];
    };
}
