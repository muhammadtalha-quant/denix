{
  den.schema.user =
    {
      config,
      lib,
      user,
      ...
    }:
    {
      options = {
        hashedPasswordFile = lib.mkOption {
          type = lib.types.path;
          default = config.sops.secrets.user_hashed_password.path;
          readOnly = true;
        };
        emailAddress = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
        sopsAgeKeyFile = lib.mkOption {
          type = lib.types.str;
          default = "/var/lib/sops/age-keys/by-user/${user.userName}.age";
          readOnly = true;
        };
        home = lib.mkOption {
          type = lib.types.str;
          default = "/home/${user.userName}";
          readOnly = true;
        };
        realName = lib.mkOption {
          type = lib.types.str;
          default = user.userName;
        };
        publicSSHKey = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
        };
      };
    };
}
