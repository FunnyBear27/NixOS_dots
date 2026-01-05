# https://www.mankier.com/1/git-config

{ config, pkgs, ... }:
{

	programs.waybar = {
  		enable = true;
		systemd.enable = true;
		settings = {
			mainBar = {
				layer = "top";
				position = "top";
				height = 30;
				modules-left = ["sway/mode" "sway/workspaces"];
				modules-center = [ "clock" ];
				modules-right = ["pulseaudio" "custom/divider" "network" "custom/divider" "battery" "tray"];
				clock = { 
					format = "{:%a %d %b  %H:%M}"; 
					tooltip = false;
				};

				battery = {
					states = {
						"Warning" = 30;
						"Critical" = 10;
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

    			pulseaudio = { 
					format = "  {volume}%";
					format-muted = "  muted"; 
				};
				
				"custom/divider" = {
					format = " | ";
					tooltip = false;
				};
			};
		};
	};
}
