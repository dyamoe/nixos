{
  pkgs,
  lib,
  ...
}: let
  inherit (lib) getExe;
  inherit (lib.strings) makeSearchPath;

  unlockTarget = "graphical-session.target";
in {
  environment.systemPackages = with pkgs; [rbw bitwarden-desktop];

  systemd.user.services.rbw-unlock = {
    wantedBy = [unlockTarget];
    after = [unlockTarget];
    partOf = [unlockTarget];
    path = with pkgs; [pinentry-qt rbw];
    environment = {
      QT_PLUGIN_PATH = makeSearchPath "lib/qt-6/plugins" (with pkgs; [
        qt6Packages.qt6ct
        klassy
      ]);
    };
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
      ExecStart = "${getExe pkgs.rbw} unlock";
      Restart = "on-failure";
      RestartSec = 1;
    };
  };

  services.gnome.gcr-ssh-agent.enable = false;
  my.hjem.environment.sessionVariables = {
    SSH_AUTH_SOCK = "$XDG_RUNTIME_DIR/rbw/ssh-agent-socket";
  };
}
