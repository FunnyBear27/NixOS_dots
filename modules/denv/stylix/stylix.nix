{ config, pkgs, ... }:

{
	stylix = {
		enable = true;
		base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
		image = ./Wallpaper.png;
		targets.gtk.enable = true;
	};

}
