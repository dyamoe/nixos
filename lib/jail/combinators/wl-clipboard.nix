{
  pkgs,
  combinators,
  ...
}:
with combinators; {
  wl-clipboard = compose [
    (add-pkg-deps [pkgs.wl-clipboard])
    wayland
  ];
}
