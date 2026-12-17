IMAGE := ghcr.io/thekhanj/salsa

docker-%: release/stamps/.linux_$(subst :,_,$*) doc
	suffix=$$(./scripts/build.sh target_suffix linux:$*); \
	docker buildx build \
		--platform linux/$* \
		--build-arg BINARY=release/salsa_$$suffix \
		-t $(IMAGE):$(VERSION) \
		.
