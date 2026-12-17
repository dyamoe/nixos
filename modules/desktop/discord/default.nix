{
  inputs,
  my,
  ...
}: let
  inherit (my.lib) symlinks;
in {
  hjem.extraModules = [inputs.nixcord.hjemModules.nixcord];

  my.hjem.programs.nixcord = {
    enable = true;

    discord.phoenix = {
      enable = true;
      clientMod = "sunbird";
    };
    config.plugins.sunbird = {
      desktop-themes = {
        enable = true;
        theme = "file:tokyonight.theme.css";
      };
      anonymise-file-names.enable = true;
      blur-nsfw.enable = true;
      clear-urls.enable = true;
      fakenitro.enable = true;
      favorite-anything.enable = true;
      game-activity-toggle.enable = true;
      gif-names.enable = true;
      message-logger.enable = true;
      native-titlebar.enable = true;
      no-accidental-calls.enable = true;
      no-ads.enable = true;
      no-animations.enable = true;
      no-profile-themes.enable = true;
      no-telemetry.enable = true;
      relationship-notifier.enable = true;
      reverse-image-search.enable = true;
      scroll-speed-fix.enable = true;
      spotify-tweaks.enable = true;
    };

    vesktop.enable = true;
  };

  my.outOfStoreSymlinks = {
    data."discord-phoenix/sunbird" = symlinks.sources "desktop/discord/sunbird" [
      "./themes"
    ];
    config.vesktop = symlinks.sources "desktop/discord" [
      "./settings.json"
      "./themes"
    ];
  };
}
