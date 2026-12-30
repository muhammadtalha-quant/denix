{
   icons.enable = true;
   indentscope.enable = true;
   input.enable = true;
   move.enable = true;
   ai.enable = true;
   animate.enable = true;
   bracketed.enable = true;
   bufremove.enable = true;
   basics.enable = true;
   extra.enable = true;
   pick.enable = true;
   files.enable = true;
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
   statusline.enable = true;
   statuscolumn.enable = true;
   starter.enable = true;
   sessions.enable = true;
   snippets = {
     enable = true;
   };
   tabline.enable = true;
   trailspace.enable = true;
   cmdline.enable = true;
   comment.enable = true;
   completion.enable = true;
   cursorword.enable = true;
   visits.enable = true;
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
     };
   };
}
