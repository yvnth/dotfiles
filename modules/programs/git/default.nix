{ ... }:
{
  flake.nixosModules.git =
    { ... }:
    {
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

          core.editor = "nvim";

          commit.gpgsign = true;
          gpg.format = "openpgp";
        };
      };
    };
}
