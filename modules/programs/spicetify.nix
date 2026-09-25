{
  flake.modules.homeManager.spicetify =
    {
      inputs,
      pkgs,
      ...
    }:
    let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.system};
    in
    {
      imports = [
        inputs.spicetify-nix.homeManagerModules.spicetify
      ];

      programs.spicetify = {
        enable = true;

        theme = spicePkgs.themes.catppuccin;
        colorScheme = "macchiato";
      };
    };
}
