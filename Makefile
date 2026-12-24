default: check switch

check:
	nix flake check
	nh home build .

build:
	nh home build -o result .

switch:
	nh home switch --ask -b backup .

update:
	nh home switch --update --ask -b backup .

.PHONY: default check build switch update
