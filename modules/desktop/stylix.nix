{ inputs, ... }:
{
  desktop.stylix = { user, ... }: {
    nixos =
      {
        pkgs,
        ...
      }:
      let
        themes = {
          catppuccin-mocha = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/catppuccin-mocha.jpg";
            hash = "sha256-tFjQMf4i4QAQmzpF0BjRvE78sndYOwgEr7p0gGJMDiI=";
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
          tokyo-night-dark = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/tokyo-night-dark.jpg";
            hash = "sha256-kW3P71M7uh0LSNiWIUXcX9H3P362kljR2xBr++ne+rU=";
          };
          tokyo-night-light = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/tokyo-night-light.jpg";
            hash = "sha256-iZyGah3CXSAnfmy5iOuM+utXAH82AyyY817tuX7zDNY=";
          };
          rose-pine-moon = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/rose-pine-moon.jpg";
            hash = "sha256-evTP3JPLTSWFiBGlS6FxLoKgpAQACRRkx7OXWq4zoEY=";
          };
          rose-pine-dawn = pkgs.fetchurl {
            url = "https://github.com/muhammadtalha-quant/denix/releases/download/wallpapers/rose-pine-dawn.jpg";
            hash = "sha256-aj4NILCjAQp61y/YHYsioU8j1jYGNh5Eoj5Io/EtDdk=";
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
          base16Scheme = "${pkgs.base16-schemes}/share/themes/${user.stylixTheme}.yaml";
          image = themes."${user.stylixTheme}";
          polarity =
            if
              (
                user.stylixTheme == "catppuccin-mocha"
                || user.stylixTheme == "gruvbox-dark"
                || user.stylixTheme == "tokyo-night-dark"
                || user.stylixTheme == "rose-pine-moon"
              )
            then
              "dark"
            else if
              (
                user.stylixTheme == "catppuccin-latte"
                || user.stylixTheme == "gruvbox-light"
                || user.stylixTheme == "tokyo-night-light"
                || user.stylixTheme == "rose-pine-dawn"
              )
            then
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
              if (user.stylixTheme == "gruvbox-dark" || user.stylixTheme == "gruvbox-light") then
                pkgs.gruvbox-plus-icons
              else if user.stylixTheme == "catppuccin-mocha" then
                pkgs.catppuccin-papirus-folders.override {
                  flavor = "mocha";
                  accent = "mauve";
                }
              else if user.stylixTheme == "catppuccin-latte" then
                pkgs.catppuccin-papirus-folders.override {
                  flavor = "latte";
                  accent = "mauve";
                }
              else if (user.stylixTheme == "tokyo-night-dark" || user.stylixTheme == "tokyo-night-light") then
                pkgs.papirus-icon-theme.override { color = "blue"; }
              else if (user.stylixTheme == "rose-pine-moon" || user.stylixTheme == "rose-pine-dawn") then
                pkgs.rose-pine-icon-theme
              else
                null;
            dark =
              if user.stylixTheme == "gruvbox-dark" then
                "Gruvbox-Plus-Dark"
              else if (user.stylixTheme == "catppuccin-mocha" || user.stylixTheme == "tokyo-night-dark") then
                "Papirus-Dark"
              else
                null;
            light =
              if user.stylixTheme == "gruvbox-light" then
                "Gruvbox-Plus-Light"
              else if (user.stylixTheme == "catppuccin-latte" || user.stylixTheme == "tokyo-night-light") then
                "Papirus-Light"
              else if (user.stylixTheme == "rose-pine-dawn" || user.stylixTheme == "rose-pine-moon") then
                user.stylixTheme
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
