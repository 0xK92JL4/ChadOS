{ settings, ... }:
{
  imports = [
    ../../modules
    ./hardware-configuration.nix
    ./shared-partition.nix
    ./audio-eq.nix
  ];

  networking.hostName = settings.hostname;
  system.stateVersion = "25.11";
}
