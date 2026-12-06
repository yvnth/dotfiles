{ self, ... }:
{
  flake.nixosModules.starship =
    {
      pkgs,
      ...
    }:
    {
      config.programs.starship = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.starship;
      };
    };

  flake.wrappers.starship =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.starship ];

      settings = {
        battery = {
          disabled = true;
        };
        character = {
          error_symbol = "[❯](red)";
          success_symbol = "[❯](purple)";
          vimcmd_symbol = "[❮](green)";
        };
        cmd_duration = {
          format = "[$duration]($style) ";
          min_time = 1000;
          style = "yellow";
        };
        directory = {
          style = "blue";
        };
        fill = {
          symbol = " ";
        };
        format = "$username$hostname$directory$git_branch$git_state$git_status$nix_shell$fill$cmd_duration$line_break$character";
        git_branch = {
          format = "[$branch]($style) ";
          style = "bright-black";
        };
        git_state = {
          format = "\\([$state( $progress_current/$progress_total)]($style)\\) ";
          style = "bright-black";
        };
        git_status = {
          conflicted = "​";
          deleted = "​";
          format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218) ($ahead_behind$stashed)]($style)";
          modified = "​";
          renamed = "​";
          staged = "​";
          stashed = " ";
          style = "cyan";
          untracked = "​";
        };
        nix_shell = {
          format = "[$symbol]($style) ";
          impure_msg = "";
          pure_msg = "";
          style = "218";
          symbol = " 󱄅 ";
          unknown_msg = "";
        };
      };
    };
}
