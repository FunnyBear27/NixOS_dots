# https://www.mankier.com/1/git-config

{ config, pkgs, ... }:
{

	programs.waybar = {
  		enable = true;
		style = ./style.css;
		systemd.enable = true;
		settings = {
			mainBar = {
				layer = "top";
				position = "top";
				height = 30;
				modules-left = ["custom/launcher" "sway/mode" "sway/workspaces"];
				modules-center = [ "clock" ];
				modules-right = ["cpu" "memory" "temperature" "pulseaudio" "network" "battery" "sway/language" "tray"];
				
				       "sway/workspaces" = {
          					disable-scroll = true;
							format = "{icon}";
							all-outputs = true;

          					# show these even when empty
          					format-icons = {
            					"1" = "";
            					"2"  = "";
            					"3" = "󰈹";
            					"4" = "";
            					"5" = "";
            					"6"  = "󰧑";
            					"7"  = "󰚄";
            					"8"  = "󰚄";
            					"9"  = "󰚄";
          					};
							
							"persistent-workspaces" = {
							 	"1" = [ ];
    							"2" = [ ];
    							"3" = [ ];
   								"4" = [ ];
    							"5" = [ ];
    							"6" = [ ];
    							"7" = [ ];
    							"8" = [ ];
    							"9" = [ ];			
							};
        				};

				clock = { 
					format = "{:%a %d %b  %H:%M}"; 
					tooltip = false;
				};

				battery = {
					states = {
						"warning" = 30;
						"critical" = 10;
					};
					format = "{icon} {capacity}%";
					format-icons = ["󰁺" "󰁻" "󰁼" "󰁽" "󰁽" "󰁾" "󰂀" "󰂁" "󰂂" "󰁹"];
					format-charging = "󰂄 {capacity}%";
				};

    			network = {
					tooltip = true;
	
					format-wifi = "{icon} {signalStrength}%";
					format-icons = ["󰤟" "󰤢" "󰤢" "󰤨"];
					tooltip-format-wifi = "{essid}";

				format-ethernet = "󰈀 ";
					tooltip-format-ethernet = "{ipaddr} via {ifname}";

					format-disconnected = "⚠ offline";
				};

				memory = {
					format = " {used}Gb";
				};

				cpu = {
					format = " {usage}%";
				};

				temperature = {
					format = " {temperatureC}°C";
				};

    			pulseaudio = { 
					format = " {volume}%";
					format-muted = " muted"; 
					on-click = "${pkgs.pavucontrol}/bin/pavucontrol";
				};

				"sway/language" = {
    				format = "{short}";
    				on-click = "${pkgs.sway}/bin/swaymsg input type:keyboard xkb_switch_layout next";
				};
				
				"custom/divider" = {
					format = " | ";
					tooltip = false;
				};

				"custom/launcher" = {
					format = "󱄅";
					on-click = "${pkgs.wofi}/bin/wofi --show drun";
					tooltip = false;
				};
			};
		};
	};
}
