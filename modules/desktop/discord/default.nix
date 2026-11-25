{
  pkgs,
  my,
  ...
}: let
  inherit (my.lib) symlinks;
in {
  environment.systemPackages = [pkgs.vesktop];

  my.outOfStoreSymlinks.config.vesktop = symlinks.sources "desktop/discord" [
    "./themes"
    "./settings.json"
  ];
}
