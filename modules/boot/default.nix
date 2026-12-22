{ ... }:

{
  system.nixos.distroName = "ChadOS";

  hardware.enableRedistributableFirmware = true;

  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        editor = false;
        configurationLimit = 3;
      };

      efi.canTouchEfiVariables = true;
      timeout = 3;
    };
  };

  imports = [
    ./plymouth.nix
  ];
}
