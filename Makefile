# Makefile for Colloid Icon Pack bup packaging

.PHONY: all clean bup install

all:
	@echo "Colloid icon pack: nothing to build."

clean:
	rm -rf build

bup:
	@sh -c 'V=$$(sed -n '\''s/^version = "\(.*\)"/\1/p'\'' MANIFEST.toml); \
	BUPNAME=colloid-$$V.bup; \
	echo "Assembling package $$BUPNAME..."; \
	rm -rf build/package; \
	mkdir -p build/package/assets; \
	cp MANIFEST.toml build/package/; \
	cp src/*.png build/package/assets/; \
	mkdir -p build; OUT=build/$$BUPNAME; \
	tar --lz4 -C build/package -cf $$OUT MANIFEST.toml assets; \
	echo "Created $$OUT"; \
	rm -rf build/package'

install:
	@echo "Installing colloid icons to $(DESTDIR)..."
	mkdir -p $(DESTDIR)/Library/images/icons/colloid
	cp src/*.png $(DESTDIR)/Library/images/icons/colloid/
