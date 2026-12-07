{ pkgs, ... }:
let
  music-cli = pkgs.stdenv.mkDerivation {
    pname = "music-cli";
    version = "1.0.0";
    src = ../softwares/music-cli;
    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [ pkgs.sqlite pkgs.utf8proc ];
    makeFlags = [ "PREFIX=$(out)" ];
  };
in
{
  environment.systemPackages = [ music-cli ];
}
