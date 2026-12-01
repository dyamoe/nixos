{my, ...}: let
  inherit (my.lib) symlinks;
in {
  my.outOfStoreSymlinks.home.".ssh" = symlinks.sources "cli/ssh" [
    "./config"
    "./id_ed25519_personal.pub"
  ];
}
