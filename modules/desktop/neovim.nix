{ inputs, ... }: {
  desktop.neovim = { user }: {
    homeManager =
      { lib, pkgs, ... }:
      let
        inherit (lib.generators) mkLuaInline;
        inherit (inputs.nvf.lib.nvim) dag;
      in
      {
        stylix.targets.nvf.plugin = "mini-base16";
        imports = [ inputs.nvf.homeModules.default ];
        programs.nvf = {
          enable = true;
          settings.vim = {
            options = import ./_nvf/opts.nix;
            luaConfigRC = {
              lspProgressTbl = import ./_nvf/luaConfigRC/lsp_progress_tbl.nix dag;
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
            statusline.lualine.enable = true;
            visuals.rainbow-delimiters.enable = true;
            diagnostics = {
              enable = true;
              config = {
                signs = true;
                underline = true;
                virtual_text = true;
                virtual_lines = false;
              };
            };
            git = {
              gitsigns.enable = true;
              git-conflict.enable = true;
            };
            lsp = {
              enable = true;
              formatOnSave = true;
              inlayHints.enable = true;
              nvim-docs-view.enable = true;
              otter-nvim.enable = true;
            };
            autocomplete.blink-cmp = {
              enable = true;
              setupOpts = {
                appearance.nerd_font_variant = "mono";
                completion.menu.draw = {
                  columns = mkLuaInline ''
                    {
                      { "kind_icon" },
                      { "label", "label_description", gap = 1 },
                      { "kind" },
                    }
                  '';
                  components.kind.text = mkLuaInline ''
                    function(ctx)
                       return "[" .. ctx.kind .. "]"
                    end
                  '';
                };
              };
              friendly-snippets.enable = true;
            };
            utility = {
              snacks-nvim = import ./_nvf/snacks.nix mkLuaInline user.realName;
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
