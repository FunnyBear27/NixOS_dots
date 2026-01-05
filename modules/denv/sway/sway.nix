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

			gaps = {
				inner = 3;
				outer = 0;
				smartGaps = true;
			};
			
			bars = [ 
				{
					mode = "invisible";
				}
			];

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
					xkb_layout = "de";
					xkb_variant = "nodeadkeys";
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
