{
  den.schema.user =
    {
      lib,
      user,
      ...
    }:
    {
      options = {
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
        stylixTheme = lib.mkOption {
          type = lib.types.nullOr (
            lib.types.enum [
              "catppuccin-mocha"
              "catppuccin-latte"
              "gruvbox-dark"
              "gruvbox-light"
              "tokyo-night-dark"
              "tokyo-night-light"
              "rose-pine-moon"
              "rose-pine-dawn"
            ]
          );
          default = null;
        };
      };
    };
}
