{ ... }:
{
  flake.nixosModules.git =
    { pkgs, ... }:
    let
      catppuccinDelta = pkgs.fetchFromGitHub {
        owner = "catppuccin";
        repo = "delta";
        rev = "011516f5d14f66b771b3e716f29c77231e008c74";
        hash = "sha256-lztkxX9O41YossvRzpR7tqxMhDNT1Efy2JvkCwtsiXQ=";
      };
    in
    {
      environment.systemPackages = [ pkgs.delta ];

      programs.git = {
        enable = true;

        config = {
          user = {
            name = "yvnth";
            email = "yashupress@gmail.com";
            signingkey = "D9AAB78D42E14B5C08C0C2BE9012022165D97825";
          };

          init.defaultBranch = "master";
          pull.rebase = true;

          core = {
            editor = "nvim";
            pager = "delta";
          };

          interactive.diffFilter = "delta --color-only";

          include.path = "${catppuccinDelta}/catppuccin.gitconfig";

          delta = {
            features = "catppuccin-frappe";
          };

          merge.conflictStyle = "zdiff3";

          diff = {
            algorithm = "histogram";
            colorMoved = "default";
          };

          commit.gpgsign = true;
          gpg.format = "openpgp";
        };
      };
    };
}
