{pkgs, ...}: {
  my.jails.Telegram = {
    enable = true;
    bootstrapService.enable = true;
    package = pkgs.telegram-desktop;
    permissions = combinators:
      with combinators; [
        network
        qt
        gpu
        xdg-open
        xdg-desktop-portal
        tray

        (mkdir-readwrite (noescape "~/.local/share/TelegramDesktop"))

        (mkdir-readwrite (noescape "~/Downloads"))
        (mkdir-readwrite (noescape "~/Pictures"))
        (mkdir-readwrite (noescape "~/Documents"))
      ];
  };
}
