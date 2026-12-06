{ ... }:
{
  flake.nixosModules.shell =
    { lib, pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.any-nix-shell
        pkgs.eza
        pkgs.pokego
        pkgs.ripgrep
      ];

      environment.shellAliases.ls = "eza --icons --group-directories-first";
      environment.shellAliases.tree = "eza --tree --icons";
      environment.shellAliases.grep = "rg --color=auto";

      environment.variables.EDITOR = "nvim";
      environment.variables.VISUAL = "nvim";
      environment.variables.SUDO_EDITOR = "nvim";
      environment.variables.SYSTEMD_EDITOR = "nvim";
      environment.variables.MANPAGER = "nvim +Man!";
      environment.variables.GOPATH = "$HOME/.local/share/go";
      environment.variables.LEDGER_FILE = "$HOME/Documents/finance/.hledger.journal";

      environment.extraInit = ''
        export PATH="$HOME/.cargo/bin:$HOME/.local/bin/scripts:$HOME/.local/share/go/bin:$PATH"
      '';

      programs.zsh.histFile = "$HOME/.local/state/zsh/history";
      programs.zsh.histSize = 100000;
      programs.zsh.syntaxHighlighting.enable = true;

      programs.zsh.shellInit = ''
        zsh-newuser-install() { :; }
      '';

      programs.zsh.setOptions = [
        "INC_APPEND_HISTORY"
        "HIST_REDUCE_BLANKS"
        "HIST_FCNTL_LOCK"
        "EXTENDED_HISTORY"
        "HIST_IGNORE_DUPS"
        "HIST_IGNORE_SPACE"
        "HIST_SAVE_NO_DUPS"
        "SHARE_HISTORY"
      ];

      programs.zsh.interactiveShellInit = lib.mkMerge [
        (lib.mkBefore ''
          mkdir -p "$HOME/.local/state/zsh"
          bindkey -v
        '')
        ''
          source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
          source ${pkgs.zsh-you-should-use}/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
          ${pkgs.any-nix-shell}/bin/any-nix-shell zsh | source /dev/stdin

          zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
          zstyle ':completion:*' list-colors "''${(s.:.)LS_COLORS}"
          zstyle ':completion:*' menu select
          zstyle ':completion:*' use-cache on
          zstyle ':completion:*' cache-path "''${XDG_CACHE_HOME:-$HOME/.cache}/zsh"

          zstyle ':fzf-tab:complete:cd:*' fzf-preview 'eza --icons --color=always $realpath'
          zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'eza --icons --color=always $realpath'

          bindkey '^[[1;5D' backward-word
          bindkey '^[[1;5C' forward-word

          pokego --random 1-8

          function yazi() {
            local tmp cwd
            tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
            command yazi "$@" --cwd-file="$tmp"
            IFS= read -r -d $'\0' cwd <"$tmp"
            [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
            command rm -f -- "$tmp"
          }
        ''
        (lib.mkOrder 5000 ''
          source ${pkgs.zsh-history-substring-search}/share/zsh-history-substring-search/zsh-history-substring-search.zsh
          bindkey "^p" history-substring-search-up
          bindkey "^n" history-substring-search-down
        '')
      ];

      programs.bash.interactiveShellInit = lib.mkMerge [
        ''
          export HISTFILE="$HOME/.local/state/bash/history"
          export HISTSIZE=100000
          export HISTFILESIZE=100000
          export HISTCONTROL=ignoreboth
          export HISTTIMEFORMAT="%F %T "
          mkdir -p "$(dirname "$HISTFILE")"
          shopt -s histappend cmdhist lithist
          set -o vi
          bind 'set completion-ignore-case on'
          bind 'set colored-stats on'
          bind 'set colored-completion-prefix on'
          bind 'set show-all-if-ambiguous on'
          bind 'set echo-control-characters off'
          bind '"\e[A": history-search-backward'
          bind '"\e[B": history-search-forward'
          bind -m vi-insert '"\C-p": history-search-backward'
          bind -m vi-insert '"\C-n": history-search-forward'
          bind -m vi-command '"\C-p": history-search-backward'
          bind -m vi-command '"\C-n": history-search-forward'
          bind '"\e[1;5D": backward-word'
          bind '"\e[1;5C": forward-word'
          pokego --random 1-8

          yazi() {
            local tmp cwd
            tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
            command yazi "$@" --cwd-file="$tmp"
            IFS= read -r -d $'\0' cwd <"$tmp"
            [ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
            command rm -f -- "$tmp"
          }
        ''
        (lib.mkAfter ''
          PROMPT_COMMAND="$PROMPT_COMMAND; history -a; history -n"
        '')
      ];

      programs.direnv.enable = true;
      programs.direnv.nix-direnv.enable = true;

      programs.fzf.keybindings = true;
      programs.fzf.fuzzyCompletion = true;

      programs.zoxide.enable = true;
      programs.zoxide.flags = [
        "--cmd"
        "cd"
      ];
    };
}
