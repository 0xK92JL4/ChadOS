{ ... }:
{
  fileSystems."/media" = {
    device = "/dev/disk/by-uuid/2448CCA748CC7956";
    fsType = "ntfs3";

    options = [
      "rw"
      "uid=1000"
      "gid=100"
      "umask=0022"
      "nofail"
    ];
  };
}
