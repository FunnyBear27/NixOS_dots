{ config, pkgs, ... }:

{
	stylix = {
		enable = true;
		image = ./Wallpaper.png;
		targets.gtk.enable = true;
	};

}
