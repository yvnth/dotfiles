{ ... }:
{
  flake.nixosModules.echidna-packages =
    { pkgs, inputs, ... }:
    {
      environment.systemPackages = with pkgs; [
        btop
        claude-code
        inputs.nvix.packages.${pkgs.stdenv.hostPlatform.system}.default
      ];
    };
}
