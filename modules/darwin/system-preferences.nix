{
  flake.modules.darwin.systemPreferences = {
    system.defaults = {
      NSGlobalDomain = {
        # Appearance
        AppleInterfaceStyle = "Dark";

        # Keyboard
        ApplePressAndHoldEnabled = false;
        InitialKeyRepeat = 15;
        KeyRepeat = 2;

        # Scroll bars are currently always visible
        AppleShowScrollBars = "Always";

        # Natural scrolling
        "com.apple.swipescrolldirection" = true;

        # Sound
        "com.apple.sound.beep.feedback" = true;
      };

      dock = {
        autohide = false;

        orientation = "left";

        magnification = false;
        largesize = 16;

        mineffect = "scale";

        show-recents = false;

        tilesize = 17;

        # Hot corners
        wvous-bl-corner = 1; # disabled
        wvous-br-corner = 10; # put display to sleep
        wvous-tl-corner = 1; # disabled
        wvous-tr-corner = 2; # Mission Control
      };

      trackpad = {
        Clicking = true;

        TrackpadThreeFingerDrag = true;

        # Your current value is 0
        TrackpadRightClick = false;
      };
    };
  };
}
