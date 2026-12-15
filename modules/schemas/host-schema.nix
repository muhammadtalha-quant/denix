{
  den.schema.host =
    {
      config,
      lib,
      host,
      ...
    }:
    {
      options = {
        stateVersion = lib.mkOption {
          type = lib.types.str;
          default = "";
        };
        hashedPasswordFileRoot = lib.mkOption {
          type = lib.types.path;
          default = config.sops.secrets.root_hashed_password.path;
          readOnly = true;
        };
        sopsAgeKeyFile = lib.mkOption {
          type = lib.types.str;
          default = "/var/lib/sops/age-keys/${host.hostName}.age";
          readOnly = true;
        };
        timeZone = lib.mkOption {
          type = lib.types.str;
          default = "";
        };
        flakePath = lib.mkOption {
          type = lib.types.str;
          default = "/etc/nixos";
        };
        withLocalSSH = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        withTailscaleSSH = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        withFHSCompat = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        allowedTCPPorts = lib.mkOption {
          type = lib.types.listOf lib.types.port;
          default = [ ];
        };
        allowedUDPPorts = lib.mkOption {
          type = lib.types.listOf lib.types.port;
          default = [ ];
        };
        langLocale = lib.mkOption {
          type = lib.types.str;
          default = "en_US.UTF-8";
        };
        publicSSHKey = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        disko = lib.mkOption {
          type = lib.types.submodule {
            options = {
              device = lib.mkOption {
                type = lib.types.str;
                default = "";
              };
              swapSize = lib.mkOption {
                type = lib.types.str;
                default = "";
              };
            };
          };
        };
      };
    };
}
