### Attributes available for home.nix: https://mynixos.com/home-manager/options

{ lib, pkgs, ... }:
{
	home = {
		packages = with pkgs; [
			hello
			cowsay
			lolcat
			tmux
			nixvim
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";

		stateVersion = "23.11";
	};
}
