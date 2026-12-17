#!/bin/sh
set -eu

image=ghcr.io/thekhanj/salsa
version=${VERSION:-latest}

echo "Publishing multi-platform image $image:$version"

docker buildx imagetools create \
	-t "$image:$version" \
	"$image:$version-amd64" \
	"$image:$version-386" \
	"$image:$version-arm64" \
	"$image:$version-arm-v7" \
	"$image:$version-arm-v6" \
	"$image:$version-riscv64"
