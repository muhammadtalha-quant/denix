{ den, ... }: {
  den.aspects.muhammadtalha = { user, ... }: {
    includes = [
      den.batteries.primary-user
      (den.batteries.user-shell "fish")
      den.aspects.swaywm-desktop
    ];
    user.hashedPasswordFile = user.hashedPasswordFile;
    provides.to-hosts.homeManager = {
      home.sessionVariables = {
        EDITOR = "nvim";
        SOPS_AGE_KEY_FILE = user.sopsAgeKeyFile;
        VISUAL = "nvim";
      };
      sops = {
        defaultSopsFile = ./secrets/users/${user.userName};
        defaultSopsFormat = "yaml";
        age.keyFile = user.sopsAgeKeyFile;
        secrets = {
          github_token = { };
          user_hashed_password = { };
        };
      };
      services.syncthing = {
        enable = true;
        overrideFolders = false;
        overrideDevices = false;
      };
    };
  };
}
