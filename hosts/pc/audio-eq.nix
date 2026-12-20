{ ... }:
let
  mkPreset = { id, description, file }: {
    name = "libpipewire-module-parametric-equalizer";

    args = {
      "equalizer.filepath" = "${file}";
      "equalizer.description" = description;

      "audio.channels" = 2;
      "audio.position" = [ "FL" "FR" ];

      "capture.props" = {
        "media.class" = "Audio/Sink";
        "node.name" = "eq_speakers_${id}";
        "node.description" = description;
      };

      "playback.props" = {
        "node.name" = "eq_speakers_${id}_output";
        "node.passive" = true;
      };
    };
  };
in {
  services.pipewire.extraConfig.pipewire."10-eq-presets" = {
    "context.modules" = [
      (mkPreset {
        id = "bass-boosted";
        description = "Speakers EQ - Bass Boosted";
        file = ./eq/bass-boosted.eq;
      })

      (mkPreset {
        id = "flat";
        description = "Speakers EQ - Flat";
        file = ./eq/flat.eq;
      })
    ];
  };
}
