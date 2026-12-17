docker-all: docker-amd64 docker-386 docker-arm64 docker-arm-v7 docker-arm-v6 docker-riscv64

docker-amd64: release/stamps/.linux_amd64 doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_amd64 amd64

docker-386: release/stamps/.linux_386 doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_386 386

docker-arm64: release/stamps/.linux_arm64 doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_arm64 arm64

docker-arm-v7: release/stamps/.linux_arm_hf doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_arm_hf arm/v7

docker-arm-v6: release/stamps/.linux_arm doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_arm arm/v6

# not being used
docker-ppc64le: release/stamps/.linux_ppc64le doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_ppc64le ppc64le

# not being used
docker-s390x: release/stamps/.linux_s390x doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_s390x s390x

docker-riscv64: release/stamps/.linux_riscv64 doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_riscv64 riscv64

# not supported yet
docker-mips64le: release/stamps/.linux_mips64le doc
	VERSION=$(VERSION) PUSH=$(PUSH) ./scripts/docker-build.sh release/salsa_linux_mips64le mips64le
