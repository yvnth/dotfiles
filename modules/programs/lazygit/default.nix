{ self, ... }:
{
  flake.nixosModules.lazygit =
    {
      pkgs,
      ...
    }:
    {
      config.environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.lazygit ];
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

      config.package = pkgs.lazygit;

      config.settings.gui.border = "single";
      config.settings.gui.theme.activeBorderColor = [
        "#f4b8e4"
        "bold"
      ];
      config.settings.gui.theme.inactiveBorderColor = [ "#626880" ];
      config.settings.gui.theme.searchingActiveBorderColor = [ "#e5c890" ];
      config.settings.gui.theme.optionsTextColor = [ "#c6d0f5" ];
      config.settings.gui.theme.selectedLineBgColor = [ "#414559" ];
      config.settings.gui.theme.cherryPickedCommitBgColor = [ "#51576d" ];
      config.settings.gui.theme.cherryPickedCommitFgColor = [ "#f4b8e4" ];
      config.settings.gui.theme.unstagedChangesColor = [ "#e78284" ];
      config.settings.gui.theme.defaultFgColor = [ "#c6d0f5" ];

      config.constructFiles.config.relPath = "lazygit/config.yml";
      config.constructFiles.config.content = builtins.toJSON config.settings;

      config.env.LG_CONFIG_FILE = config.constructFiles.config.path;
    };
}
