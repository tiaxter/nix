{
  # Enable homebrew
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };

    casks = [
      "raycast" # Raycast (spotlight replacement)
      "iina" # IINA media player
      "yaak" # Yaak (a lightweight Postman alternative)
      "font-departure-mono" # Pixel font
      "whatsapp" # Native Whatsapp Client
      "claude-code"
      "claude"
      "omniwm" # Window Tiling Manager inspired by Niri
      "winc" # Winc (code editor)
      "rex-app" # Rex (terminal multiplexer with persistent sessions)
      "stablebar" # StableBar (configurable menu bar)
    ];
    # zoxide, direnv, eza and mise come from home-manager (common/home-manager)
    brews = [
      "helix" # Helix (neovim replacement)
      "nushell" # Nushell (data based shell)
      "ouch" # Ouch (painless compression/decompression)
    ];
  };
}
