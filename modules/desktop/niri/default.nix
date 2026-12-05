{
  pkgs,
  flake,
  ...
}: {
  nixpkgs.overlays = [flake.overlays.hyprpicker];

  programs.niri.enable = true;

  environment.systemPackages = with pkgs; [
    xwayland-satellite
    hyprpicker
  ];

  my.hjem.environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
  };

  my.outOfStoreSymlinks.config.niri = "desktop/niri";
}
