{
  description = "nix-darwin + home-manager configuration for my Macs (personal and work profiles)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    # Nix-darwin
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home-manager
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nix-darwin, nixpkgs, home-manager }:
  let
    username = "tiaxter";
    email = "jerrytiapalmiotto@gmail.com";
    homeDirectory = "/Users/${username}";

    # Settings shared by every profile
    args = { uid }: {
      # Primary user for user-scoped system options; other modules read it from here
      system.primaryUser = username;

      modules.homeManager = {
        # Home and user data
        host = {
          username = "${username}";
          home = "${homeDirectory}";
        };

        # Git data
        git = {
          username = "${username}";
          email = "${email}";
        };
      };

      # Users settings
      users.users."${username}" = {
        name = "${username}";
        home = "${homeDirectory}";
        # Needed for nix-darwin to manage the login shell of this existing user (check it with `id -u`)
        inherit uid;
        # Nushell as login shell (installed by Homebrew)
        shell = "/opt/homebrew/bin/nu";
      };
      users.knownUsers = [ "${username}" ];
      environment.shells = [ "/opt/homebrew/bin/nu" ];

      # Set Git commit hash for darwin-version.
      system.configurationRevision = self.rev or self.dirtyRev or null;
    };

    mkDarwin = { profile, uid }: nix-darwin.lib.darwinSystem {
      modules = [
        home-manager.darwinModules.home-manager
        profile
        (args { inherit uid; })
      ];
    };
  in
  {
    # Build darwin flake using:
    # $ sudo darwin-rebuild switch --flake .#personal
    darwinConfigurations."personal" = mkDarwin { profile = ./profiles/personal; uid = 501; };

    # $ sudo darwin-rebuild switch --flake .#work
    darwinConfigurations."work" = mkDarwin { profile = ./profiles/work; uid = 501; };

    # $ nix fmt
    formatter.aarch64-darwin = nixpkgs.legacyPackages.aarch64-darwin.nixfmt-rfc-style;
  };
}
