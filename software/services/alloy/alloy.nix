{ ... }:
{
  environment.etc."alloy/config.alloy".text = ''
    loki.source.syslog "local" {

      listener {
        address  = "0.0.0.0:1514"
        protocol = "udp"
        labels   = { application = "screeps-syslog", component = "loki.source.syslog", protocol = "udp" }
      }

      forward_to = [loki.write.local.receiver]

    }

    loki.write "local" {
      endpoint {
          url = "http://192.168.88.253:3100/loki/api/v1/push"
        }
      }
  '';
  services.alloy = {
    enable = true;
  };
}
