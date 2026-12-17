{
  pkgs,
  lib,
  ...
}: let
  inherit (lib) getExe;
in {
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        user = "greeter";
        command = "${getExe pkgs.tuigreet} --config ${./tuigreet.toml}";
      };
    };
  };
}
