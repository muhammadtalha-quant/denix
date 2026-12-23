{
  den.schema.host =
    {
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
        enableOpenSSH = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        withFHSCompat = lib.mkOption {
          type = lib.types.bool;
          default = false;
        };
        langLocale = lib.mkOption {
          type = lib.types.str;
          default = "en_US.UTF-8";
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
