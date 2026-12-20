{ inputs, ... }:
{
  flake.modules.homeManager.nixcord = {
    imports = [
      inputs.nixcord.homeModules.nixcord
    ];

    programs.nixcord = {
      enable = true;
      discord.electron.enable = true;

      discord.electron.clientMod = "vencord";
    };
  };
}
