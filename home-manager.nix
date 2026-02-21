{ pkgs, ... }:

{
  imports = [
    ./configs/home-manager/claude.nix
    ./configs/home-manager/codex.nix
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
    comma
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
    spotify # Music
    tailspin # log file highlighter
    unzip
    vscode
    zellij # terminal multiplexer
    zip
  ];

  # 日本語入力
  # cf. https://zenn.dev/mityu/articles/nixos-fcitx5-mozc
  i18n.inputMethod = {
    enable = true;
    type = "fcitx5";
    fcitx5.addons = [ pkgs.fcitx5-mozc ];
  };
  i18n.inputMethod.fcitx5.settings.inputMethod = {
    GroupOrder = {
      "0" = "Default";
    };
    "Groups/0" = {
      Name = "Default";
      "Default Layout" = "us";
      DefaultIM = "mozc";
    };
    "Groups/0/Items/0" = {
      Name = "keyboard-us";
      Layout = "";
    };
    "Groups/0/Items/1" = {
      Name = "mozc";
      Layout = "";
    };
  };  
}
