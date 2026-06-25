{ ... }:
{
  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/9E02-44F7";
    fsType = "vfat";
    options = [
      "fmask=0022"
      "dmask=0022"
    ];
  };

  fileSystems."/" = {
    device = "storage/v1/os";
    fsType = "zfs";
  };

  fileSystems."/root" = {
    device = "storage/v1/os/root";
    fsType = "zfs";
  };

  fileSystems."/usr" = {
    device = "storage/v1/os/usr";
    fsType = "zfs";
  };

  fileSystems."/opt" = {
    device = "storage/v1/os/opt";
    fsType = "zfs";
  };

  fileSystems."/lib64" = {
    device = "storage/v1/os/lib64";
    fsType = "zfs";
  };

  fileSystems."/srv" = {
    device = "storage/v1/os/srv";
    fsType = "zfs";
  };

  fileSystems."/var/cache" = {
    device = "storage/v1/os/var/cache";
    fsType = "zfs";
  };

  fileSystems."/home/marty" = {
    device = "storage/v1/os/home/marty";
    fsType = "zfs";
  };

  fileSystems."/nix/store" = {
    device = "storage/v1/os/nix/store";
    fsType = "zfs";
  };

  fileSystems."/var/log" = {
    device = "storage/v1/os/var/log";
    fsType = "zfs";
  };

  fileSystems."/etc/nixos" = {
    device = "storage/v1/os/etc/nixos";
    fsType = "zfs";
  };

  fileSystems."/var/lib/libvirt" = {
    device = "storage/v1/os/var/lib/libvirt";
    fsType = "zfs";
  };
}
