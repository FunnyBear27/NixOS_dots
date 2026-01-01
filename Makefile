.PHONY: update
update:
	home-manager switch --flake .#ruslan

.PHONY: nixos-conf
nixos-conf:
	nixos-rebuild switch --flake .#ThinkPad_Ruslan

.PHONY: clean
clean:
	nix-collect-garbage -d

.PHONY: fix-stylix
fix-stylix:
	rm ~/.gtkrc-2.0.backup
	home-manager switch -b backup --flake .#ruslan

.PHONY: fix-stylix-no-rm
fix-stylix-no-rm:
	home-manager switch -b backup --flake .#ruslan


