{ pkgs, lib, self, config, ... }: {
  # Import common configuration
  imports = [
    ../../common
    ./programs/php.nix
  ];

  # Install app from homebrew
  homebrew = {
    casks = [
      "slack" # Slack (messaging app)
      "phpstorm" # PhpStorm (Best PHP IDE in the world)
    ];
  };

  # Add PhpStorm icon to the dock
  system.defaults.dock.persistent-apps = [
    "/Applications/PhpStorm.app"
  ];
}