{
  # Enable homebrew
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };

    taps = [
      {
        name = "BarutSRB/tap";
        force_auto_update = true;
        trusted = true;
      }
    ];
    casks = [
      "raycast" # Raycast (spotlight replacement)
      "google-chrome" # Google Chrome browser
      "iina" # IINA media player
      "lunar" # Lunar (adaptive brightness for external displays)
      "yaak" # Yaak (a lightweight Postman alternative)
      "font-departure-mono" # Pixel font
      "karabiner-elements" # Keyboard customiser
      "whatsapp" # Native Whatsapp Client
      "claude-code"
      "claude"
      "otty" # Otty (terminal)
      "omniwm" # Window Tiling Manager inspired by Niri
      "winc" # Winc (code editor)
      "rex-app" # Rex (terminal multiplexer with persistent sessions)
      "stablebar" # StableBar (configurable menu bar)
    ];
    brews = [
      "zoxide" # Zoxide (cd replacement)
      "helix" # Helix (neovim replacement)
      "nushell" # Nushell (data based shell)
      "direnv" # Direnv (navigate through folders and import .env file automatically)
      "eza" # Colorful ls
      "mise" # Runtime manager for various programs like NodeJS, Bun, PHP and others
    ];
  };
}
