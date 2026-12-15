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
        users.users.root.hashedPasswordFile = host.hashedPasswordFileRoot;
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
          firewall = {
            enable = true;
            allowedTCPPorts = host.allowedTCPPorts;
            allowedUDPPorts = host.allowedUDPPorts;
          };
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
        services.dbus.enable = true;
        services = {
          openssh.enable = lib.mkIf (host.withTailscaleSSH || host.withLocalSSH) true;
          tailscale = lib.mkIf host.withTailscaleSSH {
            enable = true;
            openFirewall = true;
          };
          envfs.enable = lib.mkIf host.withFHSCompat true;
        };
        programs.nix-ld.enable = lib.mkIf host.withFHSCompat true;
        hardware = {
          enableAllFirmware = true;
          enableAllHardware = true;
        };
        programs.nh = {
          enable = true;
          flake = host.flakePath;
          clean = {
            enable = true;
            dates = "Mon *-*-* 09:00:00";
            extraArgs = "--keep 3 --keep-since 5d";
          };
        };
        programs.vim.enable = true;
        environment = {
          sessionVariables = {
            LANG = host.langLocale;
            EDITOR = lib.mkDefault "vim";
            VISUAL = lib.mkDefault "vim";
            FLAKE_PATH = host.flakePath;
          };
          systemPackages = with pkgs; [
            nix-output-monitor
            nixd
            nixfmt
            sops
            age
            zip
            unzip
            git
          ];
        };
        time.timeZone = host.timeZone;
      };
  };
}
