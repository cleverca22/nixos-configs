{ pkgs, ... }:

{
  services = {
    nginx = {
      additionalModules = [ pkgs.nginxModules.vts ];
      appendHttpConfig = ''
        vhost_traffic_status_zone;
      '';
      virtualHosts = {
        "thin-router" = {
          locations = {
            "/status/" = {
              extraConfig = ''
                allow 10.0.0.11;
                deny all;
                vhost_traffic_status_display;
                vhost_traffic_status_display_format html;
              '';
            };
          };
        };
      };
    };
  };
}
