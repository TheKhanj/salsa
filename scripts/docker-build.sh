#!/bin/sh
set -eu

image=ghcr.io/thekhanj/salsa
binary=${1:?usage: docker.sh binary platform}
platform=${2:?usage: docker.sh binary platform}

docker buildx build \
	--platform "linux/$platform" \
	--build-arg BINARY="$binary" \
	-t "$image:${VERSION:-latest}" \
	.
