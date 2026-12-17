#!/bin/sh
set -eu

image=ghcr.io/thekhanj/salsa
binary=${1:?usage: docker-build.sh binary platform}
platform=${2:?usage: docker-build.sh binary platform}
arch="$(echo "$platform" | sed 's|/|-|g')"
version=${VERSION:-latest}
version=${version#v}

docker buildx build \
	--platform "linux/$platform" \
	--build-arg BINARY="$binary" \
	-t "$image:$version-$arch" \
	.
