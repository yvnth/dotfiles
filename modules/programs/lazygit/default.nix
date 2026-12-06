{ self, ... }:
{
  flake.nixosModules.lazygit =
    {
      pkgs,
      ...
    }:
    {
      config = {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.lazygit ];
      };
    };

  flake.wrappers.lazygit =
    {
      wlib,
      lib,
      pkgs,
      config,
      ...
    }:
    {
      imports = [ wlib.modules.default ];

      options.settings = lib.mkOption {
        type = lib.types.attrsOf lib.types.anything;
        default = { };
        description = "Contents of the lazygit config (YAML, written as JSON).";
      };

      config = {
        package = pkgs.lazygit;

        settings.gui = {
          border = "single";
          theme = {
            activeBorderColor = [
              "#f4b8e4"
              "bold"
            ];
            inactiveBorderColor = [ "#626880" ];
            searchingActiveBorderColor = [ "#e5c890" ];
            optionsTextColor = [ "#c6d0f5" ];
            selectedLineBgColor = [ "#414559" ];
            cherryPickedCommitBgColor = [ "#51576d" ];
            cherryPickedCommitFgColor = [ "#f4b8e4" ];
            unstagedChangesColor = [ "#e78284" ];
            defaultFgColor = [ "#c6d0f5" ];
          };
        };

        constructFiles.config = {
          relPath = "lazygit/config.yml";
          content = builtins.toJSON config.settings;
        };

        env.LG_CONFIG_FILE = config.constructFiles.config.path;
      };
    };
}
