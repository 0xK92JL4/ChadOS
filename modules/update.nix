{ settings, ... }:
{
  system.autoUpgrade = {
    enable = true;
    flake = "/home/${settings.user}/.sys#${settings.hostname}";
    flags = [ "--update-input" "nixpkgs" ];
    dates = "weekly";
    randomizedDelaySec = "45min";
    allowReboot = false;
  };

  # root runs the upgrade on a directory owned by the user
  programs.git = {
    enable = true;
    config.safe.directory = "/home/${settings.user}/.sys";
  };
}
