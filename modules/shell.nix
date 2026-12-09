{ pkgs, ... }:

{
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

  # fzf: Ctrl-R history, Ctrl-T files, ** completion
  programs.fzf = {
    keybindings = true;
    fuzzyCompletion = true;
  };

  # zoxide: `z <dir>` jumping (also used by sesh)
  programs.zoxide.enable = true;

  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nixos-config#nixos";
    update  = "nix flake update --flake ~/nixos-config";
  };
}
