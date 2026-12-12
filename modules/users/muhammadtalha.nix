{ den, ... }: {
  den.aspects.muhammadtalha = { user, ... }: {
    includes = [
      den.batteries.primary-user
      (den.batteries.user-shell "fish")
      den.aspects.swaywm-desktop
    ];
    user.hashedPassword = user.hashedPassword;
    provides.to-hosts.homeManager = {
      sessionVariables = {
        EDITOR = "nvim";
        VISUAL = "nvim";
      };
      services.syncthing = {
        enable = true;
        overrideFolders = false;
        overrideDevices = false;
      };
    };
  };
}
