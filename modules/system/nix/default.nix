{ ... }:
{
  flake.nixosModules.nix =
    {
      inputs,
      ...
    }:
    {
      config.nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      config.nix.settings.nix-path = [
        "nixpkgs=${inputs.nixpkgs}"
      ];

      config.nix.registry.nixpkgs.flake = inputs.nixpkgs;

      config.services.fast-nix-gc.enable = true;
      config.services.fast-nix-gc.automatic = true;
      config.services.fast-nix-gc.dates = "weekly";
      config.services.fast-nix-gc.deleteOlderThan = "30d";

      config.services.fast-nix-optimise.enable = true;
      config.services.fast-nix-optimise.automatic = true;
      config.services.fast-nix-optimise.dates = "weekly";

      config.nixpkgs.config.allowUnfree = true;

      config.environment.variables.NIXPKGS_ALLOW_UNFREE = "1";
    };
}
