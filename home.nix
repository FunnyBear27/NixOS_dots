{ lib, pkgs, ... }:
{
	home = {
		packages = with pkgs; [
			hello
		];

		username = "ruslan";
		homeDirectory = "/home/ruslan";

		stateVersion = "23.11";
	};
}
