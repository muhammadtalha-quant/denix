{
  desktop.foot = {
    nixos.programs.nautilus-open-any-terminal = {
      enable = true;
      terminal = "footclient";
    };
    homeManager.programs = {
      foot = {
        enable = true;
        server = {
          enable = true;
          systemdTarget = "sway-session.target";
        };
        settings = {
          scrollback = {
            lines = 100000;
          };
          csd = {
            preferred = "none";
          };
          main = {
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
			on_quit "ask_detach"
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
}
