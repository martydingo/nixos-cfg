{ pkgs, ... }:
{
  fonts.packages = with pkgs; [
    maple-mono.NF
    (google-fonts.override {
      fonts = [
        "Titillium Web"
        "Bai Jamjuree"
      ];
    })
  ];
}
