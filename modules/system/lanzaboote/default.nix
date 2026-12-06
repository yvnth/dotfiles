{ ... }:
{
  flake.nixosModules.lanzaboote =
    {
      lib,
      pkgs,
      ...
    }:
    {
      config = {
        boot.loader = {
          systemd-boot.enable = lib.mkForce false;
          efi.canTouchEfiVariables = true;
        };

        boot.lanzaboote = {
          enable = true;
          pkiBundle = "/var/lib/sbctl";
          autoGenerateKeys.enable = true;
          autoEnrollKeys.enable = true;
        };

        environment.systemPackages = [ pkgs.sbctl ];
      };
    };
}
