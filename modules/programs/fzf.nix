{
  flake.modules.homeManager.fzf =
    {
      config,
      pkgs,
      ...
    }:
    let
      copyCmd =
        if pkgs.stdenv.hostPlatform.isDarwin then
          "pbcopy"
        else
          "wl-copy";
    in
    {
      home.sessionPath = [
        "${config.programs.fzf.package}/bin"
      ];

      programs.fzf = {
        enable = true;
        enableFishIntegration = true;

        defaultOptions = [
          "--bind '?:toggle-preview'"
          "--bind 'ctrl-e:become(nvim -- {+})'"
          "--bind 'ctrl-y:execute-silent(printf \"%s\\n\" {+} | ${copyCmd})'"
          "--height=40%"
          "--info=inline"
          "--layout=reverse"
          "--marker='✓'"
          "--pointer='▶'"
          "--prompt='~ '"
        ];
      };
    };
}
