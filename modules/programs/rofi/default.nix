{ self, ... }:
{
  flake.nixosModules.rofi =
    {
      pkgs,
      ...
    }:
    {
      config = {
        environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.rofi ];
      };
    };

  flake.wrappers.rofi =
    { wlib, ... }:
    let
      lit = value: {
        _type = "literal";
        inherit value;
      };

      base = lit "#303446";
      mantle = lit "#292c3c";
      text = lit "#c6d0f5";
      accent = lit "#f4b8e4";
      ref = name: lit "@${name}";
      flat = {
        border-radius = lit "0";
      };
    in
    {
      imports = [ wlib.wrapperModules.rofi ];

      settings = {
        modi = "window,drun,ssh,combi";
        font = "JetBrainsMono Nerd Font 13";
        combi-modi = "window,drun,ssh";
        show-icons = true;
        icon-theme = "Papirus";
        drun-icon-theme = "Papirus";
        display-drun = "󱄅 run ";
      };

      theme = {
        "*" = {
          background-color = base;
          border-color = accent;
          text-color = text;
          font = "JetBrainsMono Nerd Font 13";
          prompt-font = "JetBrainsMono Nerd Font Bold 13";
          prompt-background = accent;
          prompt-foreground = base;
          prompt-padding = lit "4px";
          alternate-normal-background = mantle;
          alternate-normal-foreground = ref "text-color";
          selected-normal-background = accent;
          selected-normal-foreground = base;
          spacing = lit "3";
        };

        "#window" = flat // {
          border = lit "2";
          padding = lit "5";
        };

        "#mainbox" = flat // {
          border = lit "0";
          padding = lit "0";
        };

        "#message" = flat // {
          border = lit "1px dash 0px 0px";
          padding = lit "1px";
        };

        "#listview" = flat // {
          fixed-height = lit "0";
          border = lit "2px solid 0px 0px";
          border-color = mantle;
          spacing = lit "2px";
          scrollbar = true;
          padding = lit "2px 0px 0px";
        };

        "#element" = flat // {
          border = lit "0";
          padding = lit "3px";
        };

        "#element.selected.normal" = flat // {
          background-color = ref "selected-normal-background";
          text-color = ref "selected-normal-foreground";
        };

        "#element.alternate.normal" = flat // {
          background-color = ref "alternate-normal-background";
          text-color = ref "alternate-normal-foreground";
        };

        "#scrollbar" = flat // {
          width = lit "0px";
          border = lit "0";
          handle-width = lit "0px";
          padding = lit "0";
        };

        "#sidebar" = flat // {
          border = lit "2px dash 0px 0px";
        };

        "#button.selected" = flat // {
          background-color = ref "selected-normal-background";
          text-color = ref "selected-normal-foreground";
        };

        "#inputbar" = flat // {
          spacing = lit "0";
          padding = lit "1px";
        };

        "#case-indicator" = flat // {
          spacing = lit "0";
        };

        "#entry" = flat // {
          padding = lit "4px 4px";
          expand = false;
          width = lit "10em";
        };

        "#prompt" = flat // {
          padding = ref "prompt-padding";
          background-color = ref "prompt-background";
          text-color = ref "prompt-foreground";
          font = ref "prompt-font";
        };

        "element-text" = flat // {
          background-color = lit "inherit";
          text-color = lit "inherit";
        };
      };
    };
}
