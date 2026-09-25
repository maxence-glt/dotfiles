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

        shellInit = ''
          fish_add_path /etc/profiles/per-user/$USER/bin
          fish_add_path /run/current-system/sw/bin
          fish_add_path /nix/var/nix/profiles/default/bin
          fish_add_path ~/.nix-profile/bin
          fish_add_path ~/.cargo/bin
        '';

        shellAbbrs = {
          g = "git";
          gs = "git status";
          ga = "git add";
          gc = "git commit";
          gp = "git push";
          gl = "git log --oneline --graph --decorate";

          c = "clear";
          ".." = "cd ..";
        };

        functions = {
          mkcd = ''
            mkdir -p $argv[1]
            cd $argv[1]
          '';

          fish_prompt = ''
            set -l lavender c6a0f6
            set -l blue 8aadf4
            set -l red ed8796
            set -l text cad3f5

            set_color $blue
            printf '%s' (prompt_pwd)

            set -l branch (command git symbolic-ref --quiet --short HEAD 2>/dev/null)

            if test -z "$branch"
                set branch (command git rev-parse --short HEAD 2>/dev/null)
            end

            if test -n "$branch"
                set_color $lavender
                printf '  (%s)' $branch
            end

            set_color $text
            printf ' ❱ '

            set_color normal
          '';
        };
      };
    };
}
