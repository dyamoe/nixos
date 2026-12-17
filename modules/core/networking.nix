{lib, ...}: let
  inherit (lib.modules) mkForce;

  nameservers = [
    "9.9.9.9"
    "149.112.112.112"
  ];
in {
  networking.networkmanager = {
    enable = true;
    dns = mkForce "none";
    settings.main.systemd-resolved = false;
  };

  services.avahi = {
    enable = true;
    nssmdns4 = true;
  };

  networking = {inherit nameservers;};

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "true";
      Domains = ["~."];
      DNSOverTLS = "true";
      FallbackDNS = nameservers;
    };
  };
}
