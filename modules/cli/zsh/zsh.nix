{ config, lib, pkgs, ...}: {
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestion.enable = true;
		syntaxHighlighting.enable = true;
		oh-my-zsh = {
      		enable = true;
			
			theme = "agnoster";

      		plugins = [
        		"git"
        		"sudo"
        		"history"
				"command-not-found"
  				"colored-man-pages"
      		];
    	};
		initContent = ''
			bindkey -v
		'';
	};
}
