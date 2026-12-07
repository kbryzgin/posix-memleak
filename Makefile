COMMIT := 5c8f0027b32dd2b9bc01c1d4c3c136d4d342f71e
SOURCE_DIR := clib
ARCHIVE := clib.tar.gz
URL := https://github.com/clibs/clib/archive/$(COMMIT).tar.gz

.PHONY: all download extract clean

all: extract

download: $(ARCHIVE)

$(ARCHIVE):
	wget -O $(ARCHIVE) $(URL)

extract: $(ARCHIVE)
	mkdir -p $(SOURCE_DIR)
	tar -xzf $(ARCHIVE) -C $(SOURCE_DIR) --strip-components=1

clean:
	rm -rf $(SOURCE_DIR) $(ARCHIVE)
