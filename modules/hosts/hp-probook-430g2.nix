{ disko, ... }: {
  den.aspects.hp-probook-430g2 = { host }: {
    includes = [
      disko.ext4-simple
    ];
    nixos =
      { pkgs, ... }:
      {
        networking.firewall = {
          allowedTCPPorts = [
            53317
            22000
            22
          ];
          allowedUDPPorts = [
            53317
            22000
            21027
          ];
        };
        environment.sessionVariables = {
          SOPS_AGE_KEY_FILE = host.sopsAgeKeyFile;
        };
        hardware = {
          graphics = {
            enable = true;
            extraPackages = with pkgs; [
              intel-media-driver
            ];
          };
          bluetooth.enable = true;
          bluetooth.powerOnBoot = true;
        };
        hardware.facter.reportPath = ./hp-probook-430g2.json;
      };
  };
}
