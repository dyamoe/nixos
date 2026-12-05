{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    wl-clipboard

    xwininfo

    awww
    cliphist
    swayidle

    drawy
    libreoffice
    obs-studio

    gammaray
    gparted
    iloader
  ];
}
