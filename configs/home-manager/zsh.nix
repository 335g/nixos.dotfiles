{ configs, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    history.ignoreAllDups = true;
    shellAliases = {
      e = "eza --icons always";
      lgit = "lazygit";
    };
    sessionVariables = {
      EDITOR = "helix";
    };
  };
}
