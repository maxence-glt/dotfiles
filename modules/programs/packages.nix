{
  flake.modules.homeManager.packages =
    {
      lib,
      pkgs,
      ...
    }:
    {
      home.packages =
        with pkgs;
        [
          cmake
          llvmPackages_latest.clang
          llvmPackages_latest.clang-tools
          llvmPackages.lldb
          dig
          fd
          jq
          nh
          ninja
          nodejs
          openconnect
          pipenv
          python3
          ripgrep
          spicetify-cli
          telegram-desktop
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
          anki-bin
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
          anki
          gcc
          gnumake
          unzip
          wl-clipboard
        ];
    };
}
