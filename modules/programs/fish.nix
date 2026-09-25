{
  flake.modules.homeManager.fish =
    { ... }:
    {
      programs.fish = {
        enable = true;

        shellInit = ''
          fish_add_path /run/current-system/sw/bin
          fish_add_path /etc/profiles/per-user/$USER/bin
          fish_add_path ~/.nix-profile/bin

          eval (/opt/homebrew/bin/brew shellenv)

          set -gx LLVM_SYMBOLIZER_PATH /opt/homebrew/opt/llvm/bin/llvm-symbolizer
          set -gx ASAN_OPTIONS "detect_leaks=1:symbolize=1:abort_on_error=1:halt_on_error=1:malloc_context_size=50:verbosity=0"
          set -gx UBSAN_OPTIONS "print_stacktrace=1:symbolize=1:halt_on_error=1:verbosity=0"
          set -gx LSAN_OPTIONS "verbosity=1:suppressions=$HOME/lsan.supp:print_suppressions=1"
          set -gx MallocNanoZone 0
          set -gx EDITOR nvim
          set -gx VCPKG_ROOT "$HOME/vcpkg"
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
      };
    };
}
