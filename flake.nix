{
	description = "My Home Manager configuration";
	inputs = {
		nixpkgs.url = "nixpkgs/nixos-unstable";
		home-manager = {
			url = "github:nix-community/home-manager";
			inputs.nixpkgs.follows = "nixpkgs";
		};

		stylix = {
			url = "github:nix-community/stylix";
      			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixvim = {
    			url = "github:nix-community/nixvim";
		};
	};

	outputs = { nixpkgs, home-manager, ... }@inputs:
		let
			lib = nixpkgs.lib;
			system = "x86_64-linux";
			pkgs = import nixpkgs { 
				inherit system; 
				config.allowUnfree = true;
			};
			host = "ThinkPad_Ruslan";
			
		in {
			nixosConfigurations.${host} = lib.nixosSystem {
      				inherit system;
      				modules = [
        				./hosts/${host}/configuration.nix
        				./hosts/${host}/hardware-configuration.nix

        				inputs.stylix.nixosModules.stylix

        				# OPTIONAL: integrate HM into NixOS (you can skip this if HM is standalone)
        				# home-manager.nixosModules.home-manager
        				# { home-manager.users.${username} = import ./home/home.nix; }
      				];
			};

			homeConfigurations = {
				ruslan = home-manager.lib.homeManagerConfiguration {
					inherit pkgs;
					modules = [ 
						./home.nix 
						inputs.stylix.homeManagerModules.stylix
						inputs.nixvim.homeManagerModules.nixvim
					];
				};
			};
		};
	}
