#!/bin/sh
set -eu

image=ghcr.io/thekhanj/salsa
binary=${1:?usage: docker-build.sh binary arch}
arch=${2:?usage: docker-build.sh binary arch}
version=${VERSION:-latest}

docker buildx build \
	--platform "linux/$arch" \
	--build-arg BINARY="$binary" \
	-t "$image:$version-$arch" \
	.
