{ pkgs, ... }:

{
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.kudo = {
    isNormalUser = true;
    description = "kudo";
    extraGroups = [ "networkmanager" "wheel" ];
    shell = pkgs.zsh;
    packages = with pkgs; [];
  };

  programs = {
    firefox.enable = true;
    zsh.enable = true;
  };
}
