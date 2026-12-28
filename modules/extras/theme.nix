{ inputs, ... }:
{
  extras.theme = theme: {
    nixos =
      {
        pkgs,
        ...
      }:
      let
        themes = {
          catppuccin-mocha = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/catppuccin-mocha.jpg";
            hash = "sha256-1TnJAbwusArJRTv0dx6PEP/nk4fp5ivwDpNHc41doPA=";
          };
          catppuccin-latte = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/catppuccin-latte.jpg";
            hash = "sha256-Tmq2XyFl95/JXS00Jz+8QIg7lcQ7YUnmMfru5tjXRvU=";
          };
          gruvbox-light = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/gruvbox-light.jpg";
            hash = "sha256-j8R0xa5QjuuG7ZA7fLwIGpjOYZP4ZR4bmUMezcEl1tQ=";
          };
          gruvbox-dark = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/gruvbox-dark.jpg";
            hash = "sha256-j3MVGGwI2yWMt5UtBT60UCP9BNrUjAYOfJH0NHkOMY8=";
          };
        };
      in
      {
        imports = [
          inputs.stylix.nixosModules.stylix
        ];
        stylix = {
          overlays.enable = false;
          enable = true;
          base16Scheme = "${pkgs.base16-schemes}/share/themes/${theme}.yaml";
          image = themes."${theme}";
          polarity =
            if (theme == "catppuccin-mocha" || theme == "gruvbox-dark") then
              "dark"
            else if (theme == "catppuccin-latte" || theme == "gruvbox-light") then
              "light"
            else
              null;
          fonts = {
            serif = {
              package = pkgs.noto-fonts;
              name = "Noto Sans";
            };

            sansSerif = {
              package = pkgs.inter;
              name = "Inter Variable";
            };

            monospace = {
              package = pkgs.nerd-fonts.jetbrains-mono;
              name = "JetBrainsMono Nerd Font Mono";
            };

            emoji = {
              package = pkgs.noto-fonts-color-emoji;
              name = "Noto Color Emoji";
            };
          };
          icons = {
            enable = true;
            package =
              if (theme == "gruvbox-dark" || theme == "gruvbox-light") then
                pkgs.gruvbox-plus-icons
              else if theme == "catppuccin-mocha" then
                pkgs.catppuccin-papirus-folders.override {
                  flavor = "mocha";
                  accent = "mauve";
                }
              else if theme == "catppuccin-latte" then
                pkgs.catppuccin-papirus-folders.override {
                  flavor = "latte";
                  accent = "mauve";
                }
              else
                null;
            dark =
              if theme == "gruvbox-dark" then
                "Gruvbox-Plus-Dark"
              else if theme == "catppuccin-mocha" then
                "Papirus-Dark"
              else
                null;
            light =
              if theme == "gruvbox-light" then
                "Gruvbox-Plus-Light"
              else if theme == "catppuccin-latte" then
                "Papirus-Light"
              else
                null;
          };
          cursor = {
            name = "Bibata-Modern-Ice";
            package = pkgs.bibata-cursors;
            size = 26;
          };
        };
      };
    homeManager.stylix.targets = {
      sway.useWallpaper = false;
      gtk.extraCss = "* { border-radius: 0; }";
      nvf.plugin = "mini-base16";
    };
  };
}
