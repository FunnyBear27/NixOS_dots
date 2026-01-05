# https://www.mankier.com/1/git-config

{ config, pkgs, ... }:
{

	programs.swaylock = {
  		enable = true;
  		settings = {
			show-failed-attempts = true;
		};
	};
}
