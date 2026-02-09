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
      font-size = 12;
      font-thicken = true;
      font-feature = "-dlig";

      
    };
  };
}
