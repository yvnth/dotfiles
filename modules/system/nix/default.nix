{ ... }:
{
  flake.nixosModules.nix =
    {
      inputs,
      ...
    }:
    {
      config = {
        nix = {
          settings = {
            experimental-features = [
              "nix-command"
              "flakes"
            ];

            nix-path = [
              "nixpkgs=${inputs.nixpkgs}"
            ];
          };

          registry.nixpkgs.flake = inputs.nixpkgs;
        };

        services = {
          fast-nix-gc = {
            enable = true;
            automatic = true;
            dates = "weekly";
            deleteOlderThan = "30d";
          };

          fast-nix-optimise = {
            enable = true;
            automatic = true;
            dates = "weekly";
          };
        };

        nixpkgs.config.allowUnfree = true;

        environment.variables.NIXPKGS_ALLOW_UNFREE = "1";
      };
    };
}
