{
  inputs,
  pkgs,
  my,
  ...
}: let
  inherit (my.lib) symlinks;

  system = pkgs.stdenv.hostPlatform.system;
in {
  environment.systemPackages = with pkgs; [
    vesktop
    inputs.discord-phoenix.packages.${system}.default
  ];

  my.outOfStoreSymlinks = {
    config.vesktop = symlinks.sources "desktop/discord" [
      "./settings.json"
      "./themes"
    ];
    data."discord-phoenix/sunbird" = symlinks.sources "desktop/discord/sunbird" [
      "./themes"
    ];
  };
}
