{
  desktop.vscode.homeManager =
    {
      lib,
      pkgs,
      ...
    }:
    let
      pluginDRV = pkgs.vimPlugins.friendly-snippets;
      snippetsJSON = (lib.fromJSON (lib.readFile "${pluginDRV}/package.json")).contributes.snippets;
      languages = map (
        snippet:
        if (builtins.isList snippet.language && builtins.length snippet.language == 1) then
          builtins.head snippet.language
        else
          snippet.language
      ) snippetsJSON;
      snippets = map (snippetPath: lib.fromJSON (lib.readFile snippetPath)) (
        map (prefixlessAbsolutePath: "${pluginDRV}/" + prefixlessAbsolutePath) (
          map (relativePath: lib.removePrefix "./" relativePath) (map (snippet: snippet.path) snippetsJSON)
        )
      );
      langSnippets = builtins.foldl' lib.recursiveUpdate { } (
        lib.flatten (
          lib.zipListsWith (
            lang: snippet:
            if builtins.isList lang then
              (map (eachLangauge: { "${eachLangauge}" = snippet; }) lang)
            else
              { "${lang}" = snippet; }
          ) languages snippets
        )
      );
    in
    {
      programs.vscode = {
        enable = true;
        package = pkgs.vscode-fhs;
        mutableExtensionsDir = true;

        profiles.default = {
          mutableUserSettings = true;
          languageSnippets = langSnippets;
          globalSnippets = langSnippets.all;
          enableUpdateCheck = true;
          enableExtensionUpdateCheck = true;
          userSettings = {
            "breadcrumbs.enabled" = false;
            "chat.disableAIFeatures" = true;
            "direnv.restart.automatic" = true;
            "editor.bracketPairColorization.independentColorPoolPerBracketType" = true;
            "editor.detectIndentation" = false;
            "editor.formatOnSave" = true;
            "editor.insertSpaces" = true;
            "editor.lineNumbers" = "relative";
            "editor.minimap.enabled" = false;
            "editor.mouseWheelZoom" = true;
            "editor.smoothScrolling" = true;
            "editor.tabSize" = 4;
            "editor.wordWrap" = "on";
            "explorer.confirmDragAndDrop" = false;
            "extensions.experimental.affinity" = {
              "vscodevim.vim" = 1;
            };
            "files.autoSave" = "onFocusChange";
            "git.autoStash" = true;
            "git.autofetch" = true;
            "network.meteredConnection" = "off";
            "telemetry.editStats.details.enabled" = false;
            "telemetry.editStats.enabled" = false;
            "telemetry.feedback.enabled" = false;
            "window.density.layout" = "compact";
            "window.menuBarVisibility" = "compact";
            "workbench.activityBar.location" = "top";
            "workbench.colorTheme" = "Stylix";
            "workbench.editor.enablePreview" = false;
            "workbench.iconTheme" = "material-icon-theme";
            "workbench.productIconTheme" = "material-product-icons";
            "window.zoomLevel" = 1;
            "workbench.modernUIFrostedGlass" = false;
            "workbench.editor.titleScrollbarVisibility" = "hidden";
            "editor.scrollbar.horizontal" = "hidden";
            "editor.scrollbar.vertical" = "hidden";
            "terminal.integrated.hideOnStartup" = "always";
            "workbench.editor.restoreEditors" = false;
            "terminal.integrated.copyOnSelection" = true;
            "terminal.integrated.cursorBlinking" = true;
            "editor.fontLigatures" = true;
            "workbench.editor.restoreViewState" = false;
            "zenMode.restore" = false;
            "editor.copyWithSyntaxHighlighting" = false;
            "editor.guides.highlightActiveIndentation" = false;
            "editor.occurrencesHighlight" = "off";
            "editor.selectionHighlight" = false;
            "workbench.sideBar.location" = "right";
            "workbench.editor.scrollToSwitchTabs" = true;
            "editor.inertialScroll" = true;
            "window.menuStyle" = "native";
            "window.titleBarStyle" = "native";
            "workbench.startupEditor" = "none";
            "keyboard.dispatch" = "keyCode";
            "workbench.activityBar.iconClickBehavior" = "focus";
            "workbench.activityBar.compact" = true;
            "workbench.secondarySideBar.defaultVisibility" = "hidden";
            "editor.autoIndentOnPaste" = true;
            "window.customTitleBarVisibility" = "never";
            "editor.stickyScroll.enabled" = false;
            "git.openRepositoryInParentFolders" = "always";
            "vim.hlsearch" = true;
            "vim.smartRelativeLine" = true;
            "vim.useSystemClipboard" = true;
            "vim.handleKeys" = {
              "<C-b>" = false;
              "<C-o>" = false;
              "<C-n>" = false;
              "<C-j>" = false;
              "<C-k>" = false;
              "<C-d>" = true;
              "<C-s>" = false;
              "<C-z>" = false;
            };
          };
          extensions = with pkgs.vscode-extensions; [
            vscodevim.vim
            mkhl.direnv
            jnoortheen.nix-ide
            pkief.material-icon-theme
            pkief.material-product-icons
          ];
        };
      };
    };
}
