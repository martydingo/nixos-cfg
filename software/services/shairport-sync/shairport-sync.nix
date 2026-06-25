{ pkgs, ... }:
{
  services.shairport-sync = {
    enable = true;
    package = pkgs.shairport-sync-airplay2;
    settings = {
      general = {
        name = "Office";
        output_backend = "pw";
        alac_decoder = "apple";
      };
    };
  };
}
