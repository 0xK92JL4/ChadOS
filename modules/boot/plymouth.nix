{ pkgs, ... }:

let
  chadOsTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "chad-os-plymouth";
    version = "1.0";

    src = ../../assets/plymouth/chad-os-splash;

    dontBuild = true;

    installPhase = ''
      themeDir="$out/share/plymouth/themes/chad-os"

      mkdir -p "$themeDir/images"

      cp chad-os.script "$themeDir/chad-os.script"
      cp images/*.png "$themeDir/images/"

      cat > "$themeDir/chad-os.plymouth" <<EOF
[Plymouth Theme]
Name=Chad OS
Description=Chad OS animated splash
ModuleName=script

[script]
ImageDir=$themeDir/images
ScriptFile=$themeDir/chad-os.script
EOF
    '';
  };

in
{
  boot.plymouth = {
    enable = true;
    theme = "chad-os";
    themePackages = [ chadOsTheme ];
  };

  boot.kernelParams = [
    "quiet"
    "splash"
  ];

  boot.consoleLogLevel = 3;
}
