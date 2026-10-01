{
  flake.modules.homeManager.direnv =
    {
      config,
      pkgs,
      ...
    }:
    {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
      };
    };
}
