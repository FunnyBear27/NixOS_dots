{ config, pkgs, ... }:

{
	wayland.windowManager.sway = {
		enable = true;
		systemd.enable = true;
		wrapperFeatures.gtk = true;
		config = rec {
			modifier = "Mod4";

			terminal = "alacritty";
			menu = "wofi --show drun";
			
			window.hideEdgeBorders = "none";
			window.titlebar = false;

			gaps = {
				inner = 3;
				outer = 0;
				smartGaps = true;
			};

			focus.followMouse = "no";
			
			bars = [ 
				{
					mode = "invisible";
				}
			];
			assigns = {
				"3"  = [{ app_id = "firefox"; }];
				"4"  = [{ app_id = "thunderbird"; }];
				"5"  = [{ app_id = "Zotero"; }];
				"6"  = [{ app_id = "Obsidian"; }];
			};

			keybindings = let
        			mod = modifier;

      			in {
					"${mod}+Shift+Space" = "floating toggle";
        			"${mod}+Return" = "exec ${terminal}";
        			"${mod}+d"      = "exec ${menu}";        # the usual
        			"${mod}+Shift+e" = "exec swaymsg exit";   # logout
        			"${mod}+Shift+r" = "reload";
        			"${mod}+Shift+c" = "reload";             # common alternative
        			"${mod}+Shift+q" = "kill";               # Kill window
					"${mod}+1" = "workspace number 1";
					"${mod}+2" = "workspace number 2";
					"${mod}+3" = "workspace number 3";
					"${mod}+4" = "workspace number 4";
					"${mod}+5" = "workspace number 5";
					"${mod}+6" = "workspace number 6";
					"${mod}+7" = "workspace number 7";
					"${mod}+8" = "workspace number 8";
					"${mod}+9" = "workspace number 9";

					"${mod}+Shift+1" = "move container to workspace 1";
					"${mod}+Shift+2" = "move container to workspace 2";
					"${mod}+Shift+3" = "move container to workspace 3";
					"${mod}+Shift+4" = "move container to workspace 4";
					"${mod}+Shift+5" = "move container to workspace 5";
					"${mod}+Shift+6" = "move container to workspace 6";
					"${mod}+Shift+7" = "move container to workspace 7";
					"${mod}+Shift+8" = "move container to workspace 8";
					"${mod}+Shift+9" = "move container to workspace 9";

					"${mod}+h" = "focus left";
  					"${mod}+j" = "focus down";
  					"${mod}+k" = "focus up";
  					"${mod}+l" = "focus right";

  					"${mod}+Shift+h" = "move left";
 					"${mod}+Shift+j" = "move down";
  					"${mod}+Shift+k" = "move up";
  					"${mod}+Shift+l" = "move right";
					
					
      				# volume keys
      				"XF86AudioRaiseVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ +5%";
      				"XF86AudioLowerVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ -5%";
      				"XF86AudioMute"        = "exec pactl set-sink-mute @DEFAULT_SINK@ toggle";

      				# brightness keys
      				"XF86MonBrightnessUp"   = "exec brightnessctl set +10%";
      				"XF86MonBrightnessDown" = "exec brightnessctl set 10%-";
      			};
			input = {
				"1:1:AT_Translated_Set_2_keyboard" = {
					xkb_layout = "de,ru";
					xkb_variant = "nodeadkeys,";
					xkb_options = "grp:win_space_toggle";
				};
				"1133:45921:MX_Keys_Mac_Keyboard" = {
					xkb_layout = "de,ru";
					xkb_variant = "nodeadkeys,";
					xkb_options = "grp:win_space_toggle,lv3:rwin_switch";
					xkb_model = "apple";
				};
				"1739:52839:SYNA8022:00_06CB:CE67_Touchpad" = {
					natural_scroll = "enabled";
					clickfinger_button_map = "lrm";
					tap = "enabled";
					tap_button_map = "lrm";
				};
			};

		};
		 extraConfig = ''
      			bindsym Print exec sh -c '${pkgs.grim}/bin/grim -g "$(${pkgs.slurp}/bin/slurp)" - | ${pkgs.swappy}/bin/swappy -f -'
			bindsym Shift+Print exec sh -c '${pkgs.grim}/bin/grim - | ${pkgs.swappy}/bin/swappy -f -'
    		'';

	};

}
