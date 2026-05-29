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
		./modules/denv/swappy/swappy.nix
		./modules/denv/swaylock/swaylock.nix
		./modules/cli/zsh/zsh.nix
		./modules/cli/direnv/direnv.nix
		./modules/apps/inkscape/inkscape.nix
		./modules/apps/anki/anki.nix
		./modules/apps/tor/tor.nix
	];

	home = {
		packages = with pkgs; [
			lsd # Pretty ls
			foot # Fallback terminal
			kitty # Fallback terminal
			fastfetch # Nice fast fetch util
			gnumake # Makefiles
			netcat # nc TCP/IP 
			tmux # Terminal multiplexer: several sessions/panes/windows in one window
			eza # Nice ls
			grim # Grab images from Wayland
			slurp # Select a region from a Wayland compositor
			wl-clipboard # Terminal Copy-Paste
			mako # Notification daemon
			ripgrep # Faster grep
			fzf # Fuzzy finder
			fd # Faster "find"
			ncdu # Disk usage
			bat # Nice replacement for "cat"
			tldr # user-friendly man pages 
			atop # Comprehensive, historical "top"
			btop # Modern, minimal "top"
			htop # Universal, balanced "top"
			jq # JSON parser for nice print/processor
			yq # YAML, JSON, INI and XML print/processor
			tree # Recursively display a directory 
			openssh # SSH protocol for remote connection
			wget # Simple downloader for WEB files
			curl # Web API + requests + Web communication + data transfer
			rsync # Sync files across netwok
			unzip # Unzip
			usbutils # Tools for working with usb devices
			wev

			(python3.withPackages (ps: with ps; [
    			ipython
    			pip
  				]))
			
			thunderbird # E-Mail service
			obsidian # Note-Taking app
			zathura # PDF viewer
			zotero # PDF manager
			octave # Free MATLAB alternative
			gimp # Image editor
			remmina # Remote connection
			telegram-desktop
			discord
			zoom-us
			eduvpn-client
			mullvad-browser
			brave
			wireshark

			vlc

			pavucontrol # PulseAudio Volume Control
			brightnessctl # Brightness Control
			playerctl # MPRIS controller
			pulseaudio # Sound server (Mixing audio from different sources)

			swaylock # SWAY Screen loker
			swayidle # Daemon for handling idle states of the system
			swayimg # Image viewer
			wofi # Launcher program for Wayland
			
			libGL

		     # LaTeX package
			(pkgs.texlive.combine {
    			inherit (pkgs.texlive)
      			scheme-full
      			latexmk;    # explicitly include latexmk
  			})
			latexrun
		];
		# file.".zshrc".text = "export LD_LIBRARY_PATH=${pkgs.libGL}/lib/";

		username = "ruslan";
		homeDirectory = "/home/ruslan";
		
		stateVersion = "23.11";
	};

	fonts.fontconfig.enable = true;
	nix.gc = {
		automatic = true;
		dates = "weekly";
		options = "--delete-older-than 30d";
	};
	services.mako.enable = true;
	services.swayidle = let
		lock = "${config.programs.swaylock.package}/bin/swaylock -f";
		in {
			enable = true;
			events = {
				lock = lock;
				before-sleep = lock;
			};
		};
	xdg.mimeApps.defaultApplications = {
		"application/pdf" = "zathura";
	};

}
