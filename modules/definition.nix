{
  den.hosts = {
    x86_64-linux.hp-probook-430g2 = {
      stateVersion = "26.05";
      timeZone = "Asia/Karachi";
      flakePath = "/home/muhammadtalha/denix";
      enableOpenSSH = true;
      disko = {
        device = "/dev/sda";
        swapSize = "4G";
      };
      users = {
        muhammadtalha = {
          realName = "Muhammad Talha";
          emailAddress = "muhammadtalha.quant@gmail.com";
          publicSSHKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG78KhMD4iwhUM2wROG+YAg1f8N6ydfVkN8oNPonh8jm muhammadtalha@hp-probook-430g2";
          stylixTheme = "catppuccin-mocha";
        };
      };
    };
  };
}
