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

      programs.git.enable = true;

      programs.git.config.user.name = "yvnth";
      programs.git.config.user.email = "yashupress@gmail.com";
      programs.git.config.user.signingkey = "D9AAB78D42E14B5C08C0C2BE9012022165D97825";

      programs.git.config.init.defaultBranch = "master";
      programs.git.config.pull.rebase = true;

      programs.git.config.core.editor = "nvim";
      programs.git.config.core.pager = "delta";

      programs.git.config.interactive.diffFilter = "delta --color-only";

      programs.git.config.include.path = "${catppuccinDelta}/catppuccin.gitconfig";

      programs.git.config.delta.features = "catppuccin-frappe";

      programs.git.config.merge.conflictStyle = "zdiff3";

      programs.git.config.diff.algorithm = "histogram";
      programs.git.config.diff.colorMoved = "default";

      programs.git.config.commit.gpgsign = true;
      programs.git.config.gpg.format = "openpgp";
    };
}
