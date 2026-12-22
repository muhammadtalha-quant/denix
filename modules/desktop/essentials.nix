{
  desktop.essentials = {
    nixos = {
      programs = {
        localsend = {
          enable = true;
          openFirewall = true;
        };
        gpu-screen-recorder.enable = true;
      };
    };
    homeManager = { lib, ... }: {
      programs = {
        eza = {
          enable = true;
          enableFishIntegration = true;
        };
        mpv.enable = true;
        fd.enable = true;
        bat.enable = true;
        starship = {
          enable = true;
          enableFishIntegration = true;
        };
        fzf = {
          enable = true;
          enableFishIntegration = true;

          # 1. File Widget (Ctrl+T)
          fileWidget.fish = {
            command = "fd --type f --hidden --follow --exclude .git";
            options = [
              "--preview 'bat --style=numbers --color=always --line-range :300 {}'"
              "--bind 'ctrl-/:change-preview-window(down|hidden|)'"
            ];
          };

          # 2. History Widget (Ctrl+R)
          historyWidget.fish = {
            command = null;
            options = [
              "--sort"
              "--exact"
              "--preview 'echo {}'"
              "--preview-window 'down:3:wrap'"
              "--bind 'ctrl-y:execute-silent(echo -n {2..} | wl-copy)+abort'"
            ];
          };

          changeDirWidget.fish = {
            command = "fd --type d --hidden --follow --exclude .git";
            options = [
              "--preview 'eza --tree --level=2 --icons --color=always {} | head -200'"
            ];
          };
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
