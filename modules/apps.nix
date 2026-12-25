{
  perSystem = { lib, pkgs, ... }: {
    apps.copy-noctalia-nix =
      let
        noctaliaNixStr = lib.generators.toPretty { } (
          lib.fromTOML (lib.readFile ./desktop/_dotfiles/noctalia/config.toml)
        );
        noctaliaNixStrFile = pkgs.writeText "noctalia.nix" noctaliaNixStr;
        generator = pkgs.writeShellScriptBin "copy-noctalia-nix" ''
          cfg=${noctaliaNixStrFile}
          cat $cfg | wl-copy
        '';
      in
      {
        type = "app";
        program = "${generator}/bin/copy-noctalia-nix";
        meta = {
          description = "Copy Noctalia Config Found in Repository as Nix";
        };
      };
  };
}
