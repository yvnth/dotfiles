{ self, ... }:
{
  flake.nixosModules.rofi =
    {
      pkgs,
      ...
    }:
    {
      config.environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.rofi ];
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
    in
    {
      imports = [ wlib.wrapperModules.rofi ];

      settings.modi = "window,drun,ssh,combi";
      settings.font = "JetBrainsMono Nerd Font 13";
      settings.combi-modi = "window,drun,ssh";
      settings.show-icons = true;
      settings.icon-theme = "Papirus";
      settings.drun-icon-theme = "Papirus";
      settings.display-drun = "󱄅 run ";

      theme."*".border-radius = lit "0";
      theme."*".background-color = base;
      theme."*".border-color = accent;
      theme."*".text-color = text;
      theme."*".font = "JetBrainsMono Nerd Font 13";
      theme."*".prompt-font = "JetBrainsMono Nerd Font Bold 13";
      theme."*".prompt-background = accent;
      theme."*".prompt-foreground = base;
      theme."*".prompt-padding = lit "4px";
      theme."*".alternate-normal-background = mantle;
      theme."*".alternate-normal-foreground = ref "text-color";
      theme."*".selected-normal-background = accent;
      theme."*".selected-normal-foreground = base;
      theme."*".spacing = lit "3";

      theme."#window".border-radius = lit "0";
      theme."#window".border = lit "2";
      theme."#window".padding = lit "5";

      theme."#mainbox".border-radius = lit "0";
      theme."#mainbox".border = lit "0";
      theme."#mainbox".padding = lit "0";

      theme."#message".border-radius = lit "0";
      theme."#message".border = lit "1px dash 0px 0px";
      theme."#message".padding = lit "1px";

      theme."#listview".border-radius = lit "0";
      theme."#listview".fixed-height = lit "0";
      theme."#listview".border = lit "2px solid 0px 0px";
      theme."#listview".border-color = mantle;
      theme."#listview".spacing = lit "2px";
      theme."#listview".scrollbar = true;
      theme."#listview".padding = lit "2px 0px 0px";

      theme."#element".border-radius = lit "0";
      theme."#element".border = lit "0";
      theme."#element".padding = lit "3px";

      theme."#element.selected.normal".border-radius = lit "0";
      theme."#element.selected.normal".background-color = ref "selected-normal-background";
      theme."#element.selected.normal".text-color = ref "selected-normal-foreground";

      theme."#element.alternate.normal".border-radius = lit "0";
      theme."#element.alternate.normal".background-color = ref "alternate-normal-background";
      theme."#element.alternate.normal".text-color = ref "alternate-normal-foreground";

      theme."#scrollbar".border-radius = lit "0";
      theme."#scrollbar".width = lit "0px";
      theme."#scrollbar".border = lit "0";
      theme."#scrollbar".handle-width = lit "0px";
      theme."#scrollbar".padding = lit "0";

      theme."#sidebar".border-radius = lit "0";
      theme."#sidebar".border = lit "2px dash 0px 0px";

      theme."#button.selected".border-radius = lit "0";
      theme."#button.selected".background-color = ref "selected-normal-background";
      theme."#button.selected".text-color = ref "selected-normal-foreground";

      theme."#inputbar".border-radius = lit "0";
      theme."#inputbar".spacing = lit "0";
      theme."#inputbar".padding = lit "1px";

      theme."#case-indicator".border-radius = lit "0";
      theme."#case-indicator".spacing = lit "0";

      theme."#entry".border-radius = lit "0";
      theme."#entry".padding = lit "4px 4px";
      theme."#entry".expand = false;
      theme."#entry".width = lit "10em";

      theme."#prompt".border-radius = lit "0";
      theme."#prompt".padding = ref "prompt-padding";
      theme."#prompt".background-color = ref "prompt-background";
      theme."#prompt".text-color = ref "prompt-foreground";
      theme."#prompt".font = ref "prompt-font";

      theme."element-text".border-radius = lit "0";
      theme."element-text".background-color = lit "inherit";
      theme."element-text".text-color = lit "inherit";
    };
}
