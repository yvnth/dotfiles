{ self, ... }:
{
  flake.nixosModules.lazydocker =
    {
      pkgs,
      ...
    }:
    {
      config = {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.lazydocker ];
      };
    };

  flake.wrappers.lazydocker =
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
        description = "Contents of the lazydocker config (YAML, written as JSON).";
      };

      config = {
        package = pkgs.lazydocker;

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
          relPath = "lazydocker/config.yml";
          content = builtins.toJSON config.settings;
        };

        env.CONFIG_DIR = "${placeholder config.outputName}/lazydocker";
      };
    };
}
