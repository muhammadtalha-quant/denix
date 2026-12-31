{ inputs, ... }: {
  desktop.neovim = {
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
            options = import ./_nvf/opts.nix;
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
            git.gitsigns.enable = true;
            lsp = {
              enable = true;
              formatOnSave = true;
              inlayHints.enable = true;
              nvim-docs-view.enable = true;
              otter-nvim.enable = true;
            };
            autocomplete.blink-cmp = {
              enable = true;
              friendly-snippets.enable = true;
            };
            mini = import ./_nvf/mini.nix mkLuaInline;
            keymaps = import ./_nvf/keymaps.nix;
            augroups = import ./_nvf/augroups.nix;
            autocmds = import ./_nvf/autocmds.nix mkLuaInline;
          };
        };
      };
  };
}
