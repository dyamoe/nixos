{pkgs, ...}: {
  virtualisation.containers = {
    enable = true;
    containersConf.settings = {
      engine.compose_warning_logs = false;
    };
    registries.settings = {
      unqualified-search-registries = ["docker.io"];
    };
  };

  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
    extraPackages = [pkgs.docker-compose];
  };
}
