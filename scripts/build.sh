#!/bin/sh
set -eux

target=${2:?usage: build.sh build os_arch_extra}

os=$(printf '%s' "$target" | cut -d _ -f 1)
arch=$(printf '%s' "$target" | cut -d _ -f 2)
extra=$(printf '%s' "$target" | cut -d _ -f 3)

flags=
target_suffix=${os}_${arch}

if [ "$os" = linux ] && [ "$arch" = arm ] && [ -n "$extra" ]; then
	case "$extra" in
	7)
		flags="GOARM=7"
		target_suffix=${os}_arm_hf
		;;
	5)
		flags="GOARM=5"
		target_suffix=${os}_arm
		;;
	esac
elif [ "$os" = linux ] && { [ "$arch" = mips ] || [ "$arch" = mipsle ]; } && [ -n "$extra" ]; then
	flags="GOMIPS=$extra"
fi

case "$1" in
build)
	echo "Build $os-$arch${extra:+ ($extra)}..." >&2

	# shellcheck disable=SC2086
	env CGO_ENABLED=0 GOOS="$os" GOARCH="$arch" $flags \
		go build -trimpath -ldflags "${LD_FLAGS:-}" \
		-o "./release/salsa_$target_suffix" .

	echo "Build $os-$arch${extra:+ ($extra)} done" >&2
	;;
target_suffix)
	echo "$target_suffix"
	;;
esac
