{
  imports = [ ./ipfs.nix ];

  services.ipfs-cluster = {
    enable = false;
    consensus = "crdt";
    openSwarmPort = true;
    secretFile = "/root/cluster.secret";
  };
}
