{ pkgs, inputs, ... }:

let
  ds4-remapper = pkgs.stdenv.mkDerivation {
    pname = "ds4-remapper";
    version = "1.0.0";
    src = inputs.ds4-remapper;

    nativeBuildInputs = [ pkgs.pkg-config ];
    buildInputs = [ pkgs.libevdev ];

    postPatch = ''
      substituteInPlace packaging/70-ds4-remapper.rules \
      --replace-fail "/bin/chmod" "${pkgs.coreutils}/bin/chmod"
    '';

    makeFlags = [
      "PREFIX=${placeholder "out"}"
      "UDEV_RULES_DIR=${placeholder "out"}/lib/udev/rules.d"
      "SYSTEMD_USER_DIR=${placeholder "out"}/lib/systemd/user"
      "MODULES_LOAD_DIR=${placeholder "out"}/lib/modules-load.d"
    ];
  };
in
{
  environment.systemPackages = [ ds4-remapper ];

  services.udev.packages = [ ds4-remapper ];
  systemd.packages = [ ds4-remapper ];
  systemd.user.services.ds4-remapper.wantedBy = [ "default.target" ];
  boot.kernelModules = [ "uinput" ];
}
