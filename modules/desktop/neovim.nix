{ inputs, ... }: {
  desktop.neovim = {
    homeManager = {
      imports = [ inputs.nvf.homeModules.default ];
    };
    programs.nvf = {
      enable = true;
      settings.vim = {
        options = {
          splitbelow = true;
          splitright = true;
          termguicolors = true;
          tm = 500;
          updatetime = 300;
          shiftwidth = 4;
          tabstop = 4;
          autoindent = true;
          wrap = true;
          signcolumn = "yes";
          mouse = "nvi";
          cmdheight = 1;
          number = true;
          relativenumber = true;
          scrolloff = 8;
          sidescrolloff = 8;
          expandtab = true;
          smartindent = true;
          exrc = true;
          showmode = false;
          linebreak = true;
          breakindent = true;
          confirm = true;
          ignorecase = true;
          smartcase = true;
          undofile = true;
          swapfile = true;
          inccommand = "split";
          fillchars.eob = " ";
          cursorline = true;
          cursorlineopt = "number";
        };
        clipboard = {
          enable = true;
          providers.wl-copy.enable = true;
          registers = "unnamedplus";
        };
        debugger.nvim-dap = {
          enable = true;
          ui.enable = true;
        };
        diagnostics = {
          enable = true;
          config = {
            signs = true;
            underline = true;
            virtual_text = false;
            virtual_lines = true;
          };
        };
      };
    };
  };
}
