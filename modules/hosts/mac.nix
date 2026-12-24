{ config, ... }:
let
  inherit (config.flake.modules) darwin;
in
{
  configurations.darwin."max-5639".module = {
    imports = [
      darwin.base
    ];

    primaryUser = "maxencegilloteaux";
    system.stateVersion = 7;
  };
}
