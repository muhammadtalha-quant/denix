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
}
