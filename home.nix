{ lib, pkgs, ... }:
{
	home = {
		packages = with pkgs; [
			hello
		];

		username = "ruslan";
		homedirectory = "/home/ruslan";

		stateVersion = "23.11";
	};
}
