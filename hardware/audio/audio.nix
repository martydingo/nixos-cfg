{ ... }:
{
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    systemWide = false;
    extraConfig = {
      pipewire = {
        "10-clock-rate" = {
          "context.properties" = {
            "default.clock.rate" = 192000;
            "audio.format" = "S32LE";
            "audio.position" = [
              "FR"
              "FL"
              "LFE"
            ];
          };
        };
      };
    };
  };
}
