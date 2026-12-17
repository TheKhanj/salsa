#!/bin/bash
set -eu

image=ghcr.io/thekhanj/salsa
version=${VERSION:?VERSION is required}
version=${version#v}

echo "Publishing multi-platform image $image:$version"

platforms=(amd64 386 arm64 arm/v7 arm/v6 riscv64)

refs=()

for platform in "${platforms[@]}"; do
	arch="${platform//\//-}"
	refs+=("$image:$version-$arch")
	docker push "$image:$version-$arch"
done

docker buildx imagetools create \
	--tag "$image:$version" \
	"${refs[@]}"
