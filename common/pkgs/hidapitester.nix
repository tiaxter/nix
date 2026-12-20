# hidapitester: CLI to talk to HID devices (https://github.com/todbot/hidapitester)
{ stdenvNoCC, fetchurl, unzip }:
stdenvNoCC.mkDerivation rec {
  pname = "hidapitester";
  version = "0.7";

  # Pinned release: the hash fails the build if the file ever changes
  src = fetchurl {
    url = "https://github.com/todbot/hidapitester/releases/download/v${version}/hidapitester-macos-universal.zip";
    hash = "sha256-+4GmuajcZdqn/ZpmMpjP9FaylvhyAPeHe922EpitFqA=";
  };

  nativeBuildInputs = [ unzip ];
  unpackPhase = "unzip $src";
  installPhase = ''
    install -Dm755 hidapitester $out/bin/hidapitester
  '';
}
