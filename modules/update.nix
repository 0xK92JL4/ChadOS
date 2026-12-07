{
  system.autoUpgrade = {
    enable = true;
    flake = "/home/chad/.sys#pc";
    flags = [ "--update-input" "nixpkgs" ];
    dates = "weekly";
    randomizedDelaySec = "45min";
    allowReboot = false;
  };
}
