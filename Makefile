.PHONY: update
update:
	home-manager switch --flake .#ruslan

.PHONY: clean
clean:
	nix-collect-garbage -d

.PHONY: fix-stylix
fix-stylix:
	rm ~/.gtkrc-2.0.backup
	home-manager switch -b backup --flake .#ruslan
