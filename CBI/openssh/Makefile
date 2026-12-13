include config.mk
include ../utils.mk


## ----------------------------------------------------------
## SOFTWARE
## ----------------------------------------------------------
$(DOWNLOAD_TARGET):
	mkdir -p $(BUILD_HOME); \
	cd $(BUILD_HOME); \
	curl -L -O https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/$(TARBALL); \
	tar xf $(TARBALL)

## Never generate SSH host keys in the shared software folder
post_config:
	sed -i -E '/^install:/s/ (host-key|check-config)//g' $(BUILD_PATH)/Makefile

## Client tools only; remove the SSH server
post_install:
	rm -rf $(PREFIX)/sbin $(PREFIX)/var
	rm -f $(PREFIX)/libexec/sshd-* $(PREFIX)/libexec/sftp-server
	rm -f $(PREFIX)/etc/sshd_config $(PREFIX)/etc/moduli
	rm -f $(PREFIX)/share/man/man5/moduli.5 $(PREFIX)/share/man/man5/sshd_config.5
	rm -f $(PREFIX)/share/man/man8/sshd.8 $(PREFIX)/share/man/man8/sftp-server.8
	printf '\nHost *\n  GlobalKnownHostsFile /etc/ssh/ssh_known_hosts /etc/ssh/ssh_known_hosts2\n' >> $(PREFIX)/etc/ssh_config
	make --quiet write_protect_install

available-version:
	@curl --silent https://cdn.openbsd.org/pub/OpenBSD/OpenSSH/portable/ | grep -oE 'openssh-[0-9]+[.][0-9]+p[0-9]+[.]tar[.]gz' | sed -E 's/openssh-(.*)[.]tar[.]gz/\1/' | sort -uV | tail -1
