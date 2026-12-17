LINUX_TARGETS ?= linux:amd64 linux:386 linux:arm64 \
	linux:arm:7 linux:arm:5 \
	linux:mips64 linux:mips64le linux:mips:softfloat linux:mipsle:softfloat \
	linux:riscv64 linux:loong64

DARWIN_TARGETS ?= darwin:amd64 darwin:arm64

FREEBSD_TARGETS ?= freebsd:amd64 freebsd:386 freebsd:arm64
OPENBSD_TARGETS ?= openbsd:amd64 openbsd:386 openbsd:arm64

ANDROID_TARGETS ?= android:arm64

# TODO: not supported yet
# windows:amd64 windows:arm64
WINDOWS_TARGETS ?=

OS_TARGETS ?= $(LINUX_TARGETS) $(DARWIN_TARGETS) \
	$(FREEBSD_TARGETS) $(OPENBSD_TARGETS) \
	$(ANDROID_TARGETS) $(WINDOWS_TARGETS)
