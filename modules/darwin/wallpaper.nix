{
  flake.modules.darwin.wallpaper =
    { config, ... }:
    {
      system.activationScripts.postActivation.text = ''
        /usr/bin/osascript -e 'tell application "System Events" to tell every desktop to set picture to POSIX file "${config.profile.wallpaper}"'
      '';
    };
}
