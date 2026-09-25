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
        VCPKG_ROOT = "${config.home.homeDirectory}/vcpkg";
      };

      programs.fish = {
        enable = true;

        functions.fish_prompt = ''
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

        shellInit = ''
          fish_add_path /run/current-system/sw/bin
          fish_add_path /etc/profiles/per-user/$USER/bin
          fish_add_path ~/.nix-profile/bin

          if test -x /opt/homebrew/bin/brew
            eval (/opt/homebrew/bin/brew shellenv)
          end
        '';

        shellAliases = {
          determinate-nixd = "/usr/local/bin/determinate-nixd";
        };
      };
    };
}
