{ self, ... }:
{
  flake.nixosModules.zathura =
    {
      pkgs,
      ...
    }:
    {
      config = {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.zathura ];
      };
    };

  flake.wrappers.zathura =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.zathura ];

      settings.adjust-open = "best-fit";
      settings.completion-bg = "#414559";
      settings.completion-fg = "#c6d0f5";
      settings.completion-highlight-bg = "#f4b8e4";
      settings.completion-highlight-fg = "#303446";
      settings.default-bg = "#303446";
      settings.default-fg = "#c6d0f5";
      settings.font = "JetBrainsMono Nerd Font 15";
      settings.guioptions = "";
      settings.highlight-active-color = "#f4b8e4";
      settings.highlight-color = "#e5c890";
      settings.inputbar-bg = "#292c3c";
      settings.inputbar-fg = "#c6d0f5";
      settings.notification-bg = "#a6d189";
      settings.notification-error-bg = "#e78284";
      settings.notification-error-fg = "#303446";
      settings.notification-fg = "#303446";
      settings.notification-warning-bg = "#ef9f76";
      settings.notification-warning-fg = "#303446";
      settings.pages-per-row = 1;
      settings.recolor = true;
      settings.recolor-darkcolor = "#c6d0f5";
      settings.recolor-keephue = true;
      settings.recolor-lightcolor = "#303446";
      settings.recolor-reverse-video = true;
      settings.render-loading = false;
      settings.scroll-full-overlap = 0.01;
      settings.scroll-page-aware = true;
      settings.scroll-step = 50;
      settings.selection-clipboard = "clipboard";
      settings.statusbar-bg = "#292c3c";
      settings.statusbar-fg = "#c6d0f5";
      settings.zoom-min = 10;
    };
}
