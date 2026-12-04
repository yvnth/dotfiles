{ self, ... }:
{
  flake.nixosModules.wezterm =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.wezterm ];
    };

  flake.wrappers.wezterm =
    {
      wlib,
      lib,
      pkgs,
      ...
    }:
    let
      fonts = pkgs.runCommand "wezterm-fonts" { } ''
        mkdir -p $out
        cp ${pkgs.nerd-fonts.jetbrains-mono}/share/fonts/truetype/NerdFonts/JetBrainsMono/JetBrainsMonoNerdFont-{Regular,Bold,Italic,BoldItalic}.ttf $out/
        cp ${pkgs.noto-fonts}/share/fonts/noto/NotoSansTamil.ttf $out/
        cp ${pkgs.noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc $out/
      '';
    in
    {
      imports = [ wlib.wrapperModules.wezterm ];

      luaInfo = {
        term = "xterm-256color";

        font_dirs = [ "${fonts}" ];

        font = lib.generators.mkLuaInline (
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

        font_size = 18.0;
        line_height = 1.0;
        harfbuzz_features = [
          "calt=0"
          "clig=0"
          "liga=0"
        ];

        enable_tab_bar = false;
        window_close_confirmation = "NeverPrompt";
        adjust_window_size_when_changing_font_size = false;
        window_background_opacity = 1.00;

        window_padding = {
          left = 10;
          right = 10;
          top = 10;
          bottom = 10;
        };

        default_cursor_style = "SteadyBlock";
        cursor_blink_rate = 0;
        hide_mouse_cursor_when_typing = false;
        scrollback_lines = 10000;

        colors = {
          foreground = "#c6d0f5";
          background = "#303446";

          cursor_bg = "#f2d5cf";
          cursor_fg = "#232634";
          cursor_border = "#f2d5cf";

          selection_fg = "#c6d0f5";
          selection_bg = "#414559";

          scrollbar_thumb = "#9399b2";
          split = "#6c7086";

          ansi = [
            "#51576d"
            "#e78284"
            "#a6d189"
            "#e5c890"
            "#f4b8e4"
            "#f4b8e4"
            "#81c8be"
            "#b5bfe2"
          ];

          brights = [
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
      };
    };
}
