#!/usr/bin/env sh

# -----------------------------------------------------------------------------
# Portions of this file are Copyright (c) 2015-2025 fatedier <fatedier@gmail.com>
# Original work licensed under the Apache License 2.0
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Modifications (c) 2025 Pooyan
# Licensed under the MIT License
#
# You may obtain a copy of the MIT License at:
#     https://opensource.org/licenses/MIT
#
# Description:
# This file is based on FRP (https://github.com/fatedier/frp) and has been
# modified for use in my project.
# -----------------------------------------------------------------------------

set -e

if ! make doc; then
	echo "failed to build the man pages"
	exit 1
fi

salsa_version=$(make version)
echo "build version: $salsa_version"

# cross_compiles
make -j"$(nproc)" build-all

rm -rf ./release/packages
mkdir -p ./release/packages

os_all='linux windows darwin freebsd openbsd android'
arch_all='386 amd64 arm arm64 mips64 mips64le mips mipsle riscv64 loong64'
extra_all='_ hf'

cd ./release

for os in $os_all; do
	for arch in $arch_all; do
		for extra in $extra_all; do
			suffix="${os}_${arch}"
			if [ "${extra}" != "_" ]; then
				suffix="${os}_${arch}_${extra}"
			fi
			salsa_dir_name="salsa_${salsa_version}_${suffix}"
			salsa_path="./packages/salsa_${salsa_version}_${suffix}"

			if [ "${os}" = "windows" ]; then
				if [ ! -f "./salsa_${os}_${arch}.exe" ]; then
					continue
				fi
				mkdir "${salsa_path}"
				mv "./salsa_${os}_${arch}.exe" "${salsa_path}/salsa.exe"
			else
				if [ ! -f "./salsa_${suffix}" ]; then
					continue
				fi
				mkdir "${salsa_path}"
				mv "./salsa_${suffix}" "${salsa_path}/salsa"
			fi
			cp ../install "${salsa_path}"
			cp ../doc/salsa.1.gz "${salsa_path}/salsa.1.gz"

			# packages
			cd ./packages
			if [ "${os}" = "windows" ]; then
				zip -rq "${salsa_dir_name}.zip" "${salsa_dir_name}"
			else
				tar -zcf "${salsa_dir_name}.tar.gz" "${salsa_dir_name}"
			fi
			cd ..
			rm -rf "${salsa_path}"
		done
	done
done

cd -
