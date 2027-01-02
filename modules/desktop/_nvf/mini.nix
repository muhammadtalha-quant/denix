mkLuaInline: {
  statusline.enable = true;
  icons.enable = true;
  move.enable = true;
  ai.enable = true;
  bracketed.enable = true;
  pairs.enable = true;
  hipatterns = {
    enable = true;
    setupOpts.highlighters = {
      fixme = {
        pattern = "%f[%w]()FIXME()%f[%W]";
        group = "MiniHipatternsFixme";
      };
      hack = {
        pattern = "%f[%w]()HACK()%f[%W]";
        group = "MiniHipatternsHack";
      };
      todo = {
        pattern = "%f[%w]()TODO()%f[%W]";
        group = "MiniHipatternsTodo";
      };
      note = {
        pattern = "%f[%w]()NOTE()%f[%W]";
        group = "MiniHipatternsNote";
      };
      hex_color = mkLuaInline "require('mini.hipatterns').gen_highlighter.hex_color()";
    };
  };
  surround.enable = true;
  tabline = {
    enable = true;
    setupOpts.format = mkLuaInline ''
      function(buf_id, label)
          local suffix = vim.bo[buf_id].modified and "* " or ""
          return require('mini.tabline').default_format(buf_id, label) .. suffix
      end
    '';
  };
  comment.enable = true;
  cursorword.enable = true;
  clue = {
    enable = true;
    setupOpts = {
      triggers = [
        {
          mode = [
            "n"
            "x"
          ];
          keys = "<Leader>";
        }
        {
          mode = [
            "n"
            "x"
          ];
          keys = "g";
        }
        {
          mode = [
            "n"
            "x"
          ];
          keys = "\"";
        }
        {
          mode = [
            "n"
            "x"
          ];
          keys = "`";
        }
        {
          mode = [
            "n"
            "x"
          ];
          keys = "\"";
        }
        {
          mode = [
            "i"
            "c"
          ];
          keys = "<C-r>";
        }
        {
          mode = [
            "n"
            "x"
          ];
          keys = "z";
        }
        {
          mode = "n";
          keys = "[";
        }
        {
          mode = "n";
          keys = "]";
        }
        {
          mode = "i";
          keys = "<C-x>";
        }
        {
          mode = "n";
          keys = "<C-w>";
        }
      ];
      clues = mkLuaInline ''
        {
            require('mini.clue').gen_clues.square_brackets(),
            require('mini.clue').gen_clues.builtin_completion(),
            require('mini.clue').gen_clues.g(),
            require('mini.clue').gen_clues.marks(),
            require('mini.clue').gen_clues.registers(),
            require('mini.clue').gen_clues.windows(),
            require('mini.clue').gen_clues.z(),
        }
      '';
      window = {
        delay = 250;
        config = {
          width = "auto";
          border = "rounded";
        };
      };
    };
  };
}
