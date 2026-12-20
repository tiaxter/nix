{ config, lib, ... }:
let
  user = lib.escapeShellArg config.system.primaryUser;
in {
  # preActivation runs before every other step, including `brew bundle`,
  # so a new Mac gets Homebrew before nix-darwin uses it.
  system.activationScripts.preActivation.text = lib.mkBefore ''
    if ! [[ -x "/opt/homebrew/bin/brew" ]] && ! [[ -x "/usr/local/bin/brew" ]]; then
      echo >&2 "[+] Installing Homebrew"
      sudo --user=${user} --set-home /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    fi

    # Install Rosetta only when it is missing
    if ! [[ -e "/Library/Apple/usr/share/rosetta/rosetta" ]]; then
      echo >&2 "[+] Installing Rosetta"
      /usr/sbin/softwareupdate --install-rosetta --agree-to-license
    fi
  '';
}
