{ pkgs, ... }:

{
  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
    package = pkgs.ghostty;
    settings = {
      # theme = "Catppuccin Mocha";
      theme = "Iceberg Dark";
      font-family = "\"UDEV Gothic NF\"";
      font-size = 13;
      window-padding-x = 8;
      window-padding-y = 3;
    };
  };
}
