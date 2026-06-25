{ ... }:
{
  services.grafana = {
    settings = {
      security = {
        admin_user = "marty";
        admin_password = "$__file{/.passwd}";
        secret_key = "";
      };
      server = {
        http_addr = "0.0.0.0";
      };
    };
    enable = true;
  };
}
