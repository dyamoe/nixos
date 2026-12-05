{prev, ...}: {
  hyprpicker = prev.hyprpicker.overrideAttrs (finalAttrs: _: {
    version = "0.4.7";
    src = prev.fetchFromGitHub {
      owner = "hyprwm";
      repo = "hyprpicker";
      tag = "v${finalAttrs.version}";
      hash = "sha256-ABumeksE8Bvtdb6g4vJ2jA9BLlYHnXU86VAuKJhBPoY=";
    };
  });
}
