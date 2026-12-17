#!/bin/sh
set -eu

target=${2:?usage: build.sh build os_arch_extra}

get_os() { printf '%s' "$target" | cut -d: -f1; }
get_arch() { printf '%s' "$target" | cut -d: -f2; }
get_extra() { printf '%s' "$target" | cut -d: -f3; }

get_flags() {
	case "$os:$arch:$extra" in
	linux:arm:7) printf '%s' 'GOARM=7' ;;
	linux:arm:5) printf '%s' 'GOARM=5' ;;
	linux:mips:*) printf 'GOMIPS=%s' "$extra" ;;
	linux:mipsle:*) printf 'GOMIPS=%s' "$extra" ;;
	esac
}

get_target_suffix() {
	case "$os:$arch:$extra" in
	linux:arm:7) printf '%s' linux_arm_hf ;;
	linux:arm:5) printf '%s' linux_arm ;;
	*) printf '%s_%s' "$os" "$arch" ;;
	esac
}

build() {
	echo "Build $os-$arch${extra:+ ($extra)}..." >&2

	# shellcheck disable=SC2086
	env CGO_ENABLED=0 GOOS="$os" GOARCH="$arch" $flags \
		go build -trimpath -ldflags "${LD_FLAGS:-}" \
		-o "./release/salsa_$target_suffix" .

	echo "Build $os-$arch${extra:+ ($extra)} done" >&2
}

os=$(get_os)
arch=$(get_arch)
extra=$(get_extra)
flags=$(get_flags)
target_suffix=$(get_target_suffix)

case "$1" in
build) build ;;
target_suffix) printf '%s\n' "$target_suffix" ;;
esac
