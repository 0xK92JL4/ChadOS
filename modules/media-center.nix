{ pkgs, inputs, ... }:
let
  media-center = pkgs.stdenv.mkDerivation {
    pname = "media-center";
    version = "1.0.0";
    src = inputs.media-center;

    nativeBuildInputs = [ pkgs.pkg-config pkgs.ruby ];
    buildInputs = [ pkgs.SDL2 ];
    postPatch = "patchShebangs tools";

    makeFlags = [ "PREFIX=${placeholder "out"}" ];
  };
in
{
  environment.systemPackages = [ media-center ];
}
