{ inputs, ... }: {
  desktop.neovim = {
    homeManager = { lib, pkgs, ... }: {
      imports = [ inputs.nvf.homeModules.default ];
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
          utility = {
            snacks-nvim = {
              enable = true;
              setupOpts = {
                bigfile = {
                  enabled = true;
                };
                dashboard = {
                  enabled = true;
                  preset = {
                    pick = null;
                    keys = [
                      {
                        icon = " ";
                        key = "f";
                        desc = "Find File";
                        action = ":lua Snacks.dashboard.pick('files')";
                      }
                      {
                        icon = " ";
                        key = "n";
                        desc = "New File";
                        action = ":ene | startinsert";
                      }
                      {
                        icon = " ";
                        key = "g";
                        desc = "Find Text";
                        action = ":lua Snacks.dashboard.pick('live_grep')";
                      }
                      {
                        icon = " ";
                        key = "r";
                        desc = "Recent Files";
                        action = ":lua Snacks.dashboard.pick('oldfiles')";
                      }
                      {
                        icon = " ";
                        key = "q";
                        desc = "Quit";
                        action = ":qa";
                      }
                    ];
                    header = ''
                      ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
                      ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
                      ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
                      ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
                      ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
                      ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
                    '';
                  };
                  sections = [
                    { section = "header"; }
                    {
                      icon = " ";
                      title = "Start";
                      section = "keys";
                      indent = 2;
                      padding = 1;
                    }
                    {
                      icon = " ";
                      title = "Recent";
                      section = "recent_files";
                      indent = 2;
                      padding = 1;
                    }
                    {
                      icon = " ";
                      title = "Git Status";
                      section = "terminal";
                      enabled = lib.generators.mkLuaInline ''
                        function()
                            return Snacks.git.get_root() ~= nil
                        end
                      '';
                      cmd = "git status --short --branch --renames";
                      height = 5;
                      padding = 1;
                      ttl = 5 * 60;
                      indent = 3;
                    }
                  ];
                };
                explorer.enabled = true;
                indent.enabled = true;
                input.enabled = true;
                git.enabled = true;
                lazygit.enabled = true;
                notifier = {
                  enabled = true;
                  timeout = 3000;
                };
                picker.enabled = true;
                quickfile.enabled = true;
                scope.enabled = true;
                scroll.enabled = true;
                statuscolumn.enabled = true;
                words.enabled = true;
              };
            };
          };
        };
      };
    };
  };
}
