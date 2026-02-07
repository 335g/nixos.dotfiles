{ configs, pkgs, ... }:

{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };
}
