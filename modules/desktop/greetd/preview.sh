#!/usr/bin/env bash
set -euo pipefail

repo=${1:-/home/narek/nixos}
cfg="$repo#nixosConfigurations.nixos-desktop"

readarray -t colors < <(nix eval --raw --apply 'builtins.concatStringsSep "\n"' "$cfg.config.console.colors")

trap 'printf "\e]R"; clear' EXIT
for i in "${!colors[@]}"; do
    printf '\e]P%x%s' "$i" "${colors[i]}"
done
clear

nix run "$cfg.pkgs.tuigreet" -- --mock --config "$repo/modules/desktop/greetd/tuigreet.toml"
