{ config, lib, pkgs, ... }:

{
  imports = [ ];

  # ── WSL ─────────────────────────────────────────────────
  wsl.enable = true;
  wsl.defaultUser = "nixos";

  # ── Nix ─────────────────────────────────────────────────
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Allow Claude Code (unfree) and nothing else unfree
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [ "claude-code" ];

  # Lets prebuilt Linux binaries run (Mason LSPs, npx MCP servers, etc.)
  programs.nix-ld.enable = true;

  # ── Neovim ──────────────────────────────────────────────
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
  };

  # ── tmux ────────────────────────────────────────────────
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

  # ── Packages ────────────────────────────────────────────
  environment.systemPackages = with pkgs; [
    # AI
    claude-code

    # Basics
    git
    gh
    curl
    wget
    jq
    unzip

    # Search / navigation
    ripgrep
    fd
    fzf
    zoxide
    sesh
    television

    # Build tools (nvim Treesitter, plugins)
    gcc
    gnumake
    nodejs
  ];

  # ── Shell ───────────────────────────────────────────────
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
    update  = "nix flake update --flake ~/nixos-config";
  };

  # fzf: Ctrl-R history, Ctrl-T files, ** completion
  programs.fzf = {
    keybindings = true;
    fuzzyCompletion = true;
  };

  # zoxide: `z <dir>` jumping (also used by sesh)
  programs.zoxide.enable = true;

  # zsh as login shell
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    histSize = 100000;
    setOptions = [
      "HIST_IGNORE_DUPS" "SHARE_HISTORY" "HIST_FCNTL_LOCK"
      "AUTO_CD" "INTERACTIVE_COMMENTS"
    ];
    interactiveShellInit = ''
      bindkey -e
      zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
      zstyle ':completion:*' menu select
    '';
  };
  users.users.nixos.shell = pkgs.zsh;

  # ── Git ─────────────────────────────────────────────────
  programs.git = {
    enable = true;
    config = {
      user.name  = "almostvoidcrusade";
      user.email = "15714077+almostvoidcrusade@users.noreply.github.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      credential."https://github.com".helper = "!gh auth git-credential";
    };
  };

  system.stateVersion = "26.11"; # leave as-is
}
