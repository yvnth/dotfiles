{ self, ... }:
{
  flake.nixosModules.tmux =
    { pkgs, ... }:
    {
      environment.systemPackages = [ self.packages.${pkgs.stdenv.hostPlatform.system}.tmux ];
    };

  flake.wrappers.tmux =
    { wlib, lib, ... }:
    let
      concat = lib.concatStringsSep "\n";

      globalOptions.renumber-windows = "on";
      globalOptions.pane-border-lines = "single";
      globalOptions.pane-border-style = "default";
      globalOptions.pane-active-border-style = "default";
      globalOptions.status-position = "top";
      globalOptions.status-justify = "left";
      globalOptions.status-style = "default";
      globalOptions.status-bg = "default";
      globalOptions.status-left = ''""'';
      globalOptions.status-left-length = "20";
      globalOptions.status-right = "\"#{?client_prefix,#[fg=#303446]#[bg=#f4b8e4]#[bold] PREFIX #[default],}\"";

      windowOptions.window-status-separator = ''""'';
      windowOptions.window-status-format = "'  #I #W #F  '";
      windowOptions.window-status-current-format = "'  #I #W #F  '";
      windowOptions.window-status-current-style = "default";
      windowOptions.window-status-style = "default";

      copyModeBinds.v = "send-keys -X begin-selection";
      copyModeBinds.V = "send-keys -X select-line";
      copyModeBinds.y = "send-keys -X copy-selection-and-cancel";

      paneDirections.h = "L";
      paneDirections.j = "D";
      paneDirections.k = "U";
      paneDirections.l = "R";

      popups.C-t.size = 75;
      popups.C-t.command = "zsh";
      popups.C-g.size = 80;
      popups.C-g.command = "lazygit";

      mkPopup = key: p: ''
        bind ${key} display-popup \
          -d "#{pane_current_path}" \
          -w ${toString p.size}% \
          -h ${toString p.size}% \
          -E "${p.command}"
      '';
    in
    {
      imports = [ wlib.wrapperModules.tmux ];

      terminal = "tmux-256color";
      terminalOverrides = ",xterm-256color:RGB";
      baseIndex = 1;
      paneBaseIndex = 0;
      mouse = true;
      historyLimit = 100000;
      allowPassthrough = true;
      modeKeys = "vi";
      escapeTime = 500;
      disableConfirmationPrompt = false;

      configAfter = concat [
        (concat (lib.mapAttrsToList (k: v: "set -g ${k} ${v}") globalOptions))
        "set -s set-clipboard on"
        ""
        (concat (lib.mapAttrsToList (k: v: "bind-key -T copy-mode-vi ${k} ${v}") copyModeBinds))
        "unbind -T copy-mode-vi MouseDragEnd1Pane"
        ""
        ''
          vim_pattern='(\S+/)?g?\.?(view|l?n?vim?x?|fzf)(diff)?(-wrapped)?'
          is_vim="ps -o state= -o comm= -t '#{pane_tty}' \
              | grep -iqE '^[^TXZ ]+ +''${vim_pattern}$'"''
        (concat (
          lib.mapAttrsToList (
            k: d: "bind-key -n 'C-${k}' if-shell \"$is_vim\" 'send-keys C-${k}' 'select-pane -${d}'"
          ) paneDirections
        ))
        ""
        (concat (
          lib.mapAttrsToList (k: d: "bind-key -T copy-mode-vi 'C-${k}' select-pane -${d}") paneDirections
        ))
        ""
        (concat (lib.mapAttrsToList (k: d: "bind ${k} select-pane -${d}") paneDirections))
        ""
        (concat (lib.mapAttrsToList (k: v: "setw -g ${k} ${v}") windowOptions))
        ""
        (concat (lib.mapAttrsToList mkPopup popups))
      ];
    };
}
