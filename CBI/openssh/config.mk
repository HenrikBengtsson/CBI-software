NAME=openssh
VERSION=10.6p2

## Links against the system OpenSSL and zlib libraries
LINUX_DISTRO_SPECIFIC=true

BUILD_TARGET_FILE=ssh-keygen
INSTALL_TARGET_FILE=bin/ssh-keygen

## Don't use the system's /etc/ssh/; on EL, it holds options that only
## Red Hat's patched OpenSSH understands
CONFIG_OPTS=--sysconfdir=$(PREFIX)/etc --with-privsep-path=$(PREFIX)/var/empty

DEPENDS_ON=openssl-devel zlib-devel
