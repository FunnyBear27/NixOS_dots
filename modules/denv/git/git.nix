{ config, pkgs, ... }:
{



	programs.git = {
  		enable = true;
  		userName = "Ruslan";
  		userEmail = "nmlovelife@gmail.com";
  		extraConfig.init.defaultBranch = "main";
};

