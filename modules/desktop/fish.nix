{
  desktop.fish = { user }: {
    homeManager = { pkgs, ... }: {
      programs = {
        zoxide = {
          enable = true;
          enableFishIntegration = true;
        };
        fish = {
          enable = true;
          shellAbbrs = {
            ls = "eza --icons";
            lc = "eza --icons --code";
            lla = "eza -lgaoh --icons --git";
            ll = "eza -lgoh --icons --git";
            lf = "eza -goh --icons --only-files --show-symlinks --git";
            ldir = "eza -goh --icons --only-dirs --show-symlinks --git";
            laf = "eza -gaoh --icons --only-files --show-symlinks --git";
            ladir = "eza -gaoh --icons --only-dirs --show-symlinks --git";
            llaf = "eza -lgaoh --icons --only-files --show-symlinks --git";
            lladir = "eza -lgaoh --icons --only-dirs --show-symlinks --git";
            llf = "eza -lgoh --icons --only-files --show-symlinks --git";
            lldir = "eza -lgoh --icons --only-dirs --show-symlinks --git";
            la = "eza -ah --icons";
            lt = "eza --tree --git";
            "000" = "chmod 000";
            "644" = "chmod 644";
            "666" = "chmod 666";
            "755" = "chmod 755";
            "777" = "chmod 777";
            "000r" = "chmod -R 000";
            "644r" = "chmod -R 644";
            "666r" = "chmod -R 666";
            "755r" = "chmod -R 755";
            "777r" = "chmod -R 777";
            sn = "sudo nano";
            sv = "sudo nvim";
            v = "nvim";
            vi = "nvim";
            vim = "nvim";
            mkdir = "mkdir -p";
            sumkdir = "sudo mkdir -p";
            cp = "cp -Lrv";
            mv = "mv -v";
            rm = "rm -frv";
            less = "less -R";
            sucp = "sudo cp -Lirv";
            sumv = "sudo mv -iv";
            surm = "sudo rm -irv";
            cls = "clear";
          };
          preferAbbrs = true;
          shellAliases = {
            home = "cd ~";
            l = "";
            la = "";
            ls = "";
            ff = "fastfetch";
            gg = "ghgrab";
            dbui = "harlequin";
            ".." = "cd ..";
            "..." = "cd ../..";
            "...." = "cd ../../..";
            ns = "nix-search-tv print | fzf --preview 'nix-search-tv preview {}' --scheme history";
            envinit = "devenv init";
            redev = "devenv shell";
            cat = "bat";
            repl = "nix repl --expr 'let pkgs = import <nixpkgs> {}; in { inherit pkgs; inherit (pkgs) lib; }'";
            zls = "zellij ls";
            zn = "zellij --session";
            za = "zellij a";
            zk = "zellij k";
            zd = "zellij d";
            zda = "zellij da";
            zka = "zellij ka";
            nixos-switch = "nh os switch";
            nixos-boot = "nh os boot";
            nixos-purge = "nh clean all --keep 2 --keep-since 3d --optimise; sudo rm -frv /nix/var/nix/profiles/{system-*,per-user/*}; sudo mkdir -p /nix/var/nix/profiles/per-user/{root/channels,${user.userName}}";
            nixos-test = "nh os test";
            nixos-info = "nh os info";
            nixos-update = "nix flake update --flake $FLAKE_PATH";
          };
          shellInit = ''
            set -U fish_greeting
          '';
          plugins = with pkgs.fishPlugins; [
            {
              name = "autopair";
              inherit (autopair) src;
            }
          ];
          functions.clh.body = ''
            echo yes | history clear
            clear && fish
          '';
        };
      };
    };
  };
}
