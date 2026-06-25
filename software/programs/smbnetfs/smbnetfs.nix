{ pkgs, ... }:
{
  imports = [
    ./smb-secrets.nix
  ];

  programs.fuse = {
    userAllowOther = true;
  };

  networking.hosts = {
    "192.168.254.8" = [ "HomeAssistant" ];
  };

  environment = {
    systemPackages = with pkgs; [
      smbnetfs
    ];
    etc = {
      "smbnetfs/smb.conf" = {
        text = "# Samba is disabled.";
        mode = "600";
      };
      "smbnetfs/smbnetfs.host" = {
        text = ''
          host NAS visible=true
          host HomeAssistant visible=true
          host u365938.your-storagebox.de visible=true
          host u222322.your-storagebox.de visible=true
        '';
        mode = "600";
      };
      "smbnetfs/smbnetfs.conf" = {
        text = ''
          include			"smbnetfs.auth"
          include			"smbnetfs.host"
        '';
        mode = "600";
      };
    };
  };

  systemd.services.smbnetfs = {
    enable = true;
    # name = "smbnetfs";
    description = "Mount Samba Shares";
    wants = [
      "network-online.target"
    ];
    after = [
      "network-online.target"
    ];
    environment = {
      SMBNETFS_MOUNT_POINT = "/mnt";
    };
    serviceConfig = {
      ExecStart = "${pkgs.smbnetfs}/bin/smbnetfs -o config=/etc/smbnetfs/smbnetfs.conf -o allow_other -f $SMBNETFS_MOUNT_POINT";
      ExecStop = "/bin/fusermount -u $SMBNETFS_MOUNT_POINT";
    };
    wantedBy = [ "multi-user.target" ];
  };
}
