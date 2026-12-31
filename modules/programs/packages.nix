{
  flake.modules.homeManager.packages =
    {
      lib,
      pkgs,
      ...
    }:
    {
      home.file.".clang-format".text = ''
        BasedOnStyle: LLVM
        IndentWidth: 4
        TabWidth: 4
        UseTab: Never
        ColumnLimit: 100
        ContinuationIndentWidth: 4
        AccessModifierOffset: -4
        IndentCaseLabels: true

        DerivePointerAlignment: false
        PointerAlignment: Right
        ReferenceAlignment: Right

        BreakBeforeBraces: Attach
        AllowShortFunctionsOnASingleLine: Inline

        NamespaceIndentation: None
        FixNamespaceComments: true
      '';
      home.packages =
        with pkgs;
        [
          cmakeCurses
          llvmPackages_latest.clang
          llvmPackages_latest.clang-tools
          llvmPackages_latest.llvm
          llvmPackages_latest.lld
          dig
          fd
          mtr
          nasm
          nh
          ninja
          nodejs
          pipenv
          python3
          ripgrep
          spicetify-cli
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isDarwin [
          anki-bin
          llvmPackages.lldb
        ]
        ++ lib.optionals pkgs.stdenv.hostPlatform.isLinux [
          anki
          llvmPackages_latest.lldb
          (lib.setPrio 100 gcc)
          gnumake
          heaptrack
          kdePackages.kcachegrind
          unzip
          valgrind
          xclip
        ];
    };
}
