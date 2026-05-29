{ config, pkgs, ... }:

{
	stylix = {
		enable = true;
		base16Scheme = "${pkgs.base16-schemes}/share/themes/gruvbox-dark-hard.yaml";
		image = ./Wallpaper.png;
		polarity = "dark";
		targets.gtk.enable = true;
		targets.waybar.enable = false;

		targets.zathura.enable = true;
		targets.zathura.colors.enable = true;

		targets.nixvim.opacity.enable = true;
		targets.nixvim.transparentBackground = {
			main = true;
			numberLine = true;
			signColumn = true;
		};
		opacity = {
    			terminal = 0.95;
				applications = 0.95;
  		};

		fonts = {
			serif = {
      			package = pkgs.nerd-fonts.anonymice;
      			name = "AnonymicePro Nerd Font Mono";
    		};

    		sansSerif = {
      			package = pkgs.nerd-fonts.anonymice;
      			name = "AnonymicePro Nerd Font Mono";
    		};

    		monospace = {
      			package = pkgs.nerd-fonts.anonymice;
      			name = "AnonymicePro Nerd Font Mono";
    		};

			emoji = {
				package = pkgs.nerd-fonts.symbols-only;
				name = "Symbols";
			};

			sizes = {
				applications = 16;
				desktop = 14;
				popups = 14;
				terminal = 15;
			  };

		};
	};

}
