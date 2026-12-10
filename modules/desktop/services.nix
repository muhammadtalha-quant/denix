{
  desktop.services = { host, user }: {
    nixos = { lib, ... }: {
      services = {
        power-profiles-daemon.enable = true;
        upower.enable = true;
        fprintd.enable = true;
        udisks2.enable = true;
        gnome.gnome-keyring.enable = true;
        gvfs.enable = true;
        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;
        };
        displayManager.noctalia-greeter = {
          enable = true;
          cursorTheme = {
            inherit (user.cursor) name;
            inherit (user.cursor) package;
          };
          settings = {
            cursor = {
              inherit (user.cursor) size;
            };
            keyboard.layout = lib.toLower (builtins.substring 3 2 host.langLocale);
          };
        };
        libinput.enable = true;
        pcscd.enable = true;
      };
      programs.seahorse.enable = true;
      security = {
        rtkit.enable = true;
        pam.services.greetd = {
          enableGnomeKeyring = true;
          fprintAuth = true;
        };
      };
    };
    homeManager = { };
  };
}
