{ ... }:
{
  services.prometheus = {
    globalConfig.scrape_interval = "15s";
    scrapeConfigs = [
      {
        job_name = "screeps-exporter";
        static_configs = [
          {
            targets = [ "192.168.88.253:8000" ];
          }
        ];
        metrics_path = "/";

      }
    ];
    enable = true;
  };
}
