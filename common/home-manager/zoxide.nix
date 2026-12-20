{
  # Enable zoxide.nix and configure it
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [ "--cmd cd" ]; # use "cd" alias
  };
}
