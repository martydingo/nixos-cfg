{ pkgs, ... }: {
  hardware.display = {
    edid = {
      packages = [
        (pkgs.runCommand "LC49G95T" { } ''
          mkdir -p "$out/lib/firmware/edid"
          base64 -d > "$out/lib/firmware/edid/LC49G95T.bin" <<'EOF'
          AP///////wBMLVNwUU1YQ///AQS1dyJ4OsclsUtGqCYOUFS/74BxT4EAgcCBgKnAswCVANHAGmgA
          oPA4H0AwIDoAqVBBAAAaAAAA/Qgy8B5mwgAKICAgICAgAAAA/ABMQzQ5Rzk1VAogICAgAAAA/wBI
          NFpUOTAwMjIxCiAgAgECAyLwRBBaP1wjCQcHgwEAAOMFwADmBgUBi3MS5QGLhJABVl4AoKCgKVAw
          IDUAqVBBAAAaWE0AuKE4FED4LEUAqVBBAAAedNYAoPA4QEAwIDoAqVBBAAAab8IAoKCgVVAwIDUA
          qVBBAAAaAAAAAAAAAAAAAAAAAAAAAAAAAAAAgnASeQAAAwFknPUCiP8TPwF/gB8AnwUuACAABwAv
          eQEI/xOfAC+AHwCfBVMAAgAJADO3AAj/E58AL4AfAJ8FKAACAAkA424BCP8JTwAHgB8AnwUqACAA
          BwCQxwEI/w6fAC+AHwA3BIYAAgAJAAAAAAAAAAAAAAAAAAAAAAAAAB2Q
          EOF
        '')
      ];
    };
    outputs."DP-1".edid = "LC49G95T.bin";
  };
  boot.kernelParams = [
    "drm.edid_firmware=DP-1:edid/LC49G95T.bin"
  ];
}
