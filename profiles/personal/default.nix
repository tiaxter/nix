{ pkgs, lib, self, config, ... }: {
  # Import common configuration
  imports = [
    ../../common
  ];

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [ 
    vim
    neovim
  ];

  # Install app from homebrew
  homebrew = {
    casks = [
      "orbstack" # Faster Docker replacement
      "webstorm" # WebStorm
      "mediainfo" # Display video and audio files details
      "zed" # Zed code editor written in Rust
      "mkvtoolnix-app"
      "autodesk-fusion" # Autodesk Fusion
      "orcaslicer" # Orcaslicer
      "audacity"
      "handy"
      "upscayl"
      "anki"
      "cassette"
      "vorssaint"
      "forel"
      "arduino-ide"
      "openmtp"
      "android-platform-tools" # adb and fastboot
      "calibre"
      "vlc" # VLC media player
      "nolight132/tap/sonora"
      "ardia" # Chromium-based browser with vertical tabs
      "stablyai/orca/orca" # Orca
      "ladybird" # Ladybird browser
      "lm-studio" # Run local LLMs
    ];
    brews = [
      "zig" # Zig programming language
      "zls" # Zig LSP
      "deno" # Deno
      "cmake"
      "ffmpeg"
      "mosh"
      "aria2"
      "yt-dlp"
      "cuetools"
      "shntool"
      "flac"
      "tesseract"
      "tesseract-lang"
      "portaudio"
      "python"
      "python-tk"
      "gpac"
      "go"
      "chafa" # Image viewer for the terminal
      "ncdu" # Disk usage analyzer
      "llama.cpp" # LLM inference in C/C++ (llama-cli, llama-server)
    ];
    taps = [
      {
        name = "CassetteLab/cassette";
        trusted = true;
      }
      {
        name = "lab421/tap";
        trusted = true;
      }
      {
        name = "nolight132/tap";
        trusted = true;
      }
      {
        name = "stablyai/orca";
        trusted = true;
      }
    ];
  };

  # Add WebStorm icon to the dock
  system.defaults.dock.persistent-apps = [
    "/Applications/WebStorm.app"
    "/Applications/Otty.app"
  ];

  # Auto-hide the native macOS menu bar: StableBar takes its place at the top of the screen
  system.defaults.NSGlobalDomain._HIHideMenuBar = true;

  # StableBar auto-hides on the MacBook's built-in screen (always visible on external monitors)
  modules.homeManager.stablebar.revealOnHover = "builtIn";

  # Smaller top gap for OmniWM windows (the default 30 leaves room for an always-visible bar)
  modules.homeManager.omniwm.outerGapTop = 0;
}
