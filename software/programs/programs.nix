{ ... }: {
  imports = [
    ./coolercontrol/coolercontrol.nix
    ./hyprland/hyprland.nix
    ./nix-ld/nix-ld.nix
    ./nm-applet/nm-applet.nix
    ./smbnetfs/smbnetfs.nix
    ./steam/steam.nix
    ./virt-manager/virt-manager.nix
  ];
}
