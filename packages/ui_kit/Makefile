.PHONY: get upgrade build icons watch fix format lint refactor widgetbook widgetbook_build

# Use fvm when the repo pins a Flutter version (../../.fvmrc) and fvm is installed
FVM := $(if $(and $(wildcard ../../.fvmrc),$(shell command -v fvm 2>/dev/null)),fvm )
DART := $(FVM)dart
FLUTTER := $(FVM)flutter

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
	make lint

# Widgetbook catalogue (widgetbook/), on macOS: renders the liquid glass.
widgetbook:
	cd widgetbook && $(FLUTTER) pub get && $(FLUTTER) run -d macos

# Regenerate widgetbook/lib/widgetbook/widgetbook.directories.g.dart after adding a use case
widgetbook_build:
	cd widgetbook && $(DART) run build_runner build
