{ pkgs, ... }:
{
  hardware = {
    amdgpu = {
      initrd.enable = true;
      opencl.enable = true;
    };
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        rocmPackages.clr.icd
        libva-utils
        libva-vdpau-driver
        libvdpau-va-gl
      ];
    };
  };

}
