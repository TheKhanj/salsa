release/stamps/.%:
	./scripts/build.sh build "$(subst _,:,$*)" && \
	mkdir -p "$$(dirname "$@")" && touch "$@"; \
