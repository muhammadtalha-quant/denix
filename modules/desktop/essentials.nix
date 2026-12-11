{
  desktop.essentials = {
    nixos = {
      programs = {
        localsend.enable = true;
        gpu-screen-recorder.enable = true;
      };
    };
    homeManager = { lib, ... }: {
      programs = {
        ripgrep.enable = true;
        starship = {
          enable = true;
          enableFishIntegration = true;
        };
        fastfetch = {
          enable = true;
          settings = lib.fromJSON (builtins.readFile ./_dotfiles/fastfetch/config.jsonc);
        };
        devenv = {
          enable = true;
          enableFishIntegration = true;
        };
        cava.enable = true;
        btop = {
          enable = true;
          settings = {
            update_ms = 100;
          };
        };
        television = {
          enable = true;
          enableFishIntegration = true;
        };
        nix-search-tv = {
          enable = true;
          settings = {
            indexes = [
              "nixpkgs"
              "home-manager"
              "noogle"
              "nixos"
            ];
          };
          enableTelevisionIntegration = true;
        };
      };
    };
  };
}
