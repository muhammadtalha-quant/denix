{
  inputs,
  lib,
  den,
  ...
}:
{
  den = {
    default = {
      includes = [
        den.batteries.hostname
        den.batteries.define-user
      ];

      nixos = { config, host, ... }: {
        users.mutableUsers = false;
        imports = [
          inputs.home-manager.nixosModules.home-manager
          inputs.sops-nix.nixosModules.sops
        ];
        nixpkgs.config.allowUnfree = true;
        home-manager = {
          useGlobalPkgs = true;
          useUserPackages = true;
          backupFileExtension = "backup";
          sharedModules = [
            inputs.sops-nix.homeManagerModules.sops
          ];
        };
        sops = {
          defaultSopsFile = ./secrets/hosts/${host.hostName}.yaml;
          defaultSopsFormat = "yaml";
          age.keyFile = host.sopsAgeKeyFile;
          secrets.root_hashed_password = {
            neededForUsers = true;
          };
        };
        users.users.root.hashedPasswordFile = config.sops.secrets.root_hashed_password.path;
        system.stateVersion = host.stateVersion;
      };
      homeManager = { host, ... }: {
        programs.home-manager.enable = true;
        home.pointerCursor.enable = true;
        home.stateVersion = host.stateVersion;
      };
    };

    schema.user.classes = lib.mkDefault [ "homeManager" ];
    schema.host.includes = [
      den.aspects.nixos-core
      den.batteries.user-aspects
      den.batteries.mutual-provider
    ];
  };
}
