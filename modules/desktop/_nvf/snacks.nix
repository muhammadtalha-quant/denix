mkLuaInline: name: {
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
          !~* Welcome again, ${name}! *~!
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
    bufdelete.enabled = true;
    quickfile.enabled = true;
    scope.enabled = true;
    scroll.enabled = true;
    statuscolumn.enabled = true;
  };
}
