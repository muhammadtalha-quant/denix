{
  desktop.foot = {
    homeManager = { pkgs, lib, ... }: {
      programs = {
        foot = {
          enable = true;
          server = {
            enable = true;
            systemdTarget = "sway-session.target";
          };
          settings = {
            scrollback = {
              lines = 100000;
              multiplier = 3.0;
            };
            desktop-notifications = {
              inhibit-when-focused = "yes";
              command = "${pkgs.libnotify}/bin/notify-send --wait --app-name \${app-id} --icon \${app-id} --category \${category} --urgency \${urgency} --expire-time \${expire-time} --hint STRING:image-path:\${icon} --hint BOOLEAN:suppress-sound:\${muted} --hint STRING:sound-name:\${sound-name} --replace-id \${replace-id} \${action-argument} --print-id -- \${title} \${body}";
            };
            cursor = {
              style = "beam";
              blink = "yes";
            };
            url = {
              launch = "xdg-open \${url}";
              label-letters = "sadfjklewcmpgh";
              osc8-underline = "url-mode";
            };
            mouse.hide-when-typing = "yes";
            csd = {
              preferred = "none";
            };
            main = {
              pad = "10x10 center";
              dpi-aware = lib.mkForce "yes";
              font-size-adjustment = 2.0;
            };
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
