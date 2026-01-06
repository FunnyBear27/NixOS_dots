{ config, pkgs, ... }:

{
	stylix = {
		enable = true;
		base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
		image = ./Wallpaper.png;
		polarity = "dark";
		targets.gtk.enable = true;
		targets.waybar.enable = false;
		opacity = {
    			terminal = 0.85;
  		};

		fonts = {
			serif = {
      			package = pkgs.departure-mono;
      			name = "Departure Mono";
    		};

    		sansSerif = {
      			package = pkgs.departure-mono;
      			name = "Departure Mono";
    		};

    		monospace = {
      			package = pkgs.departure-mono;
      			name = "Departure Mono";
    		};

			emoji = {
				package = pkgs.nerd-fonts.symbols-only;
				name = "Symbols";
			};

		};
	};

}
