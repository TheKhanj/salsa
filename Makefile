GZIP = gzip -9
MAN_DIR = /usr/local/share/man
BIN_DIR = /usr/local/bin
SECTION = 1
SRC_FILES = $(wildcard *.go)
ROFF_FILES = $(wildcard doc/*.roff)
MAN_GZ_FILES = $(ROFF_FILES:doc/%.roff=doc/%.gz)

VERSION = $(shell git describe --tags --exact-match 2>/dev/null || echo -n dev)
LD_FLAGS = -X 'main.VERSION=$(VERSION)'
ifneq ($(VERSION),dev)
LD_FLAGS += -s -w
endif

include mk/targets.mk
include mk/build.mk
include mk/docker.mk

all: doc salsa

doc: $(MAN_GZ_FILES)

salsa: $(SRC_FILES)
	go build \
		-trimpath \
		-ldflags "$(LD_FLAGS)" \
		-o $@

build-all: $(addprefix release/stamps/.,$(subst :,_,$(OS_TARGETS)))

.PHONY: version
version:
	@echo "$(VERSION)"

doc/%.gz: doc/%.roff
	$(GZIP) -c $< > $@

install: install-doc install-bin

install-bin: all
	install -m 755 salsa $(BIN_DIR)

install-doc: $(MAN_GZ_FILES) all
	install -d $(MAN_DIR)/man$(SECTION)
	install -m 644 $(MAN_GZ_FILES) $(MAN_DIR)/man$(SECTION)

clean:
	rm -rf salsa doc/*.gz release
