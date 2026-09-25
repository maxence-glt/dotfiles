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

        LLVM_SYMBOLIZER_PATH = "/opt/homebrew/opt/llvm/bin/llvm-symbolizer";

        ASAN_OPTIONS =
          "detect_leaks=1:symbolize=1:abort_on_error=1:halt_on_error=1:malloc_context_size=50:verbosity=0";

        UBSAN_OPTIONS =
          "print_stacktrace=1:symbolize=1:halt_on_error=1:verbosity=0";

        LSAN_OPTIONS =
          "verbosity=1:suppressions=${config.home.homeDirectory}/lsan.supp:print_suppressions=1";

        MallocNanoZone = "0";

        VCPKG_ROOT =
          "${config.home.homeDirectory}/vcpkg";
      };

      programs.fish = {
        enable = true;

        shellInit = ''
          fish_add_path /run/current-system/sw/bin
          fish_add_path /etc/profiles/per-user/$USER/bin
          fish_add_path ~/.nix-profile/bin

          if test -x /opt/homebrew/bin/brew
            eval (/opt/homebrew/bin/brew shellenv)
          end
        '';

        functions.sudo = {
          wraps = "sudo";
          body = ''
            if functions -q $argv[1]
                command sudo -E fish -c "$(functions $argv[1]); $argv"
            else
                command sudo -E $argv
            end
          '';
        };

        shellAliases = {
          determinate-nixd = "/usr/local/bin/determinate-nixd";
        };

        plugins = [
          {
            name = "hydro";
            src = pkgs.fishPlugins.hydro.src;
          }

          {
            name = "git";
            src = pkgs.fishPlugins.plugin-git.src;
          }

          {
            name = "bang-bang";
            src = pkgs.fishPlugins.plugin-bang-bang.src;
          }

          {
            name = "z";
            src = pkgs.fishPlugins.z.src;
          }

          {
            name = "autopair";
            src = pkgs.fishPlugins.autopair.src;
          }

          {
            name = "fzf";
            src = pkgs.fishPlugins.fzf-fish.src;
          }
        ];
      };
    };
}
