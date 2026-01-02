{ config, pkgs, ... }:

{
	wayland.windowManager.sway = {
		enable = true;
		wrapperFeatures.gtk = true;
		config = rec {
			modifier = "Mod4";
			terminal = "alacritty";
			menu = "wofi --show drun";

			keybindings = let
        			mod = modifier;
      			in {
        			"${mod}+Return" = "exec ${terminal}";
        			"${mod}+d"      = "exec ${menu}";        # the usual
        			"${mod}+Shift+e" = "exec swaymsg exit";   # logout
        			"${mod}+Shift+r" = "reload";
        			"${mod}+Shift+c" = "reload";             # common alternative

        # Optional: kill window
        			"${mod}+Shift+q" = "kill";


				"${mod}+Shift+s" = "exec grim -g \"$(slurp)\" - | wl-copy";

      				# volume keys
      				"XF86AudioRaiseVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ +5%";
      				"XF86AudioLowerVolume" = "exec pactl set-sink-volume @DEFAULT_SINK@ -5%";
      				"XF86AudioMute"        = "exec pactl set-sink-mute @DEFAULT_SINK@ toggle";

      				# brightness keys
      				"XF86MonBrightnessUp"   = "exec brightnessctl set +10%";
      				"XF86MonBrightnessDown" = "exec brightnessctl set 10%-";
      			};
			input = {
				"*" = {
					xkb_layout = "de";
					xkb_variant = "nodeadkeys";
				};
			};
		};
	};

}
