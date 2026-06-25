{ ... }: {
  imports = [
    ./fonts/fonts.nix
    ./nix/nix.nix
    ./nixpkgs/nixpkgs.nix
    ./time/time.nix
    ./security/security.nix
    ./virtualisation/virtualisation.nix
  ];
}
