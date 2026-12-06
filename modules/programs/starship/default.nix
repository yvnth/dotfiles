{ self, ... }:
{
  flake.nixosModules.starship =
    {
      pkgs,
      ...
    }:
    {
      config.programs.starship.enable = true;
      config.programs.starship.package = self.packages.${pkgs.stdenv.hostPlatform.system}.starship;
    };

  flake.wrappers.starship =
    { wlib, ... }:
    {
      imports = [ wlib.wrapperModules.starship ];

      settings.battery.disabled = true;
      settings.character.error_symbol = "[❯](red)";
      settings.character.success_symbol = "[❯](purple)";
      settings.character.vimcmd_symbol = "[❮](green)";
      settings.cmd_duration.format = "[$duration]($style) ";
      settings.cmd_duration.min_time = 1000;
      settings.cmd_duration.style = "yellow";
      settings.directory.style = "blue";
      settings.fill.symbol = " ";
      settings.format = "$username$hostname$directory$git_branch$git_state$git_status$nix_shell$fill$cmd_duration$line_break$character";
      settings.git_branch.format = "[$branch]($style) ";
      settings.git_branch.style = "bright-black";
      settings.git_state.format = "\\([$state( $progress_current/$progress_total)]($style)\\) ";
      settings.git_state.style = "bright-black";
      settings.git_status.conflicted = "​";
      settings.git_status.deleted = "​";
      settings.git_status.format = "[[(*$conflicted$untracked$modified$staged$renamed$deleted)](218) ($ahead_behind$stashed)]($style)";
      settings.git_status.modified = "​";
      settings.git_status.renamed = "​";
      settings.git_status.staged = "​";
      settings.git_status.stashed = " ";
      settings.git_status.style = "cyan";
      settings.git_status.untracked = "​";
      settings.nix_shell.format = "[$symbol]($style) ";
      settings.nix_shell.impure_msg = "";
      settings.nix_shell.pure_msg = "";
      settings.nix_shell.style = "218";
      settings.nix_shell.symbol = " 󱄅 ";
      settings.nix_shell.unknown_msg = "";
    };
}
