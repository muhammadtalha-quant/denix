mkLuaInline: [
  {
    event = [ "LspProgress" ];
    group = "QoLCmds";
    callback = mkLuaInline ''
      function(ev)
          local client = vim.lsp.get_client_by_id(ev.data.client_id)
          local value = ev.data.params.value
          if not client or type(value) ~= "table" then
            return
          end
          local p = progress[client.id]

          for i = 1, #p + 1 do
            if i == #p + 1 or p[i].token == ev.data.params.token then
              p[i] = {
                token = ev.data.params.token,
                msg = ("[%3d%%] %s%s"):format(
                  value.kind == "end" and 100 or value.percentage or 100,
                  value.title or "",
                  value.message and ("\n**%s**"):format(value.message) or ""
                ),
                done = value.kind == "end",
              }
              break
            end
          end

          local msg = {} 
          progress[client.id] = vim.tbl_filter(function(v)
            return table.insert(msg, v.msg) or not v.done
          end, p)

          local spinner = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
          vim.notify(table.concat(msg, "\n"), "info", {
            id = "lsp_progress",
            title = client.name,
            opts = function(notif)
              notif.icon = #progress[client.id] == 0 and " " or spinner[math.floor(vim.uv.hrtime() / (1e6 * 80)) % #spinner + 1]
            end,
          })
        end
    '';
    desc = "Use snacks.notifier to show lsp progress";
  }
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
]
