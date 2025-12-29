.PHONY: update
update:
	home-manager switch --flake .#ruslan

.PHONY: clean
clean:
	nix-collect-garbage -d

.PHONY: fix-stylix
fix-stylix:
	home-manager switch -b backup --flake .#ruslan
	echo "Remove problematic backup file and run the command again"
