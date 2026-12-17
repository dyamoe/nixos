{lib, ...}: let
  inherit (lib.strings) concatStringsSep;

  ## tokyonight palette
  palette = [
    "16161e" # black (background)
    "f7768e" # red
    "9ece6a" # green
    "e0af68" # yellow
    "7aa2f7" # blue
    "bb9af7" # magenta
    "7dcfff" # cyan
    "a9b1d6" # white
  ];
  brightPalette = [
    "565f89" # bright black
    "ff899d" # bright red
    "9fe044" # bright green
    "ff9e64" # bright yellow -> orange
    "8db0ff" # bright blue
    "c7a9ff" # bright magenta
    "a4daff" # bright cyan
    "c0caf5" # bright white (foreground)
  ];
in {
  console.colors = palette ++ brightPalette;

  boot.loader.limine.style = {
    wallpapers = [];
    interface = {
      brandingColor = "7aa2f7";
      helpColor = "9ece6a";
      helpColorBright = "9fe044";
    };
    graphicalTerminal = {
      palette = concatStringsSep ";" palette;
      brightPalette = concatStringsSep ";" brightPalette;
      foreground = "a9b1d6";
      brightForeground = "c0caf5";
      background = "0016161e"; # TT=00 -> opaque
      brightBackground = "292e42";
    };
  };
}
