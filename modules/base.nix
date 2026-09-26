{ config, lib, ... }:
let
  inherit (config.flake.modules)
    generic
    darwin
    homeManager
    ;
  commonImports = [
    generic.homeManagerIntegration
    # generic.nixSettings
    generic.primaryUser
    generic.primaryUserHome
    generic.profile
  ];
in
{
  flake.modules.generic.homeManagerIntegration = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      sharedModules = [ homeManager.base ];
    };
  };

  flake.modules.darwin.base = {
    nix.enable = false;

    nixpkgs.config.allowUnfree = true;

    imports = commonImports ++ [
      darwin.fonts
      # darwin.keyboard
      # darwin.mos
      darwin.systemPreferences
      darwin.wallpaper
      darwin.users
    ];
  };

  flake.modules.homeManager.base = {
    imports = [
      generic.profile
      homeManager.kitty
      # homeManager.atuin
      # homeManager.aws
      homeManager.btop
      homeManager.catppuccin
      # homeManager.eza
      # homeManager.fastfetch
      homeManager.fish
      homeManager.fonts
      homeManager.fzf
      homeManager.git
      # homeManager.go
      # homeManager.gpg
      # homeManager.k8s
      # homeManager.mos
      homeManager.neovim
      homeManager.nixcord
      # homeManager.opencode
      # homeManager.opentofu
      homeManager.packages
      # homeManager.podman
      # homeManager.scripts
      # homeManager.starship
      homeManager.spicetify
      # homeManager.tmux
      # homeManager.xdg
    ];
  };
}
