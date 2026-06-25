{ ... }: {
  imports = [
    ./avahi/avahi.nix
    ./openssh/openssh.nix
    ./nqptp/nqptp.nix
    ./prometheus/prometheus.nix
    ./grafana/grafana.nix
    ./geoclue2/geoclue2.nix
    ./loki/loki.nix
    ./alloy/alloy.nix
    # ./shairport-sync/shairport-sync.nix
  ];
}
