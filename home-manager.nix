{ pkgs, ... }:

{
  imports = [
    ./configs/home-manager/direnv.nix
    ./configs/home-manager/eza
    ./configs/home-manager/fzf.nix
    ./configs/home-manager/gh.nix
    ./configs/home-manager/git.nix
    ./configs/home-manager/ghostty.nix
    ./configs/home-manager/helix
    ./configs/home-manager/lazygit.nix
    ./configs/home-manager/starship.nix
    ./configs/home-manager/zoxide.nix
    ./configs/home-manager/zsh.nix
  ];
  
  home.packages = with pkgs; [
    atac # simple API client
    bat # cat alternative
    docker-client
    docker-compose
    dust # du alternative
    fd # find alternative
    ghq # git repository manager
    jq # json parser
    jnv # json parser
    lazydocker
    nil # LSP for nix
    oxker
    procs # ps alternative
    ripgrep # grep alternative
    unzip
    vscode
    zellij # terminal multiplexer
    zip
  ];

  
}
