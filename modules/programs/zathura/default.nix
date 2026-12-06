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

      settings = {
        adjust-open = "best-fit";
        completion-bg = "#414559";
        completion-fg = "#c6d0f5";
        completion-highlight-bg = "#f4b8e4";
        completion-highlight-fg = "#303446";
        default-bg = "#303446";
        default-fg = "#c6d0f5";
        font = "JetBrainsMono Nerd Font 15";
        guioptions = "";
        highlight-active-color = "#f4b8e4";
        highlight-color = "#e5c890";
        inputbar-bg = "#292c3c";
        inputbar-fg = "#c6d0f5";
        notification-bg = "#a6d189";
        notification-error-bg = "#e78284";
        notification-error-fg = "#303446";
        notification-fg = "#303446";
        notification-warning-bg = "#ef9f76";
        notification-warning-fg = "#303446";
        pages-per-row = 1;
        recolor = true;
        recolor-darkcolor = "#c6d0f5";
        recolor-keephue = true;
        recolor-lightcolor = "#303446";
        recolor-reverse-video = true;
        render-loading = false;
        scroll-full-overlap = 0.01;
        scroll-page-aware = true;
        scroll-step = 50;
        selection-clipboard = "clipboard";
        statusbar-bg = "#292c3c";
        statusbar-fg = "#c6d0f5";
        zoom-min = 10;
      };
    };
}
