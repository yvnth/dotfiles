{ ... }:
{
  flake.nixosModules.echidna-packages =
    { pkgs, inputs, ... }:
    {
      environment.systemPackages = with pkgs; [
        inputs.nvim.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
