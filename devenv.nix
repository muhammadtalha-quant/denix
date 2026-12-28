{
  pkgs,
  lib,
  config,
  inputs,
  ...
}:

{
  stdenv = pkgs.stdenvNoCC;
  packages = [
    pkgs.nixfmt
  ];
  languages.nix.enable = true;
  scripts.cpn.exec = 
  let

        noctaliaNixStrFile = pkgs.writeText "noctalia.nix" 
        (lib.generators.toPretty { } (
          lib.fromTOML (lib.readFile ./modules/desktop/_dotfiles/noctalia/config.toml)
        ));
  in ''
    cfg=${noctaliaNixStrFile}
    cat $cfg | wl-copy
  '';
  scripts.cpt.exec = "eza --tree --git | wl-copy";
}
