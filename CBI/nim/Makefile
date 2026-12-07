include config.mk
include ../utils.mk

ARCH=linux_x64
TARBALL=$(NAME)-$(VERSION)-$(ARCH).tar.xz

## ----------------------------------------------------------
## SOFTWARE
## ----------------------------------------------------------
$(DOWNLOAD_TARGET):
	mkdir -p $(BUILD_HOME); \
	cd $(BUILD_HOME); \
	curl -L -O https://nim-lang.org/download/$(TARBALL); \
	tar -xJf $(TARBALL)

$(INSTALL_TARGET): $(DOWNLOAD_TARGET)
	mkdir -p $(PREFIX)
	cp -R $(BUILD_PATH) $(PREFIX)/..
	make post_install
	ls -la $(PREFIX)
	@echo "SOFTWARE INSTALLED TO: $(PREFIX)"

available-version:
	@curl --silent https://nim-lang.org/install_unix.html | grep -oE "nim-[[:digit:]]+([.][[:digit:]]+)+-linux_x64[.]tar[.]xz" | head -1 | sed -E 's/(^nim-|-linux_x64.*)//g'
