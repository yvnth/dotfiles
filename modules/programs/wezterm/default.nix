{ self, ... }:
{
  flake.nixosModules.wezterm =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.wezterm ];
    };

  flake.wrappers.wezterm =
    { wlib, lib, ... }:
    {
      imports = [ wlib.wrapperModules.wezterm ];

      luaInfo.term = "xterm-256color";
      luaInfo.font = lib.generators.mkLuaInline (
        "wezterm.font_with_fallback("
        + lib.generators.toLua { } [
          {
            family = "JetBrainsMono Nerd Font";
            weight = "Regular";
          }
          { family = "Noto Sans Tamil"; }
          { family = "Noto Sans CJK JP"; }
        ]
        + ")"
      );
      luaInfo.font_size = 18.0;
      luaInfo.line_height = 1.0;
      luaInfo.harfbuzz_features = [
        "calt=0"
        "clig=0"
        "liga=0"
      ];
      luaInfo.enable_tab_bar = false;
      luaInfo.window_close_confirmation = "NeverPrompt";
      luaInfo.adjust_window_size_when_changing_font_size = false;
      luaInfo.window_background_opacity = 1.00;
      luaInfo.window_padding.left = 10;
      luaInfo.window_padding.right = 10;
      luaInfo.window_padding.top = 10;
      luaInfo.window_padding.bottom = 10;
      luaInfo.default_cursor_style = "SteadyBlock";
      luaInfo.cursor_blink_rate = 0;
      luaInfo.hide_mouse_cursor_when_typing = false;
      luaInfo.scrollback_lines = 10000;
      luaInfo.colors.foreground = "#c6d0f5";
      luaInfo.colors.background = "#303446";
      luaInfo.colors.cursor_bg = "#f2d5cf";
      luaInfo.colors.cursor_fg = "#232634";
      luaInfo.colors.cursor_border = "#f2d5cf";
      luaInfo.colors.selection_fg = "#c6d0f5";
      luaInfo.colors.selection_bg = "#414559";
      luaInfo.colors.scrollbar_thumb = "#9399b2";
      luaInfo.colors.split = "#6c7086";
      luaInfo.colors.ansi = [
        "#51576d"
        "#e78284"
        "#a6d189"
        "#e5c890"
        "#f4b8e4"
        "#f4b8e4"
        "#81c8be"
        "#b5bfe2"
      ];
      luaInfo.colors.brights = [
        "#626880"
        "#e78284"
        "#a6d189"
        "#e5c890"
        "#f4b8e4"
        "#f4b8e4"
        "#81c8be"
        "#a5adce"
      ];
    };
}
