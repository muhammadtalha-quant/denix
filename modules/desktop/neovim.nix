{ inputs, ... }: {
  desktop.neovim = { user }: {
    homeManager =
      { lib, pkgs, ... }:
      let
        mkLuaInline = lib.generators.mkLuaInline;
        dag = inputs.nvf.lib.nvim.dag;
      in
      {
        imports = [ inputs.nvf.homeModules.default ];
        programs.nvf = {
          enable = true;
          settings.vim = {
            options = {
              splitbelow = true;
              splitright = true;
              termguicolors = true;
              tm = 1500;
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
                  dashboard = {
                    enabled = true;
                    preset = {
                      pick = null;
                      keys = [
                        {
                          icon = " ";
                          key = "n";
                          desc = "New File";
                          action = ":ene | startinsert";
                        }
                        {
                          icon = " ";
                          key = "f";
                          desc = "Find File";
                          action = ":lua Snacks.dashboard.pick('files')";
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
                        !~* Welcome again, ${user.realName}! *~!
                      '';
                    };
                    sections = [
                      { section = "header"; }
                      {
                        section = "keys";
                        indent = 2;
                        padding = 1;
                      }
                      {
                        footer = "Made possible with NotAShelf/nvf";
                        align = "center";
                      }
                    ];
                  };
                  bigfile.enabled = true;
                  explorer.enabled = true;
                  indent.enabled = true;
                  input.enabled = true;
                  git.enabled = true;
                  lazygit.enabled = true;
                  notifier = {
                    enabled = true;
                    timeout = 3000;
                  };
                  picker = {
                    enabled = true;
                    layout = mkLuaInline ''
                        function()
                          local is_narrow = vim.o.columns < 120
                          local reserved_rows = (vim.o.laststatus > 0 and 1 or 0) + vim.o.cmdheight + 2
                          local max_height = math.max(10, vim.o.lines - reserved_rows)
                        
                          return {
                            preset = is_narrow and "vertical" or "default",
                            layout = {
                              width = is_narrow and 0.92 or 0.88,
                              height = math.min(math.floor(vim.o.lines * 0.85), max_height),
                              min_width = 0, 
                              min_height = 0
                            },
                          }
                        end
                    '';
                    win.preview.wo = {
                        wrap = true;
                        linebreak = true;
                    };
                  };
                  quickfile.enabled = true;
                  scope.enabled = true;
                  scroll.enabled = true;
                  statuscolumn.enabled = true;
                };
              };
            };
            git.gitsigns.enable = true;
            mini = {
                icons.enable = true;
                statusline.enable = true;
                ai.enable = true;
                bracketed.enable = true;
                comment.enable = true;
                cursorword.enable = true;
                pairs.enable = true;
                hipatterns = {
                    enable = true;
                    setupOpts.highlighters = {
                        fixme = { pattern = "%f[%w]()FIXME()%f[%W]"; group = "MiniHipatternsFixme"; };
                        hack  = { pattern = "%f[%w]()HACK()%f[%W]";  group = "MiniHipatternsHack"; };
                        todo  = { pattern = "%f[%w]()TODO()%f[%W]";  group = "MiniHipatternsTodo"; };
                        note  = { pattern = "%f[%w]()NOTE()%f[%W]";  group = "MiniHipatternsNote"; };
                        hex_color = mkLuaInline "require('mini.hipatterns').gen_highlighter.hex_color()";
                    };
                };
                surround.enable = true;
                tabline.enable = true;
                clue = {
                    enable = true;
                    setupOpts = {
                        triggers = [
                            { mode = [ "n" "x" ]; keys = "<Leader>"; }
                            { mode = [ "n" "x" ]; keys = "g"; }
                            { mode = [ "n" "x" ]; keys = "\""; }
                            { mode = [ "n" "x" ]; keys = "`"; }
                            { mode = [ "n" "x" ]; keys = "\""; }
                            { mode = [ "i" "c" ]; keys = "<C-r>"; }
                            { mode = [ "n" "x" ]; keys = "z"; }
                            { mode = "n"; keys = "["; }
                            { mode = "n"; keys = "]"; }
                            { mode = "i"; keys = "<C-x>"; }
                            { mode = "n"; keys = "<C-w>"; }
                        ];
                        clues = mkLuaInline '' {
                            require('mini.clue').gen_clues.square_brackets(),
                            require('mini.clue').gen_clues.builtin_completion(),
                            require('mini.clue').gen_clues.g(),
                            require('mini.clue').gen_clues.marks(),
                            require('mini.clue').gen_clues.registers(),
                            require('mini.clue').gen_clues.windows(),
                            require('mini.clue').gen_clues.z(),
                           }
                        '';
                    };
                };
            };
            augroups = [
              { name = "QoLCmds"; }
            ];
            autocmds = [
              {
                event = [
                  "BufLeave"
                  "FocusLost"
                ];
                group = "QoLCmds";
                callback = mkLuaInline ''
                  function(event)
                     local buf = event.buf
                     if
                       vim.bo[buf].modified
                       and vim.bo[buf].buftype == ""
                       and vim.bo[buf].modifiable
                       and not vim.bo[buf].readonly
                       and vim.fn.bufname(buf) ~= ""
                     then
                       vim.api.nvim_buf_call(buf, function()
                         vim.cmd("silent! update")
                       end)
                     end
                   end
                '';
                desc = "Autosave on buffer switch or focus loss";
              }
              {
                event = [
                  "FileType"
                ];
                group = "QoLCmds";
                desc = "Disable auto-comment on new lines";
                callback = mkLuaInline ''
                  function()
                    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
                  end
                '';
              }
              {
                event = [ "VimResized" ];
                group = "QoLCmds";
                desc = "Autoresize Splits";
                callback = mkLuaInline ''
                  function()
                    local current_tab = vim.fn.tabpagenr()
                    vim.cmd("tabdo wincmd =")
                    vim.cmd("tabnext " .. current_tab)
                  end
                '';
              }
              {
                event = [
                  "TermClose"
                  "TermLeave"
                  "FocusGained"
                ];
                group = "QoLCmds";
                desc = "Autoreload external changes";
                callback = mkLuaInline ''
                  function()
                    if vim.o.buftype ~= "nofile" then
                      vim.cmd("checktime")
                    end
                  end
                '';
              }
              {
                event = [ "BufWritePre" ];
                desc = "Autocreate missing directories";
                group = "QoLCmds";
                callback = mkLuaInline ''
                  function(event)
                    if event.match:match("^%w%w+:[\\/][\\/]") then
                      return
                    end
                    local file = vim.uv.fs_realpath(event.match) or event.match
                    vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
                  end
                '';
              }
              {
                event = [ "FileType" ];
                group = "QoLCmds";
                desc = "Easy quit with q";
                pattern = [
                  "help"
                  "lspinfo"
                  "man"
                  "notify"
                  "qf"
                  "checkhealth"
                  "startuptime"
                  "grug-far"
                ];
                callback = mkLuaInline ''
                  function(event)
                    vim.bo[event.buf].buflisted = false
                    vim.keymap.set("n", "q", "<Cmd>close<CR>", {
                      buffer = event.buf,
                      silent = true,
                      desc = "Quit buffer",
                    })
                  end
                '';
              }
              {
                event = [ "BufReadPost" ];
                group = "QoLCmds";
                desc = "Restore cursor to last known position";
                callback = mkLuaInline ''
                  function(event)
                    local exclude = { "gitcommit", "gitrebase", "svn", "hgcommit" }
                    local buf = event.buf
                    if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].last_loc then
                      return
                    end
                    vim.b[buf].last_loc = true
                    local mark = vim.api.nvim_buf_get_mark(buf, '"')
                    local lcount = vim.api.nvim_buf_line_count(buf)
                    if mark[1] > 0 and mark[1] <= lcount then
                      pcall(vim.api.nvim_win_set_cursor, 0, mark)
                    end
                  end
                '';
              }
              {
                event = [ "TextYankPost" ];
                group = "QoLCmds";
                desc = "Highlight yanked text";
                callback = mkLuaInline ''
                  function()
                      vim.hl.hl_op({ timeout = 150 })
                  end
                '';
              }
              {
                event = [ "BufWritePre" ];
                group = "QoLCmds";
                desc = "Disable undofile for temp files";
                pattern = [
                  "/tmp/*"
                  "*.tmp"
                  "*.bak"
                  "COMMIT_EDITMSG"
                  "MERGE_MSG"
                ];
                callback = mkLuaInline ''
                  function()
                     vim.opt_local.undofile = false
                  end
                '';
              }
              # these two are for helix like autoswitch between relative and absolute line number
              {
                event = [
                  "BufEnter"
                  "FocusGained"
                  "InsertLeave"
                  "WinEnter"
                ];
                group = "QoLCmds";
                callback = mkLuaInline ''
                  function()
                      if vim.wo.number and vim.api.nvim_get_mode().mode ~= "i" then
                        vim.wo.relativenumber = true
                      end
                  end
                '';
                desc = "Enable relative line number in normal mode";
              }
              {
                event = [
                  "BufLeave"
                  "FocusLost"
                  "InsertEnter"
                  "WinLeave"
                ];
                group = "QoLCmds";
                callback = mkLuaInline ''
                  function()
                    if vim.wo.number then
                      vim.wo.relativenumber = false
                    end
                  end
                '';
                desc = "Enable absolute line numbers in insert mode";
              }
              {
                event = [ "FileType" ];
                group = "QoLCmds";
                pattern = [
                  "text"
                  "plaintex"
                  "typst"
                  "gitcommit"
                  "markdown"
                  "quarto"
                ];
                callback = mkLuaInline ''
                  function()
                    vim.opt_local.wrap = true
                    vim.opt_local.spell = true
                  end
                '';
                desc = "Autowrap and Spellcheck on prose files";
              }
            ];
            keymaps = [
              # core workflow
              {
                key = "<C-s>";
                action = ''
                  function()
                    vim.cmd("write")
                    vim.cmd.stopinsert()
                  end
                '';
                lua = true;
                mode = [
                  "n"
                  "i"
                ];
                desc = "Save changes in buffer";
              }
              {
                 key = "<Esc>";
                 action = "function() vim.cmd('nohlsearch') return '<Esc>' end";
                 mode = [ "n" "x"];
                 lua = true;
                 expr = true;
                 desc = "Clear highlights";
              }
              {
                key = "<leader>q";
                action = "function() vim.cmd('wqa') end";
                lua = true;
                mode = "n";
                desc = "Quit Neovim";
              }
              {
                key = "<leader>w";
                action = "function() vim.cmd('wa') end";
                lua = true;
                mode = "n";
                desc = "Save changes in all buffer";
              }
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
                mode = "n";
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
                action = "function() Snacks.picker.lsp_references() end";
                nowait = true;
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
