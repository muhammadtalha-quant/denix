{ den, ... }: {
  den.aspects.muhammadtalha = { user, ... }: {
    includes = [
      den.batteries.primary-user
      (den.batteries.user-shell "fish")
      den.aspects.swaywm-desktop
    ];
    user.hashedPassword = user.hashedPassword;
    provides.to-hosts.homeManager = {
      home.sessionVariables = {
        EDITOR = "nvim";
        SOPS_AGE_KEY_FILE = "/var/lib/sops-nix/age/by-user/muhammadtalha.age";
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
