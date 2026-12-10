{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.stdenv.mkDerivation {
      pname = "media-center";
      version = "1.0.0";
      src = ../softwares/media-center;

      nativeBuildInputs = [ pkgs.pkg-config pkgs.ruby ];
      buildInputs = [ pkgs.SDL2 ];

      postPatch = "patchShebangs tools";

      makeFlags = [ "PREFIX=${placeholder "out"}" ];
    })
  ];
}
