{ settings, ... }:
{
  imports = [
    ../../modules
    ./hardware-configuration.nix
    ./disko.nix
    ./audio-eq.nix
  ];

  boot.kernelParams = [ "plymouth.use-simpledrm" ];
  networking.hostName = settings.hostname;
  system.stateVersion = "25.11";
}
