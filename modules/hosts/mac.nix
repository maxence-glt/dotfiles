{ config, ... }:
let
  inherit (config.flake.modules) darwin;
in
{
  configurations.darwin."mac".module = {
    imports = [
      darwin.base
      darwin.aerospace
    ];

    primaryUser = "maxencegilloteaux";
    system.stateVersion = 7;
  };
}
