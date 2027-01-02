{
  desktop.kitty = {
    homeManager = { lib, ... }: {
      programs = {
        kitty = {
          enable = true;
          font.size = lib.mkForce 14;
          shellIntegration.enableFishIntegration = true;
          enableGitIntegration = true;
          settings = {
            hide_window_decorations = true;
            confirm_os_window_close = 0;
            window_padding_width = 10;
            placement_strategy = "center";
            dynamic_background_opacity = false;
            cursor_shape = "beam";
            cursor_blink_interval = "0.5";
            cursor_stop_blinking_after = 0;
            cursor_trail = 3;
            cursor_trail_decay = "0.1 0.35";
            cursor_trail_start_threshold = 2;
            mouse_hide_wait = -1;
            scrollback = "never";
            enable_audio_bell = false;
            scrollback_lines = 100000;
            wheel_scroll_multiplier = "3.0";
            open_url_with = "xdg-open";
            url_style = "curly";
            detect_urls = true;
            notify_on_cmd_finish = "unfocused 10.0";
            tab_bar_style = "hidden";
          };
          keybindings = {
            "ctrl+shift+c" = "copy_to_clipboard";
            "ctrl+shift+v" = "paste_from_clipboard";
            "ctrl+shift+equal" = "change_font_size all +2.0";
            "ctrl+shift+minus" = "change_font_size all -2.0";
            "ctrl+shift+backspace" = "change_font_size all 0";

            "ctrl+shift+up" = "scroll_line_up";
            "ctrl+shift+down" = "scroll_line_down";
            "page_up" = "scroll_page_up";
            "page_down" = "scroll_page_down";
            "ctrl+shift+r" = "search_scrollback";
            "ctrl+shift+e" = "kitten hints --alphabet sadfjklewcmpgh";

            "ctrl+shift+enter" = "no_op";
            "ctrl+alt+enter" = "no_op";
            "ctrl+shift+t" = "no_op";
            "ctrl+shift+w" = "no_op";
            "ctrl+shift+home" = "no_op";
            "ctrl+shift+left" = "no_op";
            "ctrl+shift+right" = "no_op";
            "ctrl+alt+left" = "no_op";
            "ctrl+alt+right" = "no_op";
            "ctrl+alt+up" = "no_op";
            "ctrl+alt+down" = "no_op";
            "ctrl+left" = "no_op";
            "ctrl+right" = "no_op";
            "ctrl+up" = "no_op";
            "ctrl+down" = "no_op";
            "ctrl+shift+]" = "no_op";
            "ctrl+shift+[" = "no_op";
            "ctrl+shift+1" = "no_op";
            "ctrl+shift+2" = "no_op";
            "ctrl+shift+3" = "no_op";
            "ctrl+shift+4" = "no_op";
            "ctrl+shift+5" = "no_op";
            "ctrl+shift+6" = "no_op";
            "ctrl+shift+7" = "no_op";
            "ctrl+shift+8" = "no_op";
            "ctrl+shift+9" = "no_op";
            "ctrl+shift+0" = "no_op";
            "ctrl+shift+f7" = "no_op";
          };
        };
        zellij = {
          enable = true;
          extraConfig = ''
            plugins {
              about location="zellij:about"
                compact-bar location="zellij:bars" {
                    role "compact-bar"
              }
                configuration location="zellij:configuration"
                context-menu location="zellij:context-menu"
              filepicker location="zellij:strider" {
                    cwd "/"
                }
              plugin-manager location="zellij:plugin-manager"
               prompt location="zellij:prompt"
              session-manager location="zellij:session-manager"
             status-bar location="zellij:bars" {
                   role "status-bar"
              }
             strider location="zellij:strider"
               tab-bar location="zellij:bars" {
                  role "tab-bar"
             }
               welcome-screen location="zellij:session-manager" {
                  welcome_screen true
             }
            }
            load_plugins {
                zellij:bars {
                  role "link"
                }
            }
            web_client {
                font "monospace"
                cursor_blink true
              mac_option_is_meta false
            }
            default_mode "locked"
            serialize_pane_viewport true
            show_startup_tips false
            on_quit "detach"
            keybinds preset="unlock-first" unlock="Ctrl b" {
               normal {
                  bind "/" { SwitchToMode "scroll"; }
                 unbind "s"
               }
            }
            copy_command "wl-copy"
            support_kitty_graphics_protocol false
            web_sharing "disabled"
          '';
        };
      };
    };
  };
}
