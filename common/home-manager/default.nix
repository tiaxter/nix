{ config, pkgs, lib, ...}:
let
    cfg = config.modules.homeManager;

    # Extra PATH entries, shared by zsh/fish (home.sessionPath) and nushell
    extraPaths = [
      # Rex CLI (shipped inside the rex-app cask)
      "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS"
    ];

    # PATH for nushell, which does not load the nix-darwin/Homebrew environment set up for zsh
    nushellPaths = extraPaths ++ [
      "/opt/homebrew/bin"
      "/opt/homebrew/sbin"
      "${cfg.host.home}/.nix-profile/bin"
      "/etc/profiles/per-user/${cfg.host.username}/bin"
      "/run/current-system/sw/bin"
      "/nix/var/nix/profiles/default/bin"
      "/usr/local/bin"
      "/usr/bin"
      "/bin"
      "/usr/sbin"
      "/sbin"
    ];
in {
  # Params
  options.modules.homeManager = {
    host = {
      username = lib.mkOption {
        description = "Username used on the host";
        type = lib.types.str;
        default = "";
      };

      home = lib.mkOption {
        description = "Home directory path used on the host";
        type = lib.types.str;
        default = "";
      };
    };

    git = {
      username = lib.mkOption {
        description = "Username used in Git";
        type = lib.types.str;
        default = "";
      };
      email = lib.mkOption {
        description = "Email used in Git";
        type = lib.types.str;
        default = "";
      };
    };

    stablebar.revealOnHover = lib.mkOption {
      description = "StableBar bar.revealOnHover: displays where the bar hides until the pointer reaches the top edge ([] = always visible)";
      type = lib.types.anything;
      default = [ ];
    };

    omniwm.outerGapTop = lib.mkOption {
      description = "OmniWM top outer gap, in points";
      type = lib.types.int;
      default = 30;
    };
  };

  config = {
    # Home-manager settings
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      # Rename existing files that would be replaced by managed ones to <name>.backup instead of failing
      backupFileExtension = "backup";
      users."${cfg.host.username}" = {
        home.stateVersion = "23.05";

        imports = [
          ./zoxide.nix
          ./direnv.nix
          ./git.nix
          ./mise.nix
        ];

        # Set imported modules args
        modules.direnv.whitelistPrefix = "${cfg.host.home}";
        modules.git = cfg.git;

        # Extra PATH entries
        home.sessionPath = extraPaths;

        programs = {
          # Let Home Manager install and manage itself.
          home-manager.enable = true;

          # Enable zsh
          zsh.enable = true;

          # Enable fish shell
          fish.enable = true;

          # Nushell (default login shell; the binary comes from Homebrew)
          nushell = {
            enable = true;
            package = null;
            # Skip the welcome message
            settings.show_banner = false;
            extraEnv = ''
              $env.PATH = ($env.PATH | split row (char esep) | prepend ${builtins.toJSON nushellPaths} | uniq)
            '';
          };

          eza = {
            enable = true;
            git = true;
            icons = "auto";
          };
        };

        # Helix configuration
        xdg.configFile.helix.source = ./helix;

        # IdeaVIM configuration
        home.file.".ideavimrc".source = ./ideavim/.ideavimrc;

        # StableBar configuration: config.json is a read-only link, with per-profile overrides
        xdg.configFile."stablebar/config.json".text = builtins.toJSON (
          lib.recursiveUpdate (lib.importJSON ./stablebar/config.json) {
            bar.revealOnHover = cfg.stablebar.revealOnHover;
          }
        );

        # StableBar refuses package files that are links outside its folder, so packages are copied as real files
        home.activation.stablebarPackages = {
          after = [ "linkGeneration" ];
          before = [ ];
          data = ''
            run mkdir -p "$HOME/.config/stablebar/packages"
            run ${pkgs.coreutils}/bin/cp -R --remove-destination ${./stablebar/packages}/. "$HOME/.config/stablebar/packages/"
            run chmod -R u+w "$HOME/.config/stablebar/packages"
          '';
        };

        # OmniWM configuration (read-only links; OmniWM keeps writing its generated files and shell/default beside them)
        xdg.configFile."omniwm/settings.luau".text =
          let
            original = builtins.readFile ./omniwm/settings.luau;
            # The only "top = 30," in the file is gaps.outer.top
            topGap = "            top = 30,";
          in
          assert lib.assertMsg (lib.hasInfix topGap original) "omniwm/settings.luau: gaps.outer.top = 30 not found";
          builtins.replaceStrings [ topGap ] [ "            top = ${toString cfg.omniwm.outerGapTop}," ] original;
        xdg.configFile."omniwm/settings.toml".source = ./omniwm/settings.toml;
        xdg.configFile."omniwm/shell" = {
          source = ./omniwm/shell;
          recursive = true;
        };
      };
    };
  };
}
