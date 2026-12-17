#!/bin/sh
set -eu

image=ghcr.io/thekhanj/salsa
platform=${1:?usage: docker.sh platform}

case "$platform" in
amd64) binary=salsa_linux_amd64 ;;
386) binary=salsa_linux_386 ;;
arm64) binary=salsa_linux_arm64 ;;
arm/v7) binary=salsa_linux_arm_hf ;;
arm/v6) binary=salsa_linux_arm ;;
ppc64le) binary=salsa_linux_ppc64le ;;
s390x) binary=salsa_linux_s390x ;;
riscv64) binary=salsa_linux_riscv64 ;;
mips64le) binary=salsa_linux_mips64le ;;
*)
	echo "Unsupported platform: $platform" >&2
	exit 1
	;;
esac

docker buildx build \
	--platform "linux/$platform" \
	--build-arg BINARY="release/$binary" \
	-t "$image:${VERSION:-latest}" \
	.
