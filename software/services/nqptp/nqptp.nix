{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ nqptp ];

  systemd.services.nqptp = {
    # Unit = {
    description = "NQPTP -- Not Quite PTP";
    # Before = [ "shairport-sync.service" ];
    after = [
      "network.target"
      "network-online.target"
    ];
    wants = [ "network-online.target" ];
    wantedBy = [ "multi-user.target" ];
    # };
    # install = {
    # };
    serviceConfig = {
      ExecStart = "${pkgs.nqptp}/bin/nqptp";
      Restart = "on-failure";
      # RuntimeDirectory = "/home/marty/.config/shairport-sync";
      AmbientCapabilities = "cap_net_bind_service";
      CapabilityBoundingSet = "cap_net_bind_service";
      # SecureBits="keep-caps";
    };
  };
}
