### Attributes available for home.nix: https://mynixos.com/home-manager/options

{ config, lib, pkgs, ... }:
{
	imports = [
		./modules/apps/libreoffice/libreoffice.nix
		./modules/cli/alacritty/alacritty.nix
		./modules/denv/stylix/stylix.nix
		./modules/denv/git/git.nix
		./modules/cli/nixvim/nixvim.nix
		./modules/denv/sway/sway.nix
		./modules/denv/waybar/waybar.nix
		./modules/denv/swappy/swappy.nix
		./modules/denv/swaylock/swaylock.nix
		./modules/cli/zsh/zsh.nix
	];

	home = {
		packages = with pkgs; [
			fastfetch
			tmux
			thunderbird
			obsidian
			gnumake
			wofi
			pavucontrol
			brightnessctl
			playerctl
			grim
			slurp
			wl-clipboard
			mako
			pulseaudio
			swaylock
			swayidle
			swayimg
			netcat
			zathura
			texliveFull
			latexrun
			zotero
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";
		
		stateVersion = "23.11";


	};

	fonts.fontconfig.enable = true;
	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 30d";
	};
	services.mako.enable = true;
	services.swayidle = let
		lock = "${config.programs.swaylock.package}/bin/swaylock -f";
		in {
			enable = true;
			events = {
				lock = lock;
				before-sleep = lock;
			};

		};


}
