{ den, ... }: {
  den.aspects.muhammadtalha = { user, ... }: {
    includes = [
      den.batteries.primary-user
      (den.batteries.user-shell "fish")
      den.aspects.swaywm-desktop
    ];
    user = { config, ... }: {
      hashedPasswordFile = config.sops.secrets.muhammadtalha_hashed_password.path;
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJ9gUkrQqOam+ivVFsmtQliJB3hnFknJ6NWejupupd/k"
      ];
    };

    provides.to-hosts.nixos = {
      programs.vim.enable = false;
      sops.secrets.muhammadtalha_hashed_password = {
        neededForUsers = true;
      };
    };
    provides.to-hosts.homeManager = { config, ... }: {
      home.sessionVariables = {
        EDITOR = "nvim";
        SOPS_AGE_KEY_FILE = user.sopsAgeKeyFile;
        VISUAL = "nvim";
      };
      sops = {
        defaultSopsFile = ./../secrets/users/${user.userName}.yaml;
        defaultSopsFormat = "yaml";
        age.keyFile = user.sopsAgeKeyFile;
        secrets = {
          github_token = { };
        };
        templates = {
          "nixConfGhAuth".content = ''
            access-tokens = github.com=${config.sops.placeholder.github_token}
          '';
        };
      };
      nix.extraOptions = ''
        !include ${config.sops.templates."nixConfGhAuth".path}
      '';
      services.syncthing = {
        enable = true;
        overrideFolders = false;
        overrideDevices = false;
      };
    };
  };
}
