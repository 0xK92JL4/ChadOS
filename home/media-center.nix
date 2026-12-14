{ lib, inputs, ... }:
{
  home.activation.mediaCenterTheme =
    lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      target="$HOME/.config/media-center/theme.yml"

      if [ ! -e "$target" ]; then
        $DRY_RUN_CMD mkdir -p "$(dirname "$target")"
        $DRY_RUN_CMD cp ${inputs.media-center}/theme.yml "$target"
        $DRY_RUN_CMD chmod 644 "$target"
      fi
    '';
}
