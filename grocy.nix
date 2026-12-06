{
  services = {
    nginx.virtualHosts."grocy.earthtools.ca".extraConfig = ''
      access_log /var/log/nginx/grocy.earthtools.ca/access.log;
    '';
    grocy = {
      enable = true;
      hostName = "grocy.earthtools.ca";
      nginx.enableSSL = false;
      settings.currency = "CAD";
    };
  };
}
