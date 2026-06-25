{ pkgs, ... }:
{
  imports = [
    ./kvmfr/kvmfr.nix
  ];

  environment.systemPackages = with pkgs; [
    git
    vim
    wget
    cifs-utils
    networkmanagerapplet
    hyprpolkitagent
    pwvucontrol
    nqptp
    icu.dev
    docker-compose
    android-tools
    nixfmt
  ];
}
