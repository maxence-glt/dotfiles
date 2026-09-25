{
  flake.modules.homeManager.git =
    { config, ... }:
    {
      programs = {
        git = {
          enable = true;

          settings = {
            user = {
              name = "maxence-glt";
              email = "maxencegilloteaux2023@gmail.com";
            };

            init.defaultBranch = "main";

            core = {
              editor = "nvim";
            };

            pull = {
              rebase = true;
            };

            push = {
              autoSetupRemote = true;
            };
          };
        };

        delta = {
          enable = true;
          enableGitIntegration = true;

          options = {
            line-numbers = true;
            navigate = true;
          };
        };

        lazygit = {
          enable = true;
        };
      };
    };
}
