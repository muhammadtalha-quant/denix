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
  tabline.enable = true;
  comment.enable = true;
  cursorword.enable = true;
}
