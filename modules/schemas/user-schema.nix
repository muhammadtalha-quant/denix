{
  den.schema.user = { lib, user, ... }: {
    options = {
      hashedPassword = lib.mkOption {
        type = lib.types.str;
        default = "$y$j9T$JMDotg00nZgcO/UsBUVjH1$8yU7JWkNluPN6Svjoi8WBwQ24JZOxwT3XZDQzUI52j8"; # 0
      };
      emailAddress = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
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
      cursor = lib.mkOption {
        type = lib.types.submodule {
          options = {
            name = lib.mkOption {
              type = lib.types.str;
              default = null;
            };
            package = lib.mkOption {
              type = lib.types.package;
              default = null;
            };
            size = lib.mkOption {
              type = lib.types.int;
              default = null;
            };
          };
        };
        default = { };
      };
    };
  };
}
