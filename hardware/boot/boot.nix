let
  gpuIDs = [
    "10de:2684" # Graphics
    "10de:22ba" # Audio
  ];
in
{
  config,
  lib,
  pkgs,
  ...
}:
{
  # sudo edido drm.edid_firmware=HDMI-A-1:edid/edid.bin
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
    initrd = {
      availableKernelModules = [
        "nvme"
        "xhci_pci"
        "ahci"
        "usbhid"
      ];
      kernelModules = [
        "vfio_pci"
        "vfio"
        "vfio_iommu_type1"
      ];
    };
    kernel = {
      sysctl = {
        "net.ipv6.conf.br0.accept_ra" = 2;
        "net.ipv6.conf.br0.disable_ipv6" = 0;
        "net.ipv6.conf.br0.forwarding" = 1;
      };
    };

    kernelParams = [ "amd_iommu=on" ] ++ [ ("vfio-pci.ids=" + lib.concatStringsSep "," gpuIDs) ];

    loader = {
      efi = {
        canTouchEfiVariables = true;
      };

      systemd-boot = {
        enable = true;
      };
    };

    zfs = {
      forceImportRoot = true;
      extraPools = [ "storage" ];
    };

    extraModprobeConfig = ''
      blacklist nouveau
      options nouveau modeset=0
    '';
    extraModulePackages = [ ];
    kernelModules = [ "kvm-amd" ];
    supportedFilesystems = [ "zfs" ];
  };
}
