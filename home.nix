### Attributes available for home.nix: https://mynixos.com/home-manager/options

{ config, lib, pkgs, ... }:
{
	home = {
		packages = with pkgs; [
			hello
			cowsay
			lolcat
			fastfetch
			tmux
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";
		

		stateVersion = "23.11";
	};

}
