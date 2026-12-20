{ config, pkgs, ... }: {
  imports = [
    ./pre-execution-script.nix
    ./homebrew.nix
    ./mac-os-settings.nix
    ./home-manager
  ];

  # Necessary for using flakes on this system.
  nix.settings = {
    experimental-features = "nix-command flakes";
    trusted-users = [ "root" config.system.primaryUser ];
    # extra-substituters = [
    #   "https://exo.cachix.org"
    #   "https://cache.nixos-cuda.org"
    # ];
    # extra-trusted-public-keys = [
    #   "exo.cachix.org-1:LA-CHIAVE-VERA="
    #   "cache.nixos-cuda.org-1:LA-CHIAVE-VERA="
    # ];
  };

  # Create /etc/zshrc that loads the nix-darwin environment.
  programs.zsh.enable = true;  # default shell on catalina
  # programs.fish.enable = true;

  # Remove old generations and deduplicate the store
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };
  nix.optimise.automatic = true;

  # Packages installed in the system profile
  environment.systemPackages = with pkgs; [
    vim
    neovim
    (callPackage ./pkgs/hidapitester.nix { })
  ];

  # Match the actual nixbld group GID on this system.
  ids.gids.nixbld = 350;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 4;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}
