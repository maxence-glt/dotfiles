{
  flake.modules.homeManager.fish =
    {
      config,
      pkgs,
      ...
    }:
    {
      home.sessionVariables = {
        EDITOR = "nvim";
      };

      programs.fish = {
        enable = true;

        preferAbbrs = true;
      
        shellAbbrs = {
          g = "git";
          gs = "git status";
          ga = "git add";
          gc = "git commit";
          gp = "git push";
          gl = "git log --oneline --graph --decorate";
      
          rebuild = "make darwin-rebuild";
      
          c = "clear";
        };

        functions = {
          mkcd = ''
            mkdir -p $argv[1]
            cd $argv[1]
          '';
                     
          fish_prompt = ''
            set -l lavender c6a0f6
            set -l blue 8aadf4
            set -l green a6da95
            set -l red ed8796
            set -l text cad3f5
          
            set_color $blue
            printf '%s' (prompt_pwd)
          
            if fish_git_prompt >/dev/null 2>&1
                set_color $lavender
                printf ' '
                fish_git_prompt
            end
          
            set_color $text
            printf ' ❱ '
          
            set_color normal
          '';
        }
      };
    };
}
