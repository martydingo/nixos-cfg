{ pkgs, ... }:
{
  services.geoclue2 = {
    appConfig = {
      waydroid-barq = {
        desktopID = "waydroid.com.furryapp.desktop";
        isAllowed = true;
        isSystem = false;
        users = [ ];
      };
    };

    enable = true;
    enable3G = false;
    enableCDMA = false;
    enableWifi = false;
    enableModemGPS = false;
    enableNmea = false;
    enableStatic = true;
    staticLatitude = -37.8186974;
    staticLongitude = 144.9468178;
    staticAltitude = 7;
    staticAccuracy = 1;
  };
}
