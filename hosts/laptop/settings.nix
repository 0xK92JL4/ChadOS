{
  user = "chad";
  groups = [ "wheel" "networkmanager" "video" ];

  device = "/dev/nvme0n1";
  bootSize = "512M";
  rootSize = "50G";
  homeSize = "100%";
}
