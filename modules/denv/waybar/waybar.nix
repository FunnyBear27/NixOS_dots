# https://www.mankier.com/1/git-config

{ config, pkgs, ... }:
{



	programs.waybar = {
  		enable = true;
		settings = {
			mainBar = {
				layer = "top";
				position = "top";
				height = 30;
				modules-left = ["temperature"];
			};
		};
	};
}
