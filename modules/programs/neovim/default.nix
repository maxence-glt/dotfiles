{
  flake.modules.homeManager.neovim =
    {
      pkgs,
      ...
    }:
    {
      programs.neovim = {
        enable = true;
        defaultEditor = true;
        sideloadInitLua = true;
        vimAlias = true;

        extraPackages = with pkgs; [
          # C/C++
          clang-tools
          cmake-language-server

          # Go
          golangci-lint
          gopls
          gotools

          # Python
          pyright
          ruff

          # Lua
          lua-language-server
          stylua

          # Nix
          nixd
          nixfmt
          statix
          deadnix

          # Shell
          bash-language-server
          shellcheck
          shfmt

          # Infrastructure
          hadolint
          tflint
          tofu-ls
          yaml-language-server

          # Markdown
          markdownlint-cli
          marksman

          # Utilities
          tree-sitter
        ];
      };

      xdg.configFile."nvim" = {
        source = ./config;
        recursive = true;
      };
    };
}
