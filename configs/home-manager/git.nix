{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "335g";
        email = "pub335g@gmail.com";
      };
      init.defaultBranch = "main";
    };
    ignores = [
      ".DS_Store"
      ".devenv"
      ".direnv"
    ];
  };
}
