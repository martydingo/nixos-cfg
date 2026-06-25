{
  config,
  lib,
  pkgs,
  modulesPath,
  ...
}:

{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
    ./audio/audio.nix
    ./boot/boot.nix
    ./bluetooth/bluetooth.nix
    ./cpu/cpu.nix
    #      ./display/display.nix
    ./filesystems/filesystems.nix
    ./graphics/graphics.nix
    ./networking/networking.nix
  ];

  swapDevices = [ ];

  hardware.i2c.enable = true;

}
