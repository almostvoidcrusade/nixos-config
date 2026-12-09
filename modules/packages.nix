{ lib, pkgs, ... }:

{
  # Allow Claude Code (unfree) and nothing else unfree
  nixpkgs.config.allowUnfreePredicate = pkg:
    builtins.elem (lib.getName pkg) [ "claude-code" ];

  # Lets prebuilt Linux binaries run (Mason LSPs, npx MCP servers, etc.)
  programs.nix-ld.enable = true;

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
}
