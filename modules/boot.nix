{
  system.nixos.distroName = "ChadOS";
  boot.loader = {
    systemd-boot = {
      enable = true;
      editor = false;
    };
    efi.canTouchEfiVariables = true;
    timeout = 3;
  };
}
