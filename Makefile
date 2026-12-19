.PHONY: build run clean deploy

VERSION ?= latest

# Hugo needs Dart Sass on PATH. If it is missing, borrow one from nix.
HUGO := $(shell command -v sass >/dev/null 2>&1 && echo hugo || echo "nix shell nixpkgs\#dart-sass -c hugo")

build:
  # hugo --destination docs --minify
	$(HUGO) --destination docs
	cp static/CNAME docs/

run:
	$(HUGO) server

clean:
	rm -rvf docs
	rm -rvf public

deploy:
	git add docs/
	git commit -m "Rebuild"
	git push origin master
