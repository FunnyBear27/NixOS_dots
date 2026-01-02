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
	];

	home = {
		packages = with pkgs; [
			hello
			cowsay
			lolcat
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
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";
		
		stateVersion = "23.11";

	};
	services.mako.enable = true;
}
