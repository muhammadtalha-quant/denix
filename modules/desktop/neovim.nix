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
              };
            };
          };
          keymaps = [
            # snacks.picker ==> snacks global defaults
            {
              key = "<leader><space>";
              action = "function() Snacks.picker.smart() end";
              desc = "Smart Find Files";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>,";
              action = "function() Snacks.picker.buffers() end";
              desc = "Buffers";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>/";
              action = "function() Snacks.picker.grep() end";
              desc = "Grep";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>:";
              action = "function() Snacks.picker.command_history() end";
              desc = "Command History";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>n";
              action = "function() Snacks.picker.notifications() end";
              desc = "Notification History";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>e";
              action = "function() Snacks.explorer() end";
              desc = "File Explorer";
              lua = true;
              mode = "n";
            }
            # snacks.picker ==> find
            {
              key = "<leader>fb";
              action = "function() Snacks.picker.buffers() end";
              desc = "Buffers";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>fc";
              action = "function() Snacks.picker.files({ cwd = vim.fn.stdpath(\"config\") }) end";
              desc = "Find Config File";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>ff";
              action = "function() Snacks.picker.files() end";
              desc = "Find Files";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>fg";
              action = "function() Snacks.picker.git_files() end";
              desc = "Find Git Files";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>fp";
              action = "function() Snacks.picker.projects() end";
              desc = "Projects";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>fr";
              action = "function() Snacks.picker.recent() end";
              desc = "Recent";
              lua = true;
              mode = "n";
            }
            # snacks.picker ==> grep
            {
              key = "<leader>sb";
              action = "function() Snacks.picker.lines() end";
              desc = "Buffer Lines";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>sB";
              action = "function() Snacks.picker.grep_buffers() end";
              desc = "Grep Open Buffers";
              lua = true;
            }
            {
              key = "<leader>sg";
              action = "function() Snacks.picker.grep() end";
              desc = "Grep";
              lua = true;
              mode = "n";
            }
            {
              key = "<leader>sw";
              action = "function() Snacks.picker.grep_word() end";
              desc = "Visual selection or word";
              lua = true;
              mode = [
                "n"
                "x"
              ];
            }
            # snacks.picker ==> search
            {
              key = "<leader>s\"";
              action = "function() Snacks.picker.registers() end";
              desc = "Registers";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>s/";
              action = "function() Snacks.picker.search_history() end";
              desc = "Search History";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sa";
              action = "function() Snacks.picker.autocmds() end";
              desc = "Autocmds";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sb";
              action = "function() Snacks.picker.lines() end";
              desc = "Buffer Lines";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sc";
              action = "function() Snacks.picker.command_history() end";
              desc = "Command History";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sC";
              action = "function() Snacks.picker.commands() end";
              desc = "Commands";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sd";
              action = "function() Snacks.picker.diagnostics() end";
              desc = "Diagnostics";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sD";
              action = "function() Snacks.picker.diagnostics_buffer() end";
              desc = "Buffer Diagnostics";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sh";
              action = "function() Snacks.picker.help() end";
              desc = "Help Pages";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sk";
              action = "function() Snacks.picker.keymaps() end";
              desc = "Keymaps";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sl";
              action = "function() Snacks.picker.loclist() end";
              desc = "Location List";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sq";
              action = "function() Snacks.picker.qflist() end";
              desc = "Quickfix List";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>su";
              action = "function() Snacks.picker.undo() end";
              desc = "Undo History";
              mode = "n";
              lua = true;
            }
            # snacks.picker ==> language server
            {
              key = "gd";
              action = "function() Snacks.picker.lsp_definitions() end";
              desc = "Goto Definition";
              mode = "n";
              lua = true;
            }
            {
              key = "gD";
              action = "function() Snacks.picker.lsp_declarations() end";
              desc = "Goto Declaration";
              mode = "n";
              lua = true;
            }
            {
              key = "gr";
              action = "function() Snacks.picker.lsp_references() end nowait = true";
              desc = "References";
              mode = "n";
              lua = true;
            }
            {
              key = "gI";
              action = "function() Snacks.picker.lsp_implementations() end";
              desc = "Goto Implementation";
              mode = "n";
              lua = true;
            }
            {
              key = "gy";
              action = "function() Snacks.picker.lsp_type_definitions() end";
              desc = "Goto T[y]pe Definition";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>ss";
              action = "function() Snacks.picker.lsp_symbols() end";
              desc = "LSP Symbols";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>sS";
              action = "function() Snacks.picker.lsp_workspace_symbols() end";
              desc = "LSP Workspace Symbols";
              mode = "n";
              lua = true;
            }
            # snacks.picker ==> misc
            {
              key = "<leader>n";
              action = "function() Snacks.notifier.show_history() end";
              desc = "Notification History";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>bd";
              action = "function() Snacks.bufdelete() end";
              desc = "Delete Buffer";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>cR";
              action = "function() Snacks.rename.rename_file() end";
              desc = "Rename File";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>un";
              action = "function() Snacks.notifier.hide() end";
              desc = "Dismiss All Notifications";
              mode = "n";
              lua = true;
            }
            {
              key = "<leader>gg";
              action = "function() Snacks.lazygit() end";
              desc = "Lazygit";
              mode = "n";
              lua = true;
            }
          ];
        };
      };
    };
  };
}
