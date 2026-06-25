{ pkgs, ... }:
{
  security = {
    pam = {
      services = {
        "marty" = {
          enableGnomeKeyring = true;
        };
      };
    };
    sudo = {
      extraRules = [
        {
          users = [ "marty" ];
          commands = [
            {
              command = "ALL";
              options = [ "NOPASSWD" ];
            }
          ];
        }
      ];
    };
    polkit = {
      enable = true;
    };
  };
}
