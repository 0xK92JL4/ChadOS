{ settings, ... }:
{
  imports = [
    ../../modules
    ./hardware-configuration.nix
    ./shared-partition.nix
    ./audio-eq.nix
  ];

  boot.kernelParams = [ "plymouth.use-simpledrm" ];
  networking.hostName = settings.hostname;
  system.stateVersion = "25.11";
}
