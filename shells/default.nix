{nixpkgs, ...} @ inputs: let
  system = "x86_64-linux";

  pkgs = nixpkgs.legacyPackages.${system};
  inherit (pkgs) lib;

  gitHooks = import ./git-hooks {
    inherit inputs pkgs lib;
  };
in {
  devShells.${system}.default = pkgs.mkShell {
    packages =
      gitHooks.enabledPackages
      ++ (with pkgs; [
        bashInteractive
        tack
      ]);
    shellHook =
      # bash
      ''
        git add --intent-to-add .
        ${gitHooks.shellHook}
      '';
  };
}
