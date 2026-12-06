{ self, ... }:
{
  flake.nixosModules.lazydocker =
    {
      pkgs,
      ...
    }:
    {
      config.environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.lazydocker ];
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

        settings.gui.border = "single";
        settings.gui.theme.activeBorderColor = [
          "#f4b8e4"
          "bold"
        ];
        settings.gui.theme.inactiveBorderColor = [ "#626880" ];
        settings.gui.theme.searchingActiveBorderColor = [ "#e5c890" ];
        settings.gui.theme.optionsTextColor = [ "#c6d0f5" ];
        settings.gui.theme.selectedLineBgColor = [ "#414559" ];
        settings.gui.theme.cherryPickedCommitBgColor = [ "#51576d" ];
        settings.gui.theme.cherryPickedCommitFgColor = [ "#f4b8e4" ];
        settings.gui.theme.unstagedChangesColor = [ "#e78284" ];
        settings.gui.theme.defaultFgColor = [ "#c6d0f5" ];

        constructFiles.config.relPath = "lazydocker/config.yml";
        constructFiles.config.content = builtins.toJSON config.settings;

        env.CONFIG_DIR = "${placeholder config.outputName}/lazydocker";
      };
    };
}
