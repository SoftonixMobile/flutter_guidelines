.PHONY: get upgrade build icons watch sort fix format lint refactor

# Use fvm when the repo pins a Flutter version (../../.fvmrc) and fvm is installed
FVM := $(if $(and $(wildcard ../../.fvmrc),$(shell command -v fvm 2>/dev/null)),fvm )
DART := $(FVM)dart

get:
	$(DART) pub get

upgrade:
	$(DART) pub upgrade

build:
	$(DART) run build_runner build --delete-conflicting-outputs

icons:
	$(DART) run icon_font_generator:generator

watch:
	$(DART) run build_runner watch --delete-conflicting-outputs

sort:
	$(DART) run tidy_imports

fix:
	$(DART) fix --apply

format:
	$(DART) format lib

lint:
	$(DART) analyze --fatal-infos .

refactor:
	make build
	make fix
	make format
	make sort
	make lint
