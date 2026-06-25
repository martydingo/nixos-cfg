{ ... }: {
  imports = [
    ./packages/packages.nix
    ./programs/programs.nix
    ./services/services.nix
  ];
}
