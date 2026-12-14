{ pkgs, inputs, ... }:
let
  media-center = pkgs.stdenv.mkDerivation {
    pname = "media-center";
    version = "1.0.0";
    src = inputs.media-center;

    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [ pkgs.SDL2 pkgs.yaml-cpp ];

    installPhase = ''
      install -Dm755 build/bin/media-center "$out/bin/media-center"
    '';
  };
in
{
  environment.systemPackages = [ media-center ];
}
