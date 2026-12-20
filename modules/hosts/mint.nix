{ inputs, config, ... }:
let
  inherit (config.flake.modules) homeManager;
  username = "maxence";

  pkgs = import inputs.nixpkgs {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
  flake.homeConfigurations.mint = inputs.home-manager.lib.homeManagerConfiguration {
    inherit pkgs;

    modules = [
      homeManager.base
      {
        home = {
          inherit username;
          homeDirectory = "/home/${username}";
          stateVersion = "26.05";
        };

        programs.home-manager.enable = true;
        targets.genericLinux.enable = true;
      }
    ];
  };
}
