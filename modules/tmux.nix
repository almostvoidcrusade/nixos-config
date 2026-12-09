{ pkgs, ... }:

{
  programs.tmux = {
    enable = true;
    terminal = "tmux-256color";
    historyLimit = 1000000;
    keyMode = "vi";

    extraConfigBeforePlugins = ''
      set -g @catppuccin_flavor "mocha"
      set -g @catppuccin_window_status_style "rounded"
    '';

    plugins = with pkgs.tmuxPlugins; [
      sensible
      catppuccin
      resurrect
      tmux-floax
    ];

    extraConfig = ''
      set -g mouse on
      set -ag terminal-overrides ",xterm-256color:RGB"

      set -g status-position top
      set -g status-right-length 100
      set -g status-left-length 100
      set -g status-left ""
      set -g status-right "#{E:@catppuccin_status_application}"
      set -ag status-right "#{E:@catppuccin_status_session}"
      set -ag status-right "#{E:@catppuccin_status_uptime}"

      set -g pane-active-border-style 'fg=magenta,bg=default'
      set -g pane-border-style 'fg=brightblack,bg=default'

      set -g detach-on-destroy off
      set -g renumber-windows on
      set -g set-clipboard on

      bind-key x kill-pane
      bind-key "T" display-popup -E -w 80% -h 70% -d '#{pane_current_path}' -T 'Sesh' tv sesh
      bind -N "last-session (via sesh)" L run-shell "sesh last"
    '';
  };
}
