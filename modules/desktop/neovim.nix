{ inputs, ... }: {
  desktop.neovim = {
    homeManager = {
      imports = [ inputs.nvf.homeModules.default ];
    };
    };
  };
}
