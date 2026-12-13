include config.mk
include ../utils.mk

ARCH=linux-amd64
ASSET=$(NAME)-$(ARCH)
GITHUB_REPO=https://github.com/quint-co/quint

## ----------------------------------------------------------
## SOFTWARE
## ----------------------------------------------------------
$(DOWNLOAD_TARGET):
	mkdir -p "$(@D)"; \
	curl --fail -L -o "$@.tmp" $(GITHUB_REPO)/releases/download/v$(VERSION)/$(ASSET) && \
	chmod ugo+x "$@.tmp" && \
	mv "$@.tmp" "$@"

$(INSTALL_TARGET): $(DOWNLOAD_TARGET)
	mkdir -p "$(PREFIX)/bin"
	cp "$(DOWNLOAD_TARGET)" "$(INSTALL_TARGET)"
	make post_install
	ls -la $(PREFIX)
	@echo "SOFTWARE INSTALLED TO: $(PREFIX)"
