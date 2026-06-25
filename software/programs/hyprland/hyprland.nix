{ pkgs, ... }:
{
  programs.hyprland = {
    enable = true;
    xwayland.enable = false;
  };
}
