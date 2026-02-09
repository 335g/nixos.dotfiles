{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    xremap.url = "github:xremap/nix-flake";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };

  outputs = inputs@{ self, ... }:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
      ];
      imports = [];
      perSystem = { config, system, ... }: {};
      flake = {
        nixosConfigurations = {
          myOS = inputs.nixpkgs.lib.nixosSystem {
            system = "x86_64-linux";
            modules = [
              ./configuration.nix
            ];
            specialArgs = {
              inherit inputs;
            };
          };
        };

        homeConfigurations = {
          myHome = inputs.home-manager.lib.homeManagerConfiguration {
            pkgs = import inputs.nixpkgs {
              system = "x86_64-linux";
              config.allowUnfree = true;
            };
            extraSpecialArgs = {
              inherit inputs;
            };
            modules = [
              (
                { pkgs, ... }:
                {
                  home = rec {
                    username = "kudo";
                    homeDirectory = "/home/${username}";
                    stateVersion = "25.11";
                  };
                  programs.home-manager.enable = true;
                }
              )
              ./home-manager.nix
            ];
          };
        };
      };
    };
}
