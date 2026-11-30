{ config, inputs, lib, pkgs, ... }:

let
  #flake = builtins.getFlake (toString ./.);
  #inputs = flake.inputs;
  #zfs-utils = builtins.getFlake "github:cleverca22/zfs-utils/master";
  #zfs-utils = flake.inputs.zfs-utils;
  zfs-utils = inputs.zfs-utils;
in {
  systemd = {
    services = {
      zfs-fragmentation = {
        serviceConfig.ExecStart = "${zfs-utils.packages.x86_64-linux.zfs-fragmentation}/bin/zfs-fragmentation";
        wantedBy = [ "multi-user.target" ];
        serviceConfig.Restart = "always";
      };
      dataset-exporter = {
        path = [ pkgs.zfs ];
        serviceConfig.ExecStart = "${zfs-utils.packages.x86_64-linux.dataset-exporter}/bin/dataset_exporter";
        wantedBy = [ "multi-user.target" ];
        serviceConfig.Restart = "always";
      };
    };
  };
  networking.firewall.allowedTCPPorts = lib.mkIf config.exporters.openFirewall [ 9103 3002 ];
}
