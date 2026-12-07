COMMIT := 5c8f0027b32dd2b9bc01c1d4c3c136d4d342f71e
SOURCE_DIR := clib
ARCHIVE := clib.tar.gz
URL := https://github.com/clibs/clib/archive/$(COMMIT).tar.gz
PATCH := memleak.patch

.PHONY: all download extract patch valgrind clean

all: extract

download: $(ARCHIVE)

$(ARCHIVE):
	wget -O $(ARCHIVE) $(URL)

extract: $(SOURCE_DIR)/.extracted

$(SOURCE_DIR)/.extracted: $(ARCHIVE)
	mkdir -p $(SOURCE_DIR)
	tar -xzf $(ARCHIVE) -C $(SOURCE_DIR) --strip-components=1
	touch $@

patch: extract
	patch -p1 -d $(SOURCE_DIR) < $(PATCH)

valgrind: extract
	$(MAKE) -C $(SOURCE_DIR)/test/package valgrind

clean:
	rm -rf $(SOURCE_DIR) $(ARCHIVE)

