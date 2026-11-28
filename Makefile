BASEDIR := $(realpath $(dir $(lastword $(MAKEFILE_LIST))))

SILENT := @

NAME = dynatools
VERSION = 0.1

DIRS=bin lib share
INSTALL_DIRS=`find $(DIRS) -type d 2>/dev/null`
INSTALL_FILES=`find $(DIRS) -type f 2>/dev/null`

PKG_DIR=pkg
PKG_NAME=$(NAME)-$(VERSION)
PKG=$(PKG_DIR)/$(PKG_NAME).tar.gz
SIG=$(PKG_DIR)/$(PKG_NAME).asc

PREFIX?=/usr/local
DOC_DIR=$(PREFIX)/share/doc/$(PKG_NAME)

BIN=$(notdir $(wildcard bin/*))

MAN_SECTION ?= 1
MAN_DIR = share/man/man$(MAN_SECTION)
MAN=$(addprefix $(MAN_DIR)/, $(addsuffix .$(MAN_SECTION).gz, $(BIN)))

build: $(MAN)

all: build $(PKG) $(SIG)

pkg:
	mkdir -p $(PKG_DIR)

$(PKG): pkg
	git archive --output=$(PKG) --prefix=$(PKG_NAME)/ HEAD

man:
	mkdir -p $(PKG_DIR)

$(MAN): man

$(MAN_DIR)/dynakeyzip.1.gz: bin/dynakeyzip
	help2man --no-discard-stderr --version-string=$(VERSION) $< | gzip -9 > $@

$(MAN_DIR)/%.1.gz: bin/%
	pod2man $< | gzip -9 > $@

sign: $(SIG)

$(SIG): $(PKG)
	gpg --sign --detach-sign --armor $(PKG)

clean:
	$(RM) $(MAN) $(PKG) $(SIG)

test:
	$(MAKE) -C test/

tag:
	git tag v$(VERSION)
	git push --tags

release: $(PKG) $(SIG) tag

install:
	for dir in $(INSTALL_DIRS); do mkdir -p $(PREFIX)/$$dir; done
	for file in $(INSTALL_FILES); do cp $$file $(PREFIX)/$$file; done

uninstall:
	for file in $(INSTALL_FILES); do $(RM) $(PREFIX)/$$file; done
	$(RM) $(DOC_DIR) $(MAN_DIR)

.PHONY: build sign man clean test tag release install uninstall
