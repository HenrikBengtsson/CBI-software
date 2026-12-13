include config.mk
include ../utils.mk

ARCH=linux_amd64
TARBALL=glab_$(VERSION)_$(ARCH).tar.gz
GITLAB_REPO=https://gitlab.com/gitlab-org/cli

## ----------------------------------------------------------
## SOFTWARE
## ----------------------------------------------------------
## The tarball has no top-level folder; it extracts to bin/, LICENSE, ...
$(DOWNLOAD_TARGET):
	mkdir -p $(BUILD_PATH); \
	cd $(BUILD_HOME); \
	curl -L -O $(GITLAB_REPO)/-/releases/v$(VERSION)/downloads/$(TARBALL); \
	tar -xzf $(TARBALL) -C "$(BUILD_PATH)"

$(INSTALL_TARGET): $(DOWNLOAD_TARGET)
	cp -R $(BUILD_PATH) "$$(dirname "$(PREFIX)")"
	make post_install
	ls -la $(PREFIX)
	@echo "SOFTWARE INSTALLED TO: $(PREFIX)"

available-version:
	@curl --head --silent $(GITLAB_REPO)/-/releases/permalink/latest | grep -i -E "^location:" | sed -E -e 's|.*/v||' -e 's/[[:space:]]+//g'
