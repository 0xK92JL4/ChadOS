{ settings, ... }:
{
  imports = [
    ../../modules
    ./hardware-configuration.nix
  ];

  networking.hostName = settings.hostname;
  system.stateVersion = "25.11";
}
