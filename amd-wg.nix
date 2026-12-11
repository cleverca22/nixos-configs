{
  networking = {
    firewall.allowedUDPPorts = [ 51822 ];
    wireguard = {
      interfaces = {
        wg0 = {
          privateKeyFile = "/root/blockfrost.wg.sec";
          ips = [ "10.6.0.2/16" ];
          listenPort = 51822;
          peers = [
            { # thinkpad
              allowedIPs = [ "10.6.0.4/32" ];
              publicKey = "3uT1mDtRHl+HCvzsXo8y1TtJZwb62iEedghCDxXx2l4=";
              endpoint = "10.0.0.55:51822";
            }
          ];
        };
      };
    };
  };
}
