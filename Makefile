SKILL_NAME ?= openscad-bosl2
PREFIX     ?= $(HOME)/Projects/dotfiles/dot-config/ai/skills
DEST       := $(PREFIX)/$(SKILL_NAME)

SKILL_DIR  := openscad-bosl2

ifeq ($(strip $(SKILL_NAME)),)
$(error SKILL_NAME is empty — refusing to install)
endif
ifeq ($(strip $(PREFIX)),)
$(error PREFIX is empty — refusing to install)
endif

.PHONY: install uninstall

install:
	rm -rf "$(DEST)"
	mkdir -p "$(DEST)"
	cp -R $(SKILL_DIR)/. "$(DEST)/"
	@echo "installed -> $(DEST)"

uninstall:
	rm -rf "$(DEST)"
	@echo "removed -> $(DEST)"
