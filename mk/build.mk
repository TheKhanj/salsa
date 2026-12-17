release/stamps/.%:
	os=$(shell echo "$*" | cut -d _ -f 1); \
	arch=$(shell echo "$*" | cut -d _ -f 2); \
	extra=$(shell echo "$*" | cut -d _ -f 3); \
	flags=''; \
	target_suffix=$${os}_$${arch}; \
	if [ "$${os}" = "linux" ] && [ "$${arch}" = "arm" ] && [ "$${extra}" != "" ] ; then \
		if [ "$${extra}" = "7" ]; then \
			flags=GOARM=7; \
			target_suffix=$${os}_arm_hf; \
		elif [ "$${extra}" = "5" ]; then \
			flags=GOARM=5; \
			target_suffix=$${os}_arm; \
		fi; \
	elif [ "$${os}" = "linux" ] && ([ "$${arch}" = "mips" ] || [ "$${arch}" = "mipsle" ]) && [ "$${extra}" != "" ] ; then \
		flags=GOMIPS=$${extra}; \
	fi; \
	echo "Build $${os}-$${arch}$${extra:+ ($${extra})}..."; \
	env CGO_ENABLED=0 GOOS=$${os} GOARCH=$${arch} $${flags} go build -trimpath -ldflags "$(LD_FLAGS)" -o ./release/salsa_$${target_suffix} .;
	mkdir -p "$$(dirname "$@")" && touch "$@"; \
	echo "Build $${os}-$${arch}$${extra:+ ($${extra})} done"; \
