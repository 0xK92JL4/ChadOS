{ pkgs, settings, inputs, ... }:
let
  home = "/home/${settings.user}";

  music-cli = pkgs.stdenv.mkDerivation {
    pname = "music-cli";
    version = "1.0.0";
    src = inputs.music-cli;

    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [ pkgs.sqlite pkgs.utf8proc ];

    makeFlags = [
      "PREFIX=${placeholder "out"}"
      "PLAYLISTS_DIR=${home}/.config/cmus/playlists"
      "DB_PATH=${home}/.local/share/cmus/music.db"
    ];
  };
in
{
  environment.systemPackages = [ music-cli ];
}

