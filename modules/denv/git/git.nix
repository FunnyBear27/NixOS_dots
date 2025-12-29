# https://www.mankier.com/1/git-config

{ config, pkgs, ... }:
{



	programs.git = {
  		enable = true;
  		settings.user.name = "Ruslan";
  		settings.user.email = "nmlovelife@gmail.com";
	};
}
