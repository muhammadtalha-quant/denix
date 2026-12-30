{
  desktop.vscode.homeManager =
    {
      pkgs,
      ...
    }:

    {
      programs.vscode = {
        enable = true;
        package = pkgs.vscode-fhs;
        mutableExtensionsDir = true;
        profiles.default = {
          mutableUserSettings = true;
          enableUpdateCheck = true;
          enableExtensionUpdateCheck = true;
          userSettings = {
            "breadcrumbs.enabled" = false;
            "chat.disableAIFeatures" = true;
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
            "workbench.editor.restoreEditors" = true;
            "terminal.integrated.copyOnSelection" = true;
            "terminal.integrated.cursorBlinking" = true;
            "editor.fontLigatures" = true;
            "workbench.editor.restoreViewState" = true;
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
          };
          extensions = with pkgs.vscode-extensions; [
            jnoortheen.nix-ide
            pkief.material-icon-theme
            pkief.material-product-icons
          ];
        };
      };
    };
}
