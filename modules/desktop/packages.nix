{
  desktop.packages = {
    nixos = { pkgs, ... }: {
      fonts.packages = with pkgs; [
        newcomputermodern
      ];
      environment.systemPackages = with pkgs; [
        wl-mirror
        yq-go
        ripgrep
        libnotify
        wev
        ddcutil
        wl-clipboard
        nwg-displays
      ];
    };
    homeManager = { pkgs, ... }: {
      home.packages = with pkgs; [
        google-chrome
        nautilus
        papers
        peazip
        loupe
        harlequin
        video-downloader
        ghgrab
      ];
    };
  };
}
