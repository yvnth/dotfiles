{
  description = "yvnth's nixos config";

  inputs.betterfox.url = "github:yokoffing/Betterfox";
  inputs.betterfox.flake = false;

  inputs.copyparty.url = "github:9001/copyparty/v1.20.28";
  inputs.copyparty.flake = false;

  inputs.disko.url = "github:nix-community/disko";
  inputs.disko.inputs.nixpkgs.follows = "nixpkgs";

  inputs.fast-nix-gc.url = "github:Mic92/fast-nix-gc";
  inputs.fast-nix-gc.inputs.nixpkgs.follows = "nixpkgs";

  inputs.flake-parts.url = "github:hercules-ci/flake-parts";
  inputs.flake-parts.inputs.nixpkgs-lib.follows = "nixpkgs";

  inputs.hjem.url = "github:feel-co/hjem";
  inputs.hjem.inputs.nixpkgs.follows = "nixpkgs";

  inputs.import-tree.url = "github:denful/import-tree";

  inputs.lanzaboote.url = "github:nix-community/lanzaboote/v1.2.0";
  inputs.lanzaboote.inputs.nixpkgs.follows = "nixpkgs";

  inputs.nix-flatpak.url = "github:gmodena/nix-flatpak/latest";

  inputs.nixcord.url = "github:4evy/nixcord";
  inputs.nixcord.inputs.nixpkgs.follows = "nixpkgs";
  inputs.nixcord.inputs.nixpkgs-packages.follows = "nixpkgs";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  inputs.nixpkgs-stable.url = "github:NixOS/nixpkgs/nixos-26.11";

  inputs.nvim.url = "github:yvnth/nvim";
  inputs.nvim.inputs.nixpkgs.follows = "nixpkgs";

  inputs.sops-nix.url = "github:Mic92/sops-nix";
  inputs.sops-nix.inputs.nixpkgs.follows = "nixpkgs";

  inputs.spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  inputs.spicetify-nix.inputs.nixpkgs.follows = "nixpkgs";

  inputs.stylix.url = "github:nix-community/stylix";
  inputs.stylix.inputs.nixpkgs.follows = "nixpkgs";

  inputs.treefmt-nix.url = "github:numtide/treefmt-nix";
  inputs.treefmt-nix.inputs.nixpkgs.follows = "nixpkgs";

  inputs.wrappers.url = "github:nix-community/nix-wrapper-modules";
  inputs.wrappers.inputs.nixpkgs.follows = "nixpkgs";

  inputs.yvnth-nur.url = "github:yvnth/nur-packages";
  inputs.yvnth-nur.inputs.nixpkgs.follows = "nixpkgs";

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./modules);
}
