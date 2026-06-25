{ lib, ... }:
{
  networking = {
    nftables = {
      enable = true;
    };
    bridges = {
      "br0" = {
        interfaces = [
          "eno1"
          "vnet0"
        ];
      };
    };

    firewall = {
      enable = false;
    };

    networkmanager = {
      ensureProfiles = {
        profiles = {
          eno1 = {
            connection = {
              id = "eno1";
              type = "ethernet";
              autoconnect = false;
              controller = "35af0261-21ba-4718-a1b3-d3eba3c30d92";
              interface-name = "eno1";
              port-type = "bridge";
            };

            ethernet = {
              mac-address = "C8:7F:54:70:63:F7";
            };

            ipv4 = {
              method = "disabled";
            };

            ipv6 = {
              method = "disabled";
            };

            bridge-port = {
              path-cost = 5;
            };
          };

          br0 = {
            connection = {
              id = "br0";
              type = "bridge";
              autoconnect = true;
              interface-name = "br0";
            };

            ethernet = { };

            bridge = {
              stp = false;
            };

            ipv4 = {
              method = "auto";
            };

            ipv6 = {
              method = "auto";
            };
          };
        };
      };
      enable = true;
    };

    hostName = "desktop";
    hostId = "717CDF82";
    useDHCP = lib.mkDefault true;
  };
}
