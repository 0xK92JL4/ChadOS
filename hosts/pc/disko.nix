{
  disko.devices.disk.main.content.partitions.shared = {
    size = "100%";
    content = {
      type = "filesystem";
      format = "ntfs";
      extraArgs = [ "-Q" "-L" "Chad" ];
    };
  };

  fileSystems."/media" = {
    device = "/dev/disk/by-label/Chad";
    fsType = "ntfs3";
    options = [ "rw" "uid=1000" "gid=100" "umask=0022" "nofail" ];
  };
}
