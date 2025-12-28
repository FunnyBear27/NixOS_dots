{ lib, pkgs, ... }:
{
	home = {
		packages = with pkgs; [
			hello
			cowsay
			lolcat
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";

		stateVersion = "23.11";
	};
}
