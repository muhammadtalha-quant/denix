{
  den.hosts = {
    x86_64-linux.hp-probook-430g2 = {
      stateVersion = "26.05";
      timeZone = "Asia/Karachi";
      flakePath = "/home/muhammadtalha/denix";
      withLocalSSH = true;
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
      disko = {
        device = "/dev/sda";
        swapSize = "4G";
      };
      users = {
        muhammadtalha = {
          realName = "Muhammad Talha";
          emailAddress = "muhammadtalha.quant@gmail.com";
        };
      };
    };
  };
}
