release/stamps/.%:
	./scripts/build.sh build "$*" && \
	mkdir -p "$$(dirname "$@")" && touch "$@"; \
