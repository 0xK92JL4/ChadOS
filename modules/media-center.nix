{ pkgs, lib, settings, inputs, ... }:
let
  home = "/home/${settings.user}";

  media-center = pkgs.stdenv.mkDerivation {
    pname = "media-center";
    version = "1.0.0";
    src = inputs.media-center;

    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [ pkgs.SDL2 pkgs.yaml-cpp ];

    installPhase = ''
      runHook preInstall

      install -Dm755 build/bin/media-center \
        "$out/bin/media-center"

      runHook postInstall
    '';
  };

in
{
  environment.systemPackages = [ media-center ];

  home-manager.users.${settings.user}.home.activation.mediaCenterTheme =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      target="${home}/.config/media-center/theme.yml"

      if [ ! -e "$target" ]; then
        $DRY_RUN_CMD mkdir -p "$(dirname "$target")"
        $DRY_RUN_CMD cp ${inputs.media-center}/theme.yml "$target"
        $DRY_RUN_CMD chmod 644 "$target"
      fi
    '';
}

