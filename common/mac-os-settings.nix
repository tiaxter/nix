{ config, pkgs, lib, ... }: {
  # Set Mac OS settings
  system.defaults = {
    dock = {
      tilesize = 45; # Set dock icon size
      autohide = true; # Set dock auto hide behaviour
      show-recents = false; # Hide recent used application in the dock
      mru-spaces = false; # Disable workspace rearrangement based on used apps

      # Disable hot corners functionality
      wvous-bl-corner = 1;
      wvous-br-corner = 1;
      wvous-tl-corner = 1;
      wvous-tr-corner = 1;

      # Set pinned apps on the dock
      persistent-apps = [ ];

      # Group windows by app in Mission Control
      expose-group-apps = true;
    };

    # Disable dictation on double 'ctrl' press
    hitoolbox.AppleFnUsageType = "Do Nothing";

    # Show battery percentage in top menu bar
    controlcenter.BatteryShowPercentage = true;

    # Disable the three-finger vertical swipe (Mission Control / App Exposé); four fingers still work
    trackpad.TrackpadThreeFingerVertSwipeGesture = 0;

    NSGlobalDomain = {
      # Remove Mac keyboard input delay
      InitialKeyRepeat = 10;
      KeyRepeat = 1;
      ApplePressAndHoldEnabled = false;

      AppleShowAllExtensions = true; # Show file extensions in Finder
      AppleShowAllFiles = true; # Show hidden files in Finder
      NSTableViewDefaultSizeMode = 1; # Set small icon size in Finder sidebar

      NSNavPanelExpandedStateForSaveMode = true; # Expand save panel by default
      NSDocumentSaveNewDocumentsToCloud = false; # Save to disk (not to iCloud) by default
    };

    WindowManager = {
      EnableStandardClickToShowDesktop = false; # Disable click wallpaper to reveal desktop
    };

    finder = {
      FXDefaultSearchScope = "SCcf"; # Search in the current folder by default
      FXPreferredViewStyle = "Nlsv"; # Set default file view to list
      ShowPathbar = true; # Show path bar
    };

    menuExtraClock = {
      Show24Hour = true; # Show time using 24 hours format
      ShowDate = 1; # Show always the date
      ShowDayOfMonth = true;
      ShowDayOfWeek = true;
      ShowSeconds = true;
    };

    screencapture = {
      type = "png"; # Set screenshot image type to png
      target = "clipboard"; # Save screenshots to the clipboard
    };

    screensaver = {
      askForPassword = true; # Ask password after screensaver
      askForPasswordDelay = 0; # The number of seconds to delay before the password will be required to unlock or stop the screen saver
    };

  };

  # Disable system shortcuts in the user's symbolic hotkeys. Only the listed entries change
  # (-dict-add): writing the whole AppleSymbolicHotKeys dict would reset every other shortcut.
  #   30: cmd+shift+4 (save a screenshot of a selected area)
  #   64: cmd+space (Spotlight)
  system.activationScripts.postActivation.text = lib.mkAfter (
    let
      user = lib.escapeShellArg config.system.primaryUser;
      asUser = cmd: ''launchctl asuser "$(id -u -- ${user})" sudo --user=${user} -- ${cmd}'';
      disable = id: params:
        asUser "defaults write com.apple.symbolichotkeys AppleSymbolicHotKeys -dict-add ${id} ${lib.escapeShellArg
          "{ enabled = 0; value = { parameters = (${params}); type = standard; }; }"}";
    in ''
      echo >&2 "disabling system shortcuts..."
      ${disable "30" "52, 21, 1179648"}
      ${disable "64" "32, 49, 1048576"}
      ${asUser "/System/Library/PrivateFrameworks/SystemAdministration.framework/Resources/activateSettings -u"}
    ''
  );

  # Enable sudo authentication with Touch ID.
  security.pam.services.sudo_local.touchIdAuth = true;
}
