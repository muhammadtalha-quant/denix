{
  den.aspects.nixos-core = { host }: {
    nixos =
      {
        lib,
        pkgs,
        ...
      }:
      {
        boot = {
          loader = {
            systemd-boot.enable = true;
            efi.canTouchEfiVariables = true;
          };
          kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
          tmp.cleanOnBoot = lib.mkDefault true;
        };

        i18n = {
          defaultLocale = host.langLocale;
          extraLocaleSettings = {
            LC_ADDRESS = host.langLocale;
            LC_IDENTIFICATION = host.langLocale;
            LC_MEASUREMENT = host.langLocale;
            LC_MONETARY = host.langLocale;
            LC_NAME = host.langLocale;
            LC_NUMERIC = host.langLocale;
            LC_PAPER = host.langLocale;
            LC_TELEPHONE = host.langLocale;
            LC_TIME = host.langLocale;
          };
        };
        networking = {
          firewall.enable = true;
          networkmanager.enable = true;
        };
        nix = {
          settings = {
            experimental-features = [
              "nix-command"
              "flakes"
            ];
            trusted-users = [
              "root"
              "@wheel"
            ];
            allowed-users = [
              "@wheel"
              "root"
            ];
          };
          optimise = {
            automatic = true;
            dates = [ "09:00:00" ];
          };
        };
        services = {
          dbus.enable = true;
          envfs.enable = host.withFHSCompat;
          fail2ban = {
            enable = host.enableOpenSSH;
            maxretry = 3;
            bantime = "4h";
          };
          openssh = {
            enable = host.enableOpenSSH;
            generateHostKeys = true;
            hostKeys = [
              {
                type = "ed25519";
                path = "/etc/ssh/${host.hostName}_ed25519";
              }
              {
                type = "mldsa44-ed25519";
                path = "/etc/ssh/${host.hostName}_mldsa44_ed25519";
              }
            ];
            settings = {
              PasswordAuthentication = false;
              KbdInteractiveAuthentication = false;
              PermitRootLogin = "no";
            };
          };
        };

        hardware = {
          enableAllFirmware = true;
          enableAllHardware = true;
        };
        programs = {
          nh = {
            enable = true;
            flake = host.flakePath;
            clean = {
              enable = true;
              dates = "Mon *-*-* 09:00:00";
              extraArgs = "--keep 3 --keep-since 7d";
            };
          };
          vim.enable = lib.mkDefault true;
          nix-ld.enable = host.withFHSCompat;
          ssh = {
            startAgent = true;
            agentTimeout = "4h";
          };
        };

        environment = {
          sessionVariables = {
            LANG = host.langLocale;
            EDITOR = lib.mkDefault "vim";
            VISUAL = lib.mkDefault "vim";
            FLAKE_PATH = host.flakePath;
          };
          systemPackages = with pkgs; [
            nix-output-monitor
            sops
            age
            zip
            wget
            unzip
            git
          ];
        };
        time.timeZone = host.timeZone;
      };
  };
}
